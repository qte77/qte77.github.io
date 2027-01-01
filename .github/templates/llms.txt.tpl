# ${PROJECT_NAME}

> ${PROJECT_DESC}

## About

- [About](https://qte77.github.io/about/): owner, the qte77 estate, ecosystem map, topics
- [Operating model](https://github.com/qte77/qte77/blob/main/docs/operating-model.md): qte77 is a governed operating model for an agentic estate; by design, goals steer top-down and evals trace achievement bottom-up; built in the open, with parts not running yet
- [Goal status](https://github.com/qte77/qte77/blob/main/STATUS.md): current goals and how far each one is
- [Developers](https://qte77.github.io/developers/): machine-readable entry points on this site
- [README](https://raw.githubusercontent.com/qte77/qte77.github.io/master/README.md): repo metadata, theme attribution

## Agent-native

- [agenthud — live A2UI demo](https://qte77.github.io/agenthud-agui-a2ui/): an agent composes a safe, catalog-restricted UI from natural language (AG-UI + A2UI) — Demo replay + a live BYOK tier, no key needed.
- [agenthud A2A Agent Card](https://agenthud-api.abizz.dev/.well-known/agent-card.json): the agent's machine-readable skills + endpoints.
- [agenthud MCP server](https://agenthud-api.abizz.dev/mcp): call `render_ui` (prompt → A2UI batch) and `validate_a2ui_batch` over MCP Streamable HTTP.
- [agenthud A2A endpoint](https://agenthud-api.abizz.dev/a2a): A2A JSON-RPC `message/send` → a rendered A2UI batch.
- [agenthud OpenAPI 3.1 spec](https://qte77.github.io/openapi.json): the agent-native API surface (A2A, MCP, keyless render) — typed request/response schemas + operationIds.

## When to use

Reach for **agenthud** to turn a natural-language request into a safe, catalog-restricted A2UI interface — or to validate an A2UI batch — over MCP, A2A, or the browser demo. It runs free server-side models, so it needs no API key.

## Featured posts

- [One Operator, Many Agent Repos: How the qte77 Estate Is Steered](https://qte77.github.io/estate-steering-and-orchestration/): a design for one person steering a set of agent-run repos by exception, and what was shelved
- [Ledgerline — the Blocker Isn't Capability, It's the Audit Answer](https://qte77.github.io/ledgerline-governed-sync-agent/): hackathon build of a cross-system sync agent whose writes a human authorises first
- [An Open Agentic Coding Harness](https://qte77.github.io/open-agentic-coding-harness/): how the open repos around Claude Code fit together: loop, plugins, senses, evaluator
- [Building a Trustworthy Agent Loop for a Physical Lab](https://qte77.github.io/open-self-driving-lab-agent-loop/): the thesis and plan for an open, low-cost self-driving lab
- [A $150 Pipetting Robot from a Stock 3D Printer](https://qte77.github.io/pipettebot-sub-150-pipetting-robot/): cheap lab automation via Anycubic i3 + DLAB dPette+, PC-as-host, Apache-2.0
- [GraphJudge — Measuring How Agents Collaborate](https://qte77.github.io/agentx-agentbeats-writeup/): AgentBeats competition entry, graph-based MAS coordination assessment
- [AI Agents-eval — Comprehensive Analysis](https://qte77.github.io/ai-agents-eval-comprehensive-analysis/): research MAS evaluation framework on PeerRead
- [AI Agents-eval — Papers Meta Review](https://qte77.github.io/ai-agents-eval-papers-meta-review/): meta-review across 50+ agent evaluation papers
- [AI Agents-eval — Enhancement Recommendations](https://qte77.github.io/ai-agents-eval-enhancement-recommendations/): forward-looking improvements

## Subscribe

- RSS: https://qte77.github.io/feed.xml
- Sitemap: https://qte77.github.io/sitemap.xml

## Author

- GitHub: https://github.com/qte77
- Framework: https://github.com/qte77/qte77
- Polyforge orchestrator: https://github.com/qte77/polyforge-orchestrator
- Claude Code plugins: https://github.com/qte77/claude-code-plugins
