---
layout: post
title: "One Operator, Many Agent Repos: How the qte77 Estate Is Steered"
description: >-
  A design for one person steering a set of agent-run repos by exception, what we kept of
  that steering model, what we shelved, and how the estate grew.
excerpt: A design for one person steering the qte77 repo set by exception, why most of the steering model is deliberately not built, and how the estate grew from the 2025 eval repos.
keywords: agentic estate, estate engineering, agent orchestration, operating model, eval-driven development, qte77
categories: [agents, ai, tooling]
---

**TL;DR.** The design: one person steers a set of agent-run repos, which we call an *estate*: goals set from
the top, evidence traced from the bottom, intervention only on exceptions. Most of the steering
model is deliberately not built, and we say which parts and why. Section 4 traces how the
estate grew, from the 2025 eval repos to plugins, orchestrators and fetchers.

**Update, 2026-12-29: the goal half of this is not running.** We checked the post against the
repos. Most parts of the small version we chose to build exist, but no goal has gone through them:

- **Goals file:** [`goals.json`][goals-json] was created on 2026-04-27 with an empty goals list, and
  no goal has been added since.
- **Eval gate:** it runs on pull requests in the qte77 repo, but only checks for an eval when one closes
  an issue labelled `goal`. No issue has that label, so it has checked none so far. That is zero
  closed key-result cycles against the three we set as a condition for building more.
- **`goal_id` on plans:** the plan schema has had the optional field since 2026-10-31. No plan sets it.
- **Rollup:** it runs only by hand, and the [status page][status] says no goals are defined.
- **Weekly exception query and its liveness test:** we found no script or scheduled job for either in
  the qte77 repo or the two orchestrators.

So read the goal loop in section 2 as the design, not as a description of a normal week. The
"In practice" check at the end of that section did happen. The next step is a human
one: writing the first goals.

**Update, 2026-12-31: the first two goals are set.** `goals.json` now holds two goals with one key result
each, and the [status page][status] lists them. Neither key result is closed yet, so the loop is still
unproven.

## 1. Why an estate, not a repo

One repo with an agent in it is a tooling question. Many repos run by agents, with one human
responsible for all of them, is a governance question: who sets the goals, what counts as done,
and when does the human step in. We call the repo set an "estate" (in use in
[qte77/qte77 since at least 2026-06-18][pr109]) and the layer that governs it *estate engineering*, our
own proposal (2026-11-29) described in our [disciplines landscape][landscape], not an established term.

## 2. Steering: top-down goals, bottom-up evidence

The operating model, first committed on 2026-06-29, is designed to have one human steer the
estate from the top: set goals, approve at a few high-leverage gates, re-prioritise. Evidence flows back from the
bottom (code, story, spec, goal), so the operator steers by exception: intervene only when a
signal leaves its expected band, instead of inspecting everything. The first commit of the goal
operating loop followed on 2026-07-12. The loop, which no goal has gone through yet, is:

```text
goal -> plan (goal_id) -> parallel fan-out across repos -> eval-gated PRs -> exception review
```

Two details matter. An "exception" is a discrete, deterministic event, such as a key result with
no passing eval past its horizon, a stalled issue or an unlinked PR, to be surfaced by a weekly
query, which the repos do not have yet. It is not a statistical threshold. And silence has to mean on-track, not that the detector is
asleep, so the check needs its own liveness test.

The estate is also meant to steer by goals and by outside signals (merges into other people's
projects, office outcomes such as an invoice paid), never by its own contribution graph. A full graph is an
easy target, and aiming for it means making commits for the graph's sake.

**In practice.** We are testing small decision models as a replacement for the chat-model call
that triages papers for our research feed. A rule fixed before the first run picked each model's
acting threshold on one week of labelled papers (W40). Before changing anything, agents labelled
a later week (W48) in two blind passes, and we scored all three models on it. Ranking held up
(ROC-AUC 0.93 to 0.95), but the threshold did not: at the W40 threshold, the most accurate model's acted
answers were wrong 12 times in 78 instead of 4 in 90, all false accepts on borderline papers. The
same rule now picks a stricter threshold that sends half the papers to review. One week of
in-sample numbers would have made the W40 threshold look safe. The numbers and their limits are in
our [decision-models landscape][decision-models].

## 3. What we shelved

Before building, we ran an adversarial pass (2026-06-28) that conceded every advantage to
existing tools and kept only what survived an independent red-team. Almost everything fell. The
fatal flaw was that an eval written by the operator who benefits from "achieved" is self-certified,
not independent. The one thing that survived is the forcing function: a written eval with a
target on a key result before any agent touches it. We also changed our wording: the internal eval
is "pre-committed", not "objective".

The decision was to build a minimal spine that visibly works (a seed goals file, an eval gate of
about 50 lines, and a `goal_id` on plans) and to keep the rest shelved: the knowledge-bundle
format, the closed-world validation layer, the ontology file, automation of the learning ladder
and multi-tenant infrastructure. The record lists the revisit conditions, among them the gate
running across at least three closed key-result cycles and a second tenant closing its loop
without per-tenant cost blowing up. Its own meta-risk is the one to remember: building the spine
is the yak-shave the model exists to prevent. The full record is in the
[operating model][opmodel].

## 4. How the estate grew

![Timeline in five lanes from the January 2025 eval repos and the 2025-07-07 CABIO concept to
RAPID-spec-forge-legacy, claude-code-plugins and ralph-loop-cc-tdd-wt-vibe-kanban-template, the
polyforge-orchestrator, office-forge-orchestrator, doc-pipeline-engine and polyfetch-scrape
repos, and the qte77 operating model. Archived repos have dashed outlines.][lineage-light]{: .img-light}
![Estate lineage timeline, dark variant][lineage-dark]{: .img-dark aria-hidden="true"}

*Lineage of the estate, 2025 to 2026. Dates are repo creation dates from the GitHub API, checked
2026-11-30.*

- **Evals first (2025).** The oldest repos are eval projects, created between 2025-01-01 and
  2025-01-19: `LM-Py-REP-Loop-legacy`, `HybridRAG-eval`, `VisAgent-Proto` and `Agents-eval`, the
  largest of the four, all archived now. `agentic-market-research-to-gtm` (2025-08-12) was the
  first of the `agentic-*` pipeline repos. Evaluating agents first is why the steering model asks
  for an eval before work starts.
- **A spec pipeline (2025-07 to 2026-04).** `context-engineering-template-legacy` (first commit
  2025-07-07) coined the BRD, PRD, FRD pipeline and the "CABIO" vision. The only repo named CABIO,
  `CABIO-test` (2026-02-26), was renamed `RAPID-spec-forge-legacy` and archived, with its last
  push on 2026-04-26.
- **Taken apart into parts (2026).** The spec pipeline was not kept as one product. Under the
  qte77 repo (the estate's META layer), spec methodology went into the spec-forge plugin
  in `claude-code-plugins` (2026-02-22). The implementation driver is
  `ralph-loop-cc-tdd-wt-vibe-kanban-template` (2026-01-18), with `research-ralphy` and
  `learnings-ralphy` as offspring. The dev and office cockpits became orchestrators (next bullet).
  A doc-search and memory plugin is planned.
- **Orchestrators and fetchers (2026).** `polyforge-orchestrator` (2026-03-17) is the dev cockpit
  and `office-forge-orchestrator` (2026-03-27) the office one. `doc-pipeline-engine` (2026-04-20)
  and `polyfetch-scrape` (2026-04-23) are the document and fetch pipelines.
- **Research as a feedback source.** `ai-agents-research` (2026-03-08) is the estate's research
  corpus, where the estate-engineering idea was written up against other work on loops and
  harnesses. `agentic-grounded-persona-eval` (2026-08-29) and `agentic-signal-to-concept`
  (2026-09-01) extend the `agentic-*` eval line.

## 5. Lessons and what is next

- Write the eval before the work. It is cheap, and it is the only part of the model that
  survived the red-team.
- Do not call self-graded results objective. Anchor credibility on outside signals.
- Build what visibly works and shelve the rest in a decision record, so it is not proposed again
  from scratch.
- Check lineage dates against the API, not memory.

**Next: a system of estates.** This is our working term for steering several separately run
estates, each with its own guardrails, KPIs and owner, instead of one. Systems engineering already
has a name for that shape: a system of systems. The [SEBoK][sebok-sos] treats operational and
managerial independence of the parts as what sets one apart from a single large system, and
ISO/IEC/IEEE [21839][iso-21839] covers its life cycle. qte77 is still one owner's estate, so this
level is a direction, not something we run yet.

[pr109]: https://github.com/qte77/qte77/pull/109
[sebok-sos]: https://sebokwiki.org/wiki/Systems_of_Systems_(SoS)
[iso-21839]: https://www.iso.org/standard/71955.html
[goals-json]: https://github.com/qte77/qte77/blob/main/goals.json
[status]: https://github.com/qte77/qte77/blob/main/STATUS.md
[landscape]: https://github.com/qte77/ai-agents-research/blob/main/docs/sdlc-lcm/agentic-engineering-disciplines-landscape.md
[opmodel]: https://github.com/qte77/qte77/blob/main/docs/operating-model.md
[decision-models]: https://github.com/qte77/ai-agents-research/blob/main/docs/non-cc/reference/system-1-decision-models-landscape.md
[lineage-light]: /images/estate-lineage-light.svg
[lineage-dark]: /images/estate-lineage-dark.svg
