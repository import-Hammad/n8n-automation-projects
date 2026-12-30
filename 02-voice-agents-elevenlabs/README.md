# Voice Agents with ElevenLabs

Two ways of talking to an n8n agent by voice.

## Workflows

| File | What it does |
|------|--------------|
| `browser-voice-assistant.json` | A web page records your voice and sends it to an n8n webhook. n8n transcribes it with ElevenLabs, an AI agent writes a reply, ElevenLabs turns it into speech, and the audio is returned to the page. |
| `voice-tool-portfolio-sheet.json` | A webhook tool for an ElevenLabs conversational agent. The agent sends `{"question": "..."}`, an n8n agent answers from a Google Sheet, and the answer is returned for the voice agent to read out. |

## Flow

    Voice -> ElevenLabs agent -> tool call (HTTPS POST) -> n8n webhook -> AI agent -> answer -> spoken reply

## Setup

1. ElevenLabs needs a public HTTPS address, so run n8n behind a tunnel (for example Cloudflare Tunnel) and set the `WEBHOOK_URL` environment variable to the tunnel address.
2. Publish the workflow and use the Production URL (`/webhook/...`), not the Test URL.
3. In the ElevenLabs tool: method POST, one body parameter named `question` that the model fills in.
4. For the browser assistant, allow CORS on the Webhook node (Options, Allowed Origins).
5. Credentials: ElevenLabs API key, Google Gemini, Google Sheets.

## What I learned

- A test URL only listens for one request, so it can't be used for a live call.
- A free ElevenLabs plan cannot use voices from the Voice Library through the API (error 402). Pick a default voice.
- On Windows, binary files (audio) can fail with EPERM when n8n's data folder is a bind mount. A Docker volume for the storage folder fixed it.
- The voice agent only calls a tool if its prompt and the tool description say when to use it.
