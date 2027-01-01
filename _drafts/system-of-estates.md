---
layout: post
title: "From One Estate to a System of Estates"
description: >-
  One person steering many agent-run repos is one estate. What changes with more people,
  more projects and more companies, and why only the last one makes a system of estates.
excerpt: More people, more repos, more companies. Three ways an agent estate can grow, what each one does to review, and why only separately owned estates form a system of estates.
keywords: agentic estate, estate engineering, system of systems, code review, agent orchestration, A2A, qte77
categories: [agents, ai, tooling]
---

**TL;DR.** An *estate* is a set of agent-run repos under one owner: the person or company that sets its
goals and rules. It can grow in three ways: more people,
more projects, more companies. The first two make a bigger estate. Only the third can make a *system of
estates*, and only if the estates do something together that none can do alone. In all three, we expect
review to be the tight spot. That is a hypothesis, and some of the evidence speaks against it.

The [previous post][steering] described how one person steers the qte77 estate, and ended with this next
step. qte77 is still one owner's estate. What follows is reasoning and reading, not a report on something we run.

## 1. The lens: review

Agents make changes cheaper to produce. We think someone still has to understand them before they are merged. If
cheaper output leads to more output, the demand for review may grow faster than the people who can do it.
Jevons made that kind of argument about coal in the 1860s: it is ["a confusion of ideas"][jevons] to suppose
that using fuel more efficiently means using less of it.

We found no source that measures this effect for code review, so we treat it as a hypothesis. Here is what we
did find:

- **For it:** Faros, a vendor, sees more unreviewed merges in its data from 22,000 developers, and reads this
  as ["review capacity is not growing at the same rate"][faros] as AI output. That reading is its own.
- **For it:** Margaret-Anne Storey describes [cognitive debt][storey] as "the erosion of shared understanding
  across a team". It is a concept paper without data.
- **Against it:** in public GitHub repos, the share that merged every agent-made pull request without review
  [fell from 34% to 13%][opinions] between May 2025 and February 2026. This counts whether a review happened,
  not how good it was.
- **Against it:** even for energy, a review of the research found ["little support"][rebound] for the idea that
  efficiency gains raise total use, while noting that the effect on whole economies is not well understood.

## 2. More people: still one estate

Put several people in charge of the same agents and the estate does not split. They share the repos, the
rules and the goals. What changes is who may decide what, and who reviews.

Independent review is the part to protect. The same study of public repos looked at merged pull requests that
nobody but their own developer had checked. On average per repo, that was [40.1% of the agent-made ones and
21.5% of the human ones][opinions]. The result depends on one choice: if the person who started the agent counts
as an independent reviewer, it turns around. We would not count them, because they chose the task and want it
done. So a second person in the estate helps most when they look at work they did not start.

That leads to three rules we would begin with:

- Each goal has one owner.
- The person who starts an agent's work does not give its only approval.
- When two people give the agents conflicting instructions, it is written down whose counts.

We found no study of several people steering one shared coding agent, so these are our starting points, not
findings.

## 3. More projects: a larger estate

More repos under one owner raise a different question: where does a rule live? One that is copied into every
repo goes stale. One that is kept in the centre does not fit every repo.

Two existing systems answer it in opposite ways:

- **The local rule wins.** For Copilot Chat on GitHub.com, a repository's instructions
  [come before the organisation's][copilot].
- **The central rule wins.** In cloud landing zones, a central policy such as an AWS
  [service control policy][scp] sets limits that the accounts below it cannot exceed.

Both make sense, because they handle different things. Defaults, such as style or the order of work, can be
instructions that a repo overrides. Limits, such as who may merge or which secrets an agent can read, have to be
enforced from above, where no repo and no agent can change them.

The split matters for review too. A limit that is enforced needs no reviewer in each pull request. A rule that is
only written down has to be checked by someone in every repo, so the work grows with each repo added.

With one owner who sets the goals for all of it, this is still one estate, however many repos it has.

## 4. More companies: a system of estates

This is where the shape changes. Each company has its own goals, budget and rules, and can stop at any time.
No single owner commands all the parts. (What counts is the separate owner, not the company: two independently
run estates inside one company would qualify as well.)

Systems engineering has a name for that: a *system of systems*. Two tests set it apart from one large system: the
parts [run independently and are managed independently][sebok]. The ISO definition adds a third: together they
provide [a capability that none of them has alone][iso].

| Growth | Runs on its own | Managed on its own | Result |
| --- | --- | --- | --- |
| More people | no | no | one estate |
| More projects | each repo can, but the goals and rules are common | no | one larger estate |
| More companies | yes | yes | a system of estates, if they achieve something together |

The last condition matters. Two companies that use the same protocol are simply two estates. It takes a shared
result, such as an order that one company's agents place and another's fulfil.

What crosses the boundary should be small. The [A2A specification][a2a] for communication between agents draws
the line in a useful place: agents work together based on "declared capabilities and exchanged information",
without needing to share their internal plans or tools. For estates, we would draw it like this:

- **Shared:** what an agent offers, the messages, and evidence that the agreed result was delivered.
- **Kept inside:** goals, rules, prompts, memory and the review process.

Review gets hardest here, because you cannot read the other side's work. You can only check what arrives. So the
checks on the agreed result have to be written before the work starts, and by more than one side.

## 5. What we would test first

- **People:** count how many merged changes were reviewed by a person who did not start them. Reviews by agents
  are counted separately. This needs at least two people, so qte77 cannot measure it yet.
- **Projects:** split the rules into defaults and limits, and check that every limit is enforced, not just
  written down.
- **Companies:** nothing yet. It needs a second estate with a different owner and a result worth sharing.

If review turns out not to be the tight spot, the first count should show it: the share of independently
reviewed changes would hold while the number of changes grows.

[steering]: /estate-steering-and-orchestration/
[jevons]: https://www.econlib.org/library/YPDBooks/Jevons/jvnCQ7.html
[faros]: https://www.faros.ai/blog/ai-speed-trap-takeaways
[storey]: https://arxiv.org/abs/2603.22106
[opinions]: https://arxiv.org/abs/2607.07980
[rebound]: https://ideas.repec.org/a/oup/renvpo/v10y2016i1p68-88..html
[copilot]: https://docs.github.com/en/copilot/concepts/prompting/response-customization
[scp]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html
[sebok]: https://sebokwiki.org/wiki/Systems_of_Systems_(SoS)
[iso]: https://cdn.standards.iteh.ai/samples/71957/4928d5d3a59b495584a81b587a5c6070/ISO-IEC-IEEE-21841-2019.pdf
[a2a]: https://a2a-protocol.org/latest/specification/
