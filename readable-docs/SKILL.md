---
name: readable-docs
description: Write or rework a plan, proposal, design or other document so a busy, non-specialist reader gets it at a glance, without losing any detail. Produces two versions of the same doc, a complete one for agents written first and a short, visual one for people cut down from it, kept in step by a headings check and tested on a fresh reader. Use when asked to make a doc human-readable, readable, shorter or "less of a wall of text"; to write a plan, proposal, design or migration doc for a team, a manager or a vendor; or to update a doc already written this way.
---

# Readable docs

One document, two versions:

- **People version**, `docs/<name>.md`: only what its readers need, with diagrams carrying the key ideas. Short sections, short sentences, nothing extra.
- **Agent version**, `docs/agents/<name>.md`: complete. Every step, check, question, risk and decision, each with its reason, its source and who owns it.

If the repo already has a convention for this (look for "Docs", "Rules for plans" or "Style" in `AGENTS.md` or `CLAUDE.md`, or a `plans/` and `plans/agents/` pair), follow it: its rules win over this skill. Write both versions as files in the repo, or where the user says. Don't host or publish them unless the user asks.

## 1. Gather

- Read the material, the repo's doc rules, and the conversation that led to it.
- Settle who reads the people version and what they must do with it: decide, approve, answer, or carry it out. That decides everything you cut.
- If the audience is unclear and it changes what you cut, for example a vendor versus our own team, ask one short question.
- **If the reader is meant to make the design or plan themselves**, for example someone the user is coaching, write a brief instead of the answer: the goal, the guardrails (each with its reason in the agent version), what already exists, the questions their design must answer (each with the facts it depends on, never the answer), where to start, the open questions outside the team, and how it will be reviewed. Name no services, states or mechanisms beyond the guardrails. Keep any full design you already wrote out of their repo, as the reviewer's reference.

## 2. Write the agent version first, complete

The people version is cut from the agent version, never the other way round.

- **Top line:** status (proposal, draft or agreed), date, who it's for, and where its facts come from.
- **First section, "Rules for this <plan|proposal|doc>":** the spec for the people version.
  - Who reads it and what they need from it.
  - What it holds, as a list of topics.
  - What it leaves out.
  - Which key ideas get a diagram.
  - Standing assumptions, each stated as an assumption until answered, and tied to an open question.
  - Audience rules. For a doc that goes to a vendor: no people's names, nothing commercial (buying, contract, escrow, licence, terms, price), none of our assessments of them.
- **Then "In short"**, then one section per topic, then sections only agents need: **Decisions** (what, who, when), **Risks** (each with its mitigation) and **Sources**.
- **Every claim carries its reason and source:** "(Name, 9 Dec 2026)", a document and its section, or "counted on <date>". A guess is marked as an assumption, never written as a fact.
- **Every open question** names who answers it and what its answer decides.
- **When a conclusion changed** during the work, record what was believed, why it was wrong, and who challenged it.

## 3. Cut the people version

Shape, in this order:

1. **Title**, then one line: "Proposal, <date>. For <readers>." Say what is not built or agreed yet.
2. **"In short":** three to five bullets. Each starts with a bold claim of three to five words, then one or two sentences. A reader who stops here knows the plan.
3. **Assumptions** in one paragraph that starts with "**Our assumptions:**".
4. **One section per key idea**, ordered so that each needs only what came before. Use the same heading text as the agent version.
5. **Open questions** as a short pick, in a "Question | Who answers" table.
6. **Order of work or next steps**, as a numbered list.

How to show things:

- **Diagrams wherever a picture is faster than text.** Never cap how many; cap each one's complexity, at about ten boxes. Pick the type by the idea:
  - an order of moves or a data flow: `flowchart`;
  - the states something goes through: `stateDiagram-v2`;
  - who does what, in which order: `sequenceDiagram`, with three or four participants;
  - stages that each have one action: a colour-coded `flowchart`, then a two-column table.
- **Tables** for lists a reader scans: two columns where possible, short cells, no walls of text.
- **A numbered list** only for a strict sequence. **Bullets** hold one fact each.

What to cut, because the agent version keeps it: the reasoning behind each choice, sources, the decisions log, risks, limits and internals, long lists of edge cases, and dates or durations nobody has agreed. Replace a list of failure scenarios with the few actions we might take and what triggers each.

The two versions never link to each other.

## 4. Writing rules

- Write for a busy reader who isn't a specialist: short, plain sentences, one fact per bullet.
- Define each term in a few words the first time it appears, for example "DNS, where our web addresses point", or with a "Piece | What it does here" table when several arrive at once.
- Say "we" for our side and "you" for the reader when the doc goes to another team or a vendor.
- Lead with what happens, not why. The why lives in the agent version.
- Name each thing the same way everywhere, in both versions. Introduce our own names too, not only technical terms: tools, services, repos, colleagues' roles. A name that is also an ordinary word, such as a tool called "Monday", reads as the ordinary word: qualify it every time ("the Monday board").
- Never state a guess as a fact. Write hidden assumptions down as assumptions.

## 5. Check before you finish

1. **Headings in step:** run `scripts/docs-in-sync.sh <people doc> <agent doc>` from this skill (or the repo's own script). Every `##` and `###` heading of the people version must appear, in order, in the agent version, and neither may link to the other. With no arguments it checks every `docs/*.md` and `plans/*.md` against its `agents/` folder.
2. **Skim test:** read only the headings, "In short" and the diagrams. Is the plan obvious? If not, fix or add a diagram before adding words. Judge as a busy person skimming, above any checklist or word count.
3. **Fresh-reader test:** give a fresh subagent only the people version: no conversation, no agent version, no other files. Ask it to explain the plan back in five sentences, list every term it had to guess, every place it had to reread or that relied on something explained later, any contradiction, and the question a reviewer would most likely ask. Compare its explanation with the agent version's "In short". Fix every gap or misreading in the people version, and run it again with another fresh subagent if the fixes were large. A fresh reader also finds gaps in the design itself, such as a promise one section makes and another breaks. Fix those in the agent version first, then cut the people version again.
4. **Audience pass:** search the people version for people's names and commercial words when it goes outside the team, and for customer data, secrets and account numbers always.
5. **Assumptions audit:** list only the assumptions that could be wrong and would change the plan if they were. Check that each is stated in both versions and tied to an open question. Ask the user about the riskiest.
6. **Mermaid:** put labels with punctuation in quotes, use `<br/>` for line breaks, and give a state with spaces an alias (`state "Left out" as LeftOut`). GitHub renders mermaid blocks.

## 6. Changing the doc later

Edit the agent version first, then the people version, in the same commit, and run the checks again. When a fact the doc relies on changes, update both.

## Why these rules

They come from reviews of docs written this way:

- One long doc read as a wall of text. Two versions fixed it: the crucial points with diagrams for people, the full picture for agents.
- "Why are there no diagrams?" A brief that allowed one small diagram produced a doc with almost none. Judge a people doc by how it reads at a glance.
- Too many edge-case scenarios buried the plan. List the actions and what triggers each instead.
- Everything the readers didn't need came out, including names and the commercial side in a doc for a vendor.
- Readers tripped over a section that used an idea explained later, and over events out of order. Order matters.
- Hidden assumptions surfaced late. Now they're written down from the start.
- For slides or a Miro board made from the doc: visual-heavy and text-light, since the text already lives in the doc.

## Report

Tell the user the two file paths, what the fresh reader misread and what you changed because of it, and the open questions. Don't commit unless asked.
