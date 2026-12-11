# auth.md

Authentication for `https://qte77.github.io` and for the agenthud API at
`https://agenthud-api.abizz.dev`. Neither issues or requires credentials of its own: there is no
OAuth, no API key, no account, no authorization server and no client registration.

## This site

`https://qte77.github.io` is a static GitHub Pages site. Every page and file on it is public and
needs no credentials.

## agenthud API

The live agent described in [`/.well-known/agent-card.json`](https://qte77.github.io/.well-known/agent-card.json)
and [`/openapi.json`](https://qte77.github.io/openapi.json).

- **Agent routes, no credentials:** `GET /.well-known/agent-card.json`, `POST /a2a` (A2A JSON-RPC)
  and `POST /mcp` (MCP Streamable HTTP). They are open to any caller, with CORS
  `Access-Control-Allow-Origin: *`. `POST /a2a` and `POST /mcp` are rate-limited per client IP;
  over the limit, `/a2a` answers with a JSON-RPC error and `/mcp` with HTTP 429. A `GET` on `/a2a`
  or `/mcp` returns a JSON capability descriptor.
- **Browser demo route, not for agents:** `POST /agent/render` accepts only requests whose
  `Origin` is `https://qte77.github.io`, is rate-limited per client IP, and needs a Cloudflare
  Turnstile token, a human check an automated client cannot pass. Agents use `/a2a` or `/mcp`
  instead.
- **Browser demo key relay:** in the demo, a visitor can use their own model-provider key. The API
  passes that key through to the provider for that origin only; it is the visitor's credential, not
  one the API issues.

## Errors

| Status | Meaning |
| --- | --- |
| 403 | Origin not allowed, or Turnstile verification failed (browser demo routes only) |
| 429 | Rate limit exceeded (`/a2a` reports this as a JSON-RPC error instead) |

Source: the agenthud worker code at commit
[`967ac9b9`](https://github.com/qte77/agenthud-agui-a2ui/tree/967ac9b93684a95a3023ff21a00bbc0ab89a8ca8/worker/src).
