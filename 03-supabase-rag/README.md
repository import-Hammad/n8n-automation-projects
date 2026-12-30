# RAG with Supabase

Answer questions from your own data: product rows from Google Sheets are turned into embeddings, stored in Supabase (pgvector), and searched by an AI agent.

## Workflows

| File | What it does |
|------|--------------|
| `data-ingest.json` | Run manually. Reads rows from Google Sheets, loads them with the Default Data Loader, creates embeddings (Google Gemini) and inserts them into Supabase. |
| `rag-chat-agent.json` | Chat agent with the Supabase Vector Store as a tool, plus memory. |
| `agentic-rag-webhook.json` | The same idea behind a webhook, so another system (for example an ElevenLabs voice agent) can ask product questions. |

## Setup

1. Run `supabase-setup.sql` in the Supabase SQL Editor.
2. In n8n create credentials: Supabase (project URL without any path, plus the secret key), Google Gemini, Google Sheets.
3. Run `data-ingest.json` once and check that rows appear in the `knowledgebase` table.
4. Open the chat or webhook workflow and test a question.

## Important details

- The vector size in SQL must match the embedding model, or inserts fail with "expected N dimensions".
- Use the same embedding model for inserting and searching.
- Gemini embeddings are 3072-dimensional, above the 2000 limit for Supabase vector indexes. With a small table, an exact search without an index is fine.
- Newer Supabase projects need explicit GRANT statements for the API role (included in the SQL file).
- In the Default Data Loader, Mode must be Load Specific Data with the expression `{{ $json.content }}`.

## What I learned

Most errors were permission or dimension problems, not workflow logic.
