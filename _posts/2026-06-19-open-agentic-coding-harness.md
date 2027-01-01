---
layout: post
title: An Open Agentic Coding Harness — the Loop, the Plugins, the Senses, the Eval
description: >-
  Five open repos that turn Claude Code into an autonomous coding harness — a TDD
  loop in git worktrees, a plugin marketplace, local-first voice + vision,
  recursive agent teams, and a deterministic evaluator in progress. Started Jan–Apr 2026.
excerpt: Five open Apache-2.0 repos turn Claude Code into an autonomous coding harness — a TDD loop in parallel git worktrees, a plugin marketplace, local-first voice + vision, recursive agent teams, and a deterministic evaluator in progress. Here's how they fit, with honest dates.
keywords: agentic coding, Claude Code, agent harness, ralph loop, TDD, git worktrees, agent evaluation, multi-agent, coding agents, plugins, qte77
image: /images/agentic-harness-map.png
categories: [agents, ai, eval, tooling]
---

**Corrected on 2027-01-01.** The first version described the evaluator, the `ralphy` nodes and the quality benchmark as working; they were, and still are, in progress. It also called `cc-senses` fully on-device, which its optional edge-tts voice is not. Names and sources are updated, and the plugin and skill counts are removed.

**TL;DR.** Over four months (Jan–Apr 2026) I started five open repos that turn Claude Code into an autonomous coding harness: a **loop** that implements stories test-first in parallel git worktrees ([`ralph-loop`][ralph]), a **plugin marketplace** that arms the agent with skills ([`claude-code-plugins`][plugins]), local-first **voice + vision** so it can speak, listen, and read a screen ([`cc-senses`][senses]), a way to **nest agent teams** by clearing Claude Code's own recursion guard ([`cc-recursive-team-mode`][recursion]), and a **deterministic evaluator**, still in progress, meant to grade five CLI coding agents head-to-head ([`coding-harness-eval`][eval]). All Apache-2.0. This post maps how they fit — with honest creation dates, not a tidy after-the-fact story.

![An open agentic coding harness — the Ralph loop at the center, armed by plugins, given voice and vision, nesting agent teams, with a deterministic evaluator in progress][harness-map]

## The loop — `ralph-loop`

The spine is a Bash-driven autonomous loop. [`ralph-loop-cc-tdd-wt-vibe-kanban-template`][ralph] picks the next story from a `prd.json`, drives Claude Code through a **Red → Green → Refactor** cycle (it refuses to mark a story done without a failing-test `[RED]` commit before the `[GREEN]` implementation), runs `make validate`, retries up to three times, and loops until every story passes. With `N_WT > 1` it runs several agents **in parallel git worktrees**, scores each result (stories passed, test count, coverage, lint penalties), and merges the best — optionally with a Claude-as-judge pass and human approval. A `LEARNINGS.md` is appended after every story and re-read before the next, so knowledge compounds across the run. An optional Vibe Kanban board ([community-maintained][kanban] since April 2026) shows story status live.

It's Geoffrey Huntley's ["Ralph" technique][ralph-technique] — he coined it in **July 2025** (a bare `while`-loop re-feeding a fixed prompt), it went mainstream when **Anthropic shipped an official Ralph plugin in December 2025**, and HumanLayer's [brief history][ralph-history] (Jan 2026) tells the full arc. `ralph-loop` (**created 2026-01-18**) isn't Ralph reinvented — it's Ralph wired to Claude Code with TDD discipline and parallel git worktrees, built as the technique went mainstream. It's the first piece of *this* cluster, and the center of everything below.

## The plugins — `claude-code-plugins`

A loop is only as good as what its agent can reach for. [`claude-code-plugins`][plugins] is a self-hosted Claude Code plugin marketplace, installable with a single `claude plugin marketplace add qte77/claude-code-plugins`. It covers language dev loops (python/rust/go/typescript/cpp/embedded), a `planner` agent and codebase-hardening passes, OWASP/MAESTRO/ATLAS security auditing, a market-research fan-out, and a `cc-meta` layer for context compaction, session hand-off, and parallel-worker orchestration — the harness's self-management. Plugins can even ship `.js` workflow scripts for multi-repo fan-out. **Created 2026-02-22.**

## The senses — `cc-senses`

[`cc-senses`][senses] gives the agent physical I/O it normally lacks, **local-first**: `/speak` (TTS via a Kokoro → edge-tts → Piper → espeak ladder), `/listen` (STT via Moonshine or Vosk with voice-activity detection, injected straight into the Claude Code PTY), and `/see` (a local vision-language model that describes the screen in ~120 tokens — versus ~1,600 for shipping the raw image to a cloud vision API). It hooks `Stop` for auto-read and `SessionStart`/`SessionEnd` to manage the VLM server. **Created 2026-04-04**, and renamed from `cc-voice-plugin-prototype`. Speech and vision run on-device, with one exception: the optional edge-tts voice sends its text to Microsoft's cloud.

## Nesting agents — `cc-recursive-team-mode`

Claude Code sets `CLAUDECODE=1` and refuses to spawn itself recursively. [`cc-recursive-team-mode`][recursion] unsets that single variable so `claude -p` can run as a subprocess **from inside a running session**, and can optionally enable experimental teams mode (`--teams`) for parallel multi-agent orchestration. It captures the subprocess's `stream-json` into a typed `RunResult` (exit code, duration, tokens, cost in USD, tool-call list) and reconstructs subagent trees from the session JSONL. **Created 2026-03-23.** This is the primitive that lets the harness orchestrate — and audit — agent teams.

## Measuring it — `coding-harness-eval`

You can't trust a harness you can't measure. [`coding-harness-eval`][eval] (named `coding-agent-eval` when this post came out) is **in progress**: its graders are implemented, but the runner, the collector and the specs are not, so it has not graded an agent yet. The design runs five CLI coding agents — Claude Code, Cline, opencode, Codebuff, and Antigravity CLI — **headless, in isolated git worktrees, on identical fixture-backed specs**. It grades with three *deterministic* graders (does `make validate` pass; how much does the agent's diff overlap the canonical one; what fraction of changed files stayed in scope) — **no LLM-as-judge in phase 1** — and is planned to report mean ± stddev over N=3 runs, in an AgentBeats-compatible schema, with `cc-recursive-team-mode` driving and parsing the runs. **Created 2026-03-23** — the same day as the recursion primitive it is designed around.

## The supporting cast

The five repos above don't stand alone:

- [`ai-agents-research`][ai-research] (Mar 2026) — a continuously-updated field catalog of sandboxing, orchestration, and plugin patterns across coding agents; it explicitly links the recursion and eval repos and feeds them.
- [`multi-tasking-quality-benchmark`][mtq] (Mar 2026) — is designed to correlate WakaTime activity with code-quality metrics, to ask whether session patterns (or human-vs-agent authorship) track quality.
- [`learnings-ralphy`][learnings-ralphy] / [`research-ralphy`][research-ralphy] (Apr 2026) — "ralph offspring": experimental nodes, **not yet running end to end**, intended to turn our own learnings and the research collected in `ai-agents-research` into tested patches for the `ralph-loop` template.
- [`Agents-eval`][agents-eval] (Jan 2025, archived June 2026) — the original PydanticAI multi-agent evaluation framework; the lineage this all descends from (see the earlier [eval write-ups][eval-posts] and the [AgentBeats GraphJudge post][agentbeats-post]).
- [`context-engineering-template-legacy`][ctx-template] (Jul 2025) — the precursor: a BRD → PRD → implementation template that predates the formal loop.

## What it powers

The harness isn't the point — what it builds is. Several agentic applications run on the same Claude Code orchestration:

| Application | What it does | Created |
| ----------- | ------------ | ------- |
| [codebase → scientific report][codebase-report] | a repo becomes an IEEE-format, citation-backed report via `claude -p` subagents | 2025-08 |
| [market research → GTM][market-gtm] | landscape → PMF → go-to-market via CC subagents | 2025-08 |
| [polyforge-orchestrator][polyforge] | parallel coding agents across a multi-repo codebase | 2026-03 |
| [office-forge-orchestrator][office-forge] | parallel CC sessions across office projects (invoices, contracts, reports) | 2026-03 |
| [job offer → application kit][job-kit] | job feeds become tailored applications via CC Workflow-tool scripts | 2026-06 |

The market-research app has since become the last step of a three-tool suite, after [agentic-signal-to-concept][signal] and [agentic-grounded-persona-eval][persona].

Honest note: the two August-2025 apps **predate** `ralph-loop` — they ran on early Claude Code orchestration that the harness later formalized. The point of the harness is to make that orchestration repeatable, testable, and measurable.

## Timeline

The whole arc, by repository creation date (`git log --max-parents=0`):

| Date | Repo | Role |
| ---- | ---- | ---- |
| 2025-01 | Agents-eval | multi-agent eval framework (lineage; archived June 2026) |
| 2025-07 | context-engineering-template-legacy | BRD→PRD→code precursor |
| 2025-08 | agentic-market-research-to-gtm | early CC application |
| 2025-08 | agentic-codebase-to-scientific-report | early CC application |
| **2026-01** | **ralph-loop** | **the loop (harness spine)** |
| 2026-02 | claude-code-plugins | plugin marketplace |
| 2026-03 | ai-agents-research | research catalog |
| 2026-03 | multi-tasking-quality-benchmark | quality benchmark |
| 2026-03 | cc-recursive-team-mode | recursion / agent teams |
| 2026-03 | coding-harness-eval | deterministic evaluator (in progress) |
| 2026-03 | polyforge-orchestrator | parallel agents across repos (app) |
| 2026-03 | office-forge-orchestrator | parallel CC sessions (app) |
| 2026-04 | cc-senses | local-first voice + vision |
| 2026-04 | learnings-ralphy / research-ralphy | experimental ralph nodes (not yet running end to end) |
| 2026-06 | agentic-job-offer-to-application-kit | CC Workflow-tool app |

A clean read: build the **loop** (Jan), **arm** it (Feb), then in a single March burst add **research**, a **quality benchmark**, **recursion**, and an **evaluator**; give it **senses** and start its **ralph offspring** in April.

## Ahead of the vocabulary, mostly

The vocabulary for this kind of work mostly arrived *after* the work did — though not always. Lining up when each term was coined or hyped, when HumanLayer documented the discipline, and when the matching repo shipped:

![Ahead of the vocabulary, mostly — when terms were coined/hyped vs. HumanLayer's writing vs. qte77 ship dates][buzz-timeline]

| Term / technique | Coined / hyped | qte77 shipped | Gap |
| ---------------- | -------------- | ------------- | --- |
| Context engineering | [coined Jun 2025][ce-source] (Lütke, then Karpathy) | [`context-engineering-template`][ctx-template] — Jul 2025 | ~3 weeks after — fast adopt |
| Ralph (the technique) | [coined Jul 2025][ralph-technique] (Huntley); hyped Dec 2025 (Anthropic plugin) | [`ralph-loop`][ralph] — Jan 2026 | adopted as it peaked — didn't lead |
| Loop engineering (the term) | [in use by Jun 2026][loop-source] | `ralph-loop` — Jan 2026 | **~5 months before the earliest use we cite** |
| Harness engineering | [Anthropic on agent harnesses][harness-source], Nov 2025; the term [in use by Mar 2026][harness-term] | the harness cluster — Jan–Apr 2026 | in lockstep |

Not a priority claim — the ideas, and most of the words, were others'. The honest read is **cadence and faithfulness**: *context engineering* adopted within weeks of its coinage; *Ralph* (Huntley's, Jul 2025) implemented as it went mainstream — not before it; the broader *loop-engineering* practice shipped months before we found that phrase in use. Fast, faithful adoption; in one case the work came before the earliest use of the phrase we found.

## Quick answers

**What is the "Ralph loop"?** An autonomous agent loop — pick a story, write a failing test, make it pass, refactor, validate, repeat — coined by Geoffrey Huntley (July 2025) and mainstream by year's end. `ralph-loop` is a Claude Code + TDD + git-worktree implementation of it.

**Do I need all five repos?** No. The loop runs on its own; plugins, senses, recursion, and eval are independent layers you add as needed (the eval once its runner exists). They share one idea — Claude Code as the execution engine.

**Is this only useful for qte77's repos?** No. `ralph-loop` is a language-agnostic template (Python, embedded and TypeScript scaffolds ship; others are a `Makefile.<lang>` away), `claude-code-plugins` installs into any Claude Code setup, and `coding-harness-eval` is designed to grade five different CLI agents — not just Claude Code.

**How will the eval resist gaming?** By design, phase-1 grading is fully deterministic (validate pass/fail, diff overlap, scope adherence) with no LLM judge, run N=3 for variance, in isolated worktrees. The graders exist; the runner does not yet.

**What's the license?** Apache-2.0 across all five.

## Acknowledgements

- **Geoffrey Huntley** — the [Ralph technique][ralph-technique] the loop is named for.
- **HumanLayer** — a body of [context-engineering writing](https://www.hlyr.dev/blog) the harness leans on: ACE-FCA (the basis of its context-management rules), the instruction-budget and context-efficient-backpressure ideas, and [12-factor agents](https://www.hlyr.dev/blog/12-factor-agents) — surveyed in depth in [`ai-agents-research`][ai-research].
- **Anthropic** — Claude Code, and the long-running-agent harness guidance.
- The open models behind `cc-senses` — Kokoro, Piper, Moonshine, Vosk, Moondream2, and Qwen-VL.

[ralph]: https://github.com/qte77/ralph-loop-cc-tdd-wt-vibe-kanban-template
[plugins]: https://github.com/qte77/claude-code-plugins
[senses]: https://github.com/qte77/cc-senses-plugin
[recursion]: https://github.com/qte77/cc-recursive-team-mode
[eval]: https://github.com/qte77/coding-harness-eval
[harness-map]: /images/agentic-harness-map.svg
[ai-research]: https://github.com/qte77/ai-agents-research
[mtq]: https://github.com/qte77/multi-tasking-quality-benchmark
[learnings-ralphy]: https://github.com/qte77/learnings-ralphy
[research-ralphy]: https://github.com/qte77/research-ralphy
[agents-eval]: https://github.com/qte77/Agents-eval
[ctx-template]: https://github.com/qte77/context-engineering-template-legacy
[codebase-report]: https://github.com/qte77/agentic-codebase-to-scientific-report
[market-gtm]: https://github.com/qte77/agentic-market-research-to-gtm
[office-forge]: https://github.com/qte77/office-forge-orchestrator
[polyforge]: https://github.com/qte77/polyforge-orchestrator
[signal]: https://github.com/qte77/agentic-signal-to-concept
[persona]: https://github.com/qte77/agentic-grounded-persona-eval
[kanban]: https://vibekanban.com/blog/shutdown
[job-kit]: https://github.com/qte77/agentic-job-offer-to-application-kit
[ralph-technique]: https://ghuntley.com/ralph/
[ralph-history]: https://www.hlyr.dev/blog/brief-history-of-ralph
[buzz-timeline]: /images/buzzwords-vs-builds.svg
[ce-source]: https://addyo.substack.com/p/context-engineering-bringing-engineering
[harness-source]: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents
[harness-term]: https://www.humanlayer.dev/blog/skill-issue-harness-engineering-for-coding-agents
[loop-source]: https://addyosmani.com/blog/loop-engineering/
[eval-posts]: /ai-agents-eval-comprehensive-analysis/
[agentbeats-post]: /agentx-agentbeats-writeup/
