# Web Research Agent

A chat agent that researches the web and returns structured results.

## Workflow

`firecrawl-research-agent.json`: Chat Trigger -> AI Agent with memory and tools (Firecrawl and an HTTP Request tool) -> Structured Output Parser. A Code node formats the data.

## Setup

1. Credentials: Firecrawl API key and a chat model (OpenRouter or Gemini).
2. If you use the HTTP Request tool for Firecrawl's search endpoint, set Authentication to your Firecrawl credential, otherwise the call is blocked as Forbidden.
3. Limit the number of results and set Max Iterations on the agent to keep credit use low.

## What I learned

- The agent needs clear tool descriptions and a rule not to retry failing tools, or it loops until it hits the iteration limit.
- Each search and scrape uses credits, so test with small limits.
