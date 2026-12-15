---
name: new-integration
description: Wire a new third-party API (CRM, form tool, meeting recorder,
  chat, payments) into this project. Use when adding a platform integration,
  an API client, or a webhook receiver.
---
# New integration: $ARGUMENTS

1. If I haven't given the official API docs URL, ask for it. Open it and
   confirm: base URL, auth header, rate limit, webhook signing scheme.
   Quote the exact doc lines you relied on.
2. Write ONE minimal curl that proves auth works. I run it myself —
   never ask me to paste a key into the chat.
3. Build lib/<platform>.ts: typed functions, auth from process.env,
   retry on 429/5xx with backoff + jitter (Module 11 rules), throw with
   status + body on failure.
4. If the platform sends webhooks: app/api/<platform>-webhook/route.ts.
   req.text() first, verify the signature exactly as the docs say,
   401 on mismatch, then parse.
5. Add every new env var to .env.example with a one-line comment.
6. Run npm run build. Report: files created, env vars I must set
   (local + Vercel), and one command to test it end-to-end.
