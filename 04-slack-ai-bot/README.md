# Slack AI Bot

An AI agent that replies when it is mentioned in a Slack channel.

## Workflow

`slack-ai-bot.json`: Slack Trigger -> AI Agent (OpenRouter chat model) -> Slack message.

## Setup

1. Create a Slack app and add the bot scopes `app_mentions:read`, `channels:history`, `channels:read` and `chat:write`, then install it to the workspace.
2. Slack must reach n8n over HTTPS: run n8n behind a tunnel and set `WEBHOOK_URL`.
3. In the app's Event Subscriptions, paste the n8n Production URL as the Request URL and subscribe to the `app_mention` bot event.
4. Turn Socket Mode off, because n8n's Slack Trigger needs normal webhook delivery.
5. Add the signing secret to the n8n Slack credential.
6. Invite the bot to the channel and publish the workflow.

## What I learned

- Slack kept saying the URL was verified while no events arrived: Socket Mode was on.
- Subscribing to every message made the bot answer its own replies in a loop. Trigger on mentions only.
- The test URL only catches one event, so use the production URL and check the Executions tab.
