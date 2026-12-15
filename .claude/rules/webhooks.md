---
paths:
  - "app/api/**/route.ts"
---
# Webhook routes
- req.text() BEFORE JSON.parse — signatures cover the raw bytes.
- Verify the signature first. 401 on mismatch, then do the work.
- GHL signs with RSA-SHA256 (public key). Everyone else here: HMAC.
- Log one line per request: route, status, duration ms.
