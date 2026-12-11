---
layout: page
title: Developers
permalink: /developers/
---

Machine-readable entry points on this site, and the live agent they describe.

## Discovery files

- [`/llms.txt`](/llms.txt): site summary for language models.
- [`/.well-known/agent-card.json`](/.well-known/agent-card.json): A2A Agent Card for agenthud.
- `/.well-known/ard.json`: Agentic Resource Discovery (ARD v0.91) manifest
  listing that agent card.
- `/.well-known/api-catalog`: API catalog (RFC 9727 linkset) pointing
  at the OpenAPI description.
- [`/openapi.json`](/openapi.json): OpenAPI 3.1 description of the agenthud API.
- `/auth.md`: authentication. None is needed; the file explains the rate limits and the
  browser-only routes.

## agenthud API

Base URL `https://agenthud-api.abizz.dev`:

- `POST /a2a`: A2A JSON-RPC `message/send`, returns an A2UI component batch.
- `POST /mcp`: MCP over Streamable HTTP, with the tools `render_ui` and `validate_a2ui_batch`.

Documentation: [agenthud](/agenthud-agui-a2ui/) and its
[repository](https://github.com/qte77/agenthud-agui-a2ui).
