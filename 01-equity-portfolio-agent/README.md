# Equity Portfolio Agent

An AI agent that helps rebalance a small investment portfolio kept in Google Sheets.

## How it works

1. The sheet lists each fund (ticker, quantity) and how much of it counts as equity or fixed income.
2. The agent gets the latest closing prices from Marketstack and writes them to the sheet.
3. The sheet calculates total value and the equity / fixed-income split.
4. The agent suggests new quantities to reach the target mix and sends the result by Pushover and Gmail.

## Workflows

| File | What it does |
|------|--------------|
| `portfolio-rebalancer.json` | Starts from a form submission. The agent uses the Google Sheets, Marketstack, Gmail and Pushover tools, then an If node sends a success or failure alert. |
| `portfolio-chat-agent.json` | Chat version: ask questions about the portfolio in the n8n chat. Uses Google Sheets and Marketstack, with memory. |

## Sheet layout

| Column | Meaning | Formula (row 2) |
|--------|---------|-----------------|
| A Ticker | Fund symbol | |
| B Quantity | Units held | |
| C Equity ratio | Share of the fund that is equity | |
| D Fixed income ratio | Share that is fixed income | |
| E Price | Latest price (filled by the agent) | |
| F Total value | Current value | `=B2*E2` |
| G New quantity | Suggested quantity | |
| H New total value | Value after rebalancing | `=G2*E2` |

Equity share of the portfolio: `=IFERROR(SUMPRODUCT(F2:F6,C2:C6)/F7,0)`

## Setup

1. Create the sheet with the columns above and import the workflows.
2. Credentials needed: Google Sheets, Marketstack (API key), Gmail, Pushover, and a chat model (Google Gemini or OpenRouter).
3. In the Marketstack tool, turn on the Latest filter.
4. Replace `YOUR_SHEET_ID`, `YOUR_PUSHOVER_USER_KEY` and `you@example.com`.

## What I learned

- Marketstack refuses to run without a date filter, so use Latest.
- The agent needs a system message that tells it to use its tools and not ask permission.
- Free models hit rate limits; switching to Gemini fixed it.
