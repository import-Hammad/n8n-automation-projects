# AI Sales Team (multi-agent)

A business-development agent that coordinates specialised sub-agents to find prospects, reach out, record deals in the CRM, and book demos. It is built from small workflows that call each other.

## Ideal customer profile used

A senior member of the finance team (Director or VP, not C-suite) at a mid-market consulting firm in the US: senior enough to decide, but hands-on and aware of the team's pain points.

## How it fits together

    Business Dev Manager (main agent)
       |-- Prospecting sub-agent --- also exposed as an MCP server
       |-- SDR sub-agent ----------- writes and sends email, checks the CRM
       |-- RevOps sub-agent -------- looks up people and organisations in Pipedrive
       |-- Deal recording sub-agent  creates deals in Pipedrive
       |-- Demo booking sub-agent -- books meetings in Google Calendar

The manager decides which sub-agent to call and passes it a task. Each sub-agent is a separate workflow with its own tools and instructions.

## Workflows

| File | Role | Main nodes |
|------|------|------------|
| `business-dev-manager.json` | Orchestrator. Triggered by a new file in Google Drive, reads it, and delegates to sub-agents. Sends a Pushover alert. | Google Drive trigger, Extract from file, AI Agent, Call n8n Workflow tools, Pushover |
| `prospecting-sub-agent.json` | Finds companies and contacts that match the profile. Returns structured results. | Firecrawl tool, HTTP Request tool, Structured Output Parser |
| `prospecting-mcp-server.json` | Exposes the prospecting sub-agent as an MCP tool so other AI clients (for example Claude) can call it. | MCP Server Trigger, Call n8n Workflow Tool |
| `sdr-sub-agent.json` | Sales development rep: drafts and sends outreach and checks the CRM. | Gmail tool, Pipedrive tool |
| `revops-sub-agent.json` | Looks up people and organisations in Pipedrive. | Pipedrive, Structured Output Parser |
| `deal-recording-sub-agent.json` | Creates deals in Pipedrive and sends an alert. | Webhook, Pipedrive, Pushover |
| `demo-booking-sub-agent.json` | Books demo meetings and confirms. | Google Calendar tool, Webhook, Pushover |

## Setup

1. Import all seven files into n8n.
2. Create credentials for: Google Gemini, Google Drive, Google Calendar, Gmail, Pipedrive, Firecrawl, and Pushover.
3. In `business-dev-manager`, open each Call n8n Workflow tool and select the matching sub-workflow from your own instance (the references point to my workflow IDs and must be re-selected).
4. In the MCP workflow, set Authentication to Bearer Auth and create your own token.
5. Replace the placeholders: `YOUR_PUSHOVER_USER_KEY`, `YOUR_SHEET_ID`, `you@example.com`.

## Things I learned

- A sub-agent works best with one clear job and a short, strict system message.
- Tool calls fail silently when the model is weak: switching to Gemini fixed most loops.
- Always set a maximum number of agent iterations to protect API credits.
- Pipedrive needs numeric IDs, so values returned by an agent must be converted to numbers.
