---
name: client-report
description: Weekly client status report from call summaries, CRM activity
  and the client profile. Use when asked for a client update, weekly report
  or status summary for a named client.
---
# Weekly report: $ARGUMENTS

Sources (skip any that fail and say which):
- call_summaries rows for this client, last 7 days (Module 14)
- CRM opportunities + notes updated in the last 7 days (lib/ghl.ts)
- profiles/<client-domain>.md if it exists (Module 17)

Write reports/<client>-<YYYY-MM-DD>.md:
1. Headline — one sentence: what changed this week
2. Wins (max 3)
3. Open commitments — each with an owner
4. Risks — only real ones, each with a proposed fix
5. Next week (max 3 bullets)

Rules: under 350 words. Every number cites its source. Never invent metrics.
Show me the draft. Do not email or post it.
