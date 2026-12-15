---
name: deploy
description: Build, commit, push and deploy to production, then smoke-test.
disable-model-invocation: true
---
1. npm run build — stop on any failure.
2. git status + a short diff summary. Wait for me to say "go".
3. Commit with a one-line message. Push.
4. vercel --prod --yes, then curl -sI the live URL. Expect 200.
5. Report the deployed URL and commit SHA.
