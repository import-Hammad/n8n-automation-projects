-- Run this in the Supabase SQL Editor.
-- The vector size must match your embedding model:
--   Google Gemini embeddings: 3072 (used here)
--   OpenAI text-embedding-3-small: 1536
--   nomic-embed-text: 768
create extension if not exists vector;

create table if not exists public.knowledgebase (
  id uuid primary key default gen_random_uuid(),
  content text,
  metadata jsonb,
  embedding vector(3072)
);

create or replace function public.match_documents (
  query_embedding vector(3072),
  match_count int default 5,
  filter jsonb default '{}'
)
returns table (id uuid, content text, metadata jsonb, similarity float)
language sql stable
as $$
  select id, content, metadata,
         1 - (embedding <=> query_embedding) as similarity
  from public.knowledgebase
  where metadata @> filter
  order by embedding <=> query_embedding
  limit match_count;
$$;

-- Allow n8n's secret key (service_role) to use the table and function.
grant select, insert, update, delete on table public.knowledgebase to service_role;
grant execute on function public.match_documents(vector, int, jsonb) to service_role;
