---
layout: post
title: Copilot described itself. We checked.
description: >-
  An AI assistant described a set of Microsoft 365 Copilot features in detail. We checked 93
  of those claims against Microsoft's own documentation, one page and one date at a time.
excerpt: A how-to write-up, built largely from an AI assistant's description of its own product, turned into 93 separately checkable claims. We ran every one against Microsoft's own documentation, dated each source, and audited our own verdicts too. Most of it held up — the honest headline is mostly not false, often undocumented or overstated.
keywords: Copilot, Microsoft 365, SharePoint skills, Agent 365, Copilot Studio, Claude, Anthropic, Microsoft Foundry, AI agents, LLM self-description, fact-checking, claim verification, MCP
image: /images/TBD.png
categories: [agents, ai, eval, tooling]
---

**TL;DR.** A how-to write-up, built largely from an AI assistant's description of its own product, turned into 93 separately checkable claims once we pulled them apart one by one. We checked every one against Microsoft's own documentation, with the exact quote, the page's own date, and a verdict. Most of it held up: 49 claims were fully supported, 27 were partly right but overstated or missing a caveat, 11 couldn't be confirmed either way, and only 6 were flatly wrong. The headline isn't "the assistant lied" — it's **mostly not false, often undocumented or overstated.** Below: the counts, the most instructive misses, what that means for anyone trying to connect Copilot to their own systems, and the method we used to check our own work too. As of 2026-10-21.

<!-- TODO before publishing: add the chart, then uncomment.
![verdict × bucket](/images/TBD.svg)
*Counts of all 93 checked claims by verdict (supported / partly / unverifiable / refuted) and by bucket (checked / checked-absent / secondary-only / not-checked), pulled directly from this project's verdicts.json and verdicts.md, dated 2026-10-21.*
-->

## Act 1 — The fact-check

A claim here means one checkable sentence pulled out of the write-up — a feature exists, a limit applies, a date matters, a file is named a certain way. Each one went up against Microsoft's own documentation.

| Verdict | Count | Meaning |
| --- | --- | --- |
| Supported | 49 | Confirmed, with a quote and a page date |
| Partly | 27 | Part of it holds; another part is overstated, missing a caveat, or scoped to the wrong surface |
| Unverifiable | 11 | No vendor page confirms or denies it — absence, not refutation |
| Refuted | 6 | Vendor documentation directly contradicts it |
| **Total** | **93** | |

| Bucket | Count | Meaning |
| --- | --- | --- |
| Checked | 82 | A relevant vendor page exists and was read |
| Checked-absent | 6 | The relevant vendor page was read; the claim's specific wording simply isn't on it |
| Secondary-only | 3 | Only non-vendor sources describe this; no first-party page was found |
| Not-checked | 2 | Low-value or in-session-only items we didn't target |

The honest headline: only 6 of 93 claims were flatly wrong. Most of the gap between "said" and "documented" is either a missing caveat or a page that simply doesn't say either way — **mostly not false, often undocumented or overstated.**

Six claims worth sitting with:

**Two features, one wrong blanket claim.** One line in the write-up said Copilot in SharePoint has no saved, versioned workflow mechanism and no way to generate documents from a template. Neither half holds as stated: skills already turn a repeatable procedure into a reusable, saved asset, and a separate, GA-shaped feature generates finished Word documents from submitted form data. *Partly* — the docs don't separately confirm version history for skill definitions, and only three of the document-generation feature's Power Automate connector actions are labeled preview; the generation feature itself isn't [skills-doc], [doc-gen].

**Skills can't call out.** Documented as plainly as it reads: a skill "can't connect to external systems or execute custom code." It can only do what the signed-in user could already do, and doesn't expand access beyond what the host product provides. *Supported* [skills-doc].

**"Agent Assets" — display name vs. URL segment.** The assistant's own description said the internal library path has no space in its name. Microsoft's documented display name and path both use one: `/Agent Assets/Skills/<skill-name>/SKILL.md`. What's missing from the documentation is the literal browser or REST URL segment for that library — whether it keeps the space, percent-encodes it, or drops it isn't stated anywhere. *Partly* — not confirmed wrong, just unconfirmed [skills-doc].

**A `SHAREPOINT.md` that nobody documents.** The assistant also described a site-level context file — something in the shape of the `CLAUDE.md`/`AGENTS.md` convention coding agents already use — as auto-loaded by a built-in initialization skill. No Microsoft Learn or Support page documents this file, an auto-load mechanism for it, or an initialization skill that creates one. The only places describing it are non-vendor blogs. *Unverifiable* [skills-doc].

**A limitation we'll state as plainly as anyone else's.** Two separate, real gaps, both confirmed: in Microsoft 365 Copilot Chat, Anthropic's models are excluded from the EU Data Boundary and off by default for customers in the EU/EFTA and the UK — an administrator can change that default [subprocessor]. Hosted directly on Microsoft Foundry, Claude has no EU-region deployment type at all, only a Global Standard option and one non-EU regional option [claude-foundry] — which means no EU-region deployment type is offered, not that Claude can't be deployed at all from an EU-based resource using global routing. Both *supported*; we're naming our own vendor's gap here with the same plainness we'd use for anyone else's.

**Exactly right, down to the parameter names.** Preview-era admin PowerShell settings for Copilot in SharePoint keep working for a while after general availability. Confirmed, including the literal names: `KnowledgeAgentScope`, `KnowledgeAgentSelectedSitesList`, and `KnowledgeAgentSelectedSitesListOperation` are honored only through November 1, 2026. *Supported* [get-started].

Two more claims were never targeted at all — a self-reported inventory of roughly a hundred internal tool names, and whether deploying a skill silently creates its own automation flow. Both sit in the not-checked bucket, which is a different thing from confirmed-absent. The full set of 93 rows, with every quote and date, lives in [research-doc].

## Act 2 — What can (and can't) move into Copilot

This part is deliberately generic — no specific site, tenant, or deployment, just what the documentation says is possible for anyone building on this stack.

**Skills are instructions, not integrations.** They run inside the product, with the permissions the signed-in user already has, and nothing more [skills-doc]. If the goal is connecting Copilot to a system you built — an API, a database, anything outside the Microsoft 365 boundary — a skill is not the mechanism, by design.

**The actual bridge runs through Copilot Studio's tool-calling layer.** A low-code agent there can add an existing connector as a tool [connectors], or add a remote tool-calling server directly. That second path has three distinct surfaces at three different maturity levels: the standard, per-agent "add a tool" flow carries no preview label [mcp-add]; a flow scoped to one specific coding-assistant harness is explicitly preview [mcp-add]; and a tenant-wide registry that lets admins allow-list servers across every agent is also preview, and explicitly excludes two specific client surfaces while it's in that state [byo-mcp].

**Governance is consolidating, but not everywhere at once.** A centralized agent registry now spans most agent types in one admin view — approve, block, delete, reassign owner, from one console [agent365]. But Copilot-in-SharePoint's skill files sit entirely outside that registry: no admin on/off switch, no registry entry, governance limited to ordinary document-library permissions, the same as any other file in the library [skills-doc].

**And "governed" often just means "visible," not "scriptable."** The clearest admin API found for this area splits cleanly: listing and inspecting agents and packages carries no preview label, but updating, blocking, unblocking, or reassigning them is explicitly preview, and the whole surface requires its own separate license [package-api]. The tenant-wide allow-list for custom tool servers is the same shape — preview, its own license, its own service-principal requirement [byo-mcp].

None of this is a verdict on any particular product decision; it's what's documented as of today. The fuller map — what's scriptable, what's UI-only, and what's neither — lives in [research-doc].

## Act 3 — How we ran it

We borrowed the shape from a goal-and-evaluation pattern we already use elsewhere: state the claim as if it were a key result, write down the done-when — what vendor evidence would actually confirm or refute it — before looking anything up, gate publication on every claim clearing that bar, roll the results into one table, and bank anything we got wrong as a dated, written-down learning instead of quietly editing it away.

Concretely: every claim the write-up made was pulled out into its own row, with the exact wording preserved so nothing got paraphrased into something easier to confirm. Each row went to a verifier scoped to one source domain — SharePoint/Copilot docs, identity and permissions docs, billing docs, agent-governance docs — so nobody was fact-checking outside their lane. A skeptical challenge pass went over the first draft of verdicts, looking specifically for claims that generalized past their evidence. We kept an own-claims ledger auditing our own verdicts the same way we audited the write-up's, not just trusting the first pass. Every cited page was re-fetched right before publishing, since a status label or a date can move between the first check and the last. And the whole set went to an external, skeptical reviewer with no visibility into our first-draft assumptions.

That last step mattered: when we ran our own verdicts through it, the review caught two we'd called wrong that weren't, and ten more where our own wording had quietly stretched past what the page actually said.

Two lessons worth keeping. **Not-found isn't refuted.** A vendor page that doesn't mention something — the auto-loaded context file above, the literal URL segment for a library name — means the claim is unverifiable, not false; we kept those buckets separate on purpose. **Scope-stretching** is the quieter failure mode: a fact confirmed for one surface gets generalized to a different, unconfirmed one — exactly like the Claude-on-Foundry example above (no EU-region deployment type is not the same claim as "can't be deployed from an EU-based resource at all"), or like an `evals/` folder that's real as one vendor's own skill-authoring convention but isn't part of the open specification both vendors claim to follow [agent-skills-spec], [claude-code-skills]. Two rows in this set trace to the write-up's own phrasing rather than to anything an assistant said about itself: a project-file convention called `PLAN.md` [claude-code-memory], and a plural `SKILLS.md` form sitting next to the real, singular `SKILL.md` [claude-code-skills]. Neither vendor documents either one.

## Quick answers

**Can a SharePoint skill call my own API or run custom code?** No. Skills can only perform actions the signed-in user already has permission to do, and can't connect to external systems or execute custom code [skills-doc].

**Is tool-calling (MCP) in Copilot Studio still in preview?** It depends which surface. The standard, per-agent "add a tool" flow carries no preview label. A flow scoped to one specific coding-assistant harness is explicitly preview [mcp-add], and so is the tenant-wide registry that lets admins allow-list servers across the whole tenant [byo-mcp].

**Do Anthropic's models run inside the EU Data Boundary?** No. In Microsoft 365 Copilot Chat, Anthropic's models are excluded from the EU Data Boundary and off by default for customers in the EU/EFTA and the UK [subprocessor]. Hosted directly on Microsoft Foundry, Claude has no EU-region deployment type at all — only a Global option and one non-EU regional option [claude-foundry].

**Is there a default spending cap on Copilot Credits?** No specific default number is documented. An administrator has to actively choose, at setup, between an unlimited policy and a limited one [credits-setup].

**Does Microsoft Agent 365 govern SharePoint's skill files?** Not yet. Agent 365's registry already spans most other agent types, but Copilot-in-SharePoint skills have no admin on/off switch and no registry entry — governance is limited to ordinary document-library permissions [skills-doc], [agent365].

**What happens to the old PowerShell opt-in settings on November 1, 2026?** They retire. The preview-era parameters — `KnowledgeAgentScope`, `KnowledgeAgentSelectedSitesList`, and `KnowledgeAgentSelectedSitesListOperation` — are honored only through that date [get-started].

**Can an admin pick which model Copilot in SharePoint runs on?** No. It runs on a Microsoft-managed model with no exposed configuration [get-started].

## Acknowledgements

Thanks to the **Microsoft Learn** documentation team, whose dated, versioned pages made every one of these 93 claims checkable in the first place — disagreeing with a claim here is not a complaint about that documentation, it's the reason this post could exist at all. The open **[Agent Skills specification][agent-skills-spec]** at agentskills.io supplied the vendor-neutral baseline for the skill-packaging claims. And **Claude** ran the verification pass end to end, including auditing its own early verdicts for the same overstatement it was checking for elsewhere.

[skills-doc]: https://learn.microsoft.com/en-us/sharepoint/copilot-in-sharepoint-skills
[doc-gen]: https://learn.microsoft.com/en-us/sharepoint/copilot-in-sharepoint-structured-document-generation
[get-started]: https://learn.microsoft.com/en-us/sharepoint/copilot-in-sharepoint-get-started
[agent-skills-spec]: https://agentskills.io/specification
[claude-code-skills]: https://code.claude.com/docs/en/skills
[claude-code-memory]: https://code.claude.com/docs/en/memory
[subprocessor]: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
[claude-foundry]: https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry
[agent365]: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
[byo-mcp]: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-byo-mcp-server
[mcp-add]: https://learn.microsoft.com/en-us/microsoft-copilot-studio/mcp-add-components-to-agent
[credits-setup]: https://learn.microsoft.com/en-us/microsoft-365/copilot/usage-based-billing-copilot-credits-setup
[package-api]: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/overview
[connectors]: https://learn.microsoft.com/en-us/microsoft-copilot-studio/advanced-connectors
<!-- TODO before publishing: define the research-doc link used twice above. -->
