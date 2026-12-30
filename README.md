# n8n Automation Projects

A collection of AI-agent workflows I built while learning n8n (self-hosted with Docker). The projects cover AI agents, RAG over a vector database, voice agents, Slack bots, and a multi-agent sales team.

Author: Hammad Akram | GitHub: [import-Hammad](https://github.com/import-Hammad)

## Projects

| # | Project | What it does | Main tools |
|---|---------|--------------|------------|
| 01 | [Equity portfolio agent](./01-equity-portfolio-agent) | Reads a portfolio from Google Sheets, pulls live prices, and suggests rebalancing, with alerts by Pushover and Gmail | Google Sheets, Marketstack, Gmail, Pushover |
| 02 | [Voice agents (ElevenLabs)](./02-voice-agents-elevenlabs) | Voice assistants that call n8n webhooks to answer questions and use data tools | ElevenLabs, Webhooks, Google Sheets |
| 03 | [Supabase RAG](./03-supabase-rag) | Loads product data into a vector database and answers questions from it | Supabase (pgvector), Google Gemini embeddings |
| 04 | [Slack AI bot](./04-slack-ai-bot) | An AI agent that replies to Slack mentions | Slack, OpenRouter |
| 05 | [AI sales team](./05-ai-sales-team) | A business-development agent that coordinates sub-agents for prospecting, outreach, CRM updates, and demo booking | Pipedrive, Firecrawl, Gmail, Google Calendar, MCP |
| 06 | [Web research agent](./06-web-research-agent) | Searches and scrapes the web and returns structured results | Firecrawl, HTTP Request |
| 07 | [Small utilities](./07-small-utilities) | Drive file alerts, a reminder agent, and a chat agent with Gmail | Google Drive, Pushover, Gmail |

## Tech stack

- **Automation:** n8n (self-hosted, Docker on Windows)
- **AI models:** Google Gemini, OpenRouter (free models)
- **Data and RAG:** Supabase (pgvector), Google Sheets
- **Voice:** ElevenLabs
- **Web data:** Firecrawl, Marketstack
- **Business tools:** Pipedrive, Gmail, Google Calendar, Slack, Pushover
- **Integration:** MCP server, Cloudflare Tunnel (to expose local webhooks)

## How to use a workflow

1. In n8n, click Create workflow, open the menu in the top right, and choose Import from file
2. Select a workflow `.json` file from one of the project folders
3. Open each node that shows a warning and create your own credentials (none are included in this repo)
4. Replace the placeholder values, such as `YOUR_PUSHOVER_USER_KEY`, `YOUR_SHEET_ID`, and `you@example.com`
5. Run it with Execute workflow

## Security

- No API keys, tokens, or passwords are stored in this repo
- Credentials live in n8n's credential store and are not exported with workflows
- The repo was scanned with [Gitleaks](https://github.com/gitleaks/gitleaks) before publishing

## Notes

- Several workflows call each other. For example, the sales agent calls its sub-agents through the Execute Workflow tool, so import the whole folder and reconnect the references.
- Some AI nodes use free models, which have rate limits. Switch the chat model node if you hit them.

## What I learned

Most of the learning came from debugging real problems: OAuth setup, webhooks behind a tunnel, vector dimension mismatches, tool-calling with small models, and API rate limits.
