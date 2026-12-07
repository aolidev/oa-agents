---
name: article-structure
description: The shape of every guide or article - Why (one slide), What (2 to 6 concepts), How (one slide per step), a runbook built 1:1 from the steps - plus the questions to ask the operator first, the preview round, the cleanup before publishing and the fastest way to make the drafts. Use before planning, writing or reviewing a guide.
---

# Article structure

The project writing guide wins on conflict: it maps this shape to its own blocks, ids and tools. When the project names a template article, copy its shape for every new article unless the operator asks for another; read it before the first draft. Text follows Skill `my-voice`. Figures follow Skill `svg-figures`; interactive figures follow Skill `interactive-figures`.

## 1. Ask up front

Ask these in one message before any research. Give each a recommended answer, so the operator can reply "go".

1. **Why angle:** gap (what most people miss), problem and fix, or before and after.
2. **Concepts:** the 2 to 6 terms, and their format: one interactive overview, or one slide per concept.
3. **Steps:** the list, in order, one action each.
4. **RACI:** show the table below with the default filled in. Ask only for the exceptions.
5. **Code:** AWS, Azure and GCP by default. Ask for any other platform, or "no code" for a step.
6. **Reference:** a sibling guide or series to follow: for tone only, or for structure too? One guide or a series? Which sections are out?
7. **Destination:** drafts in the portal (through its tools) or files in the repo?
8. **Tools:** check that the upload and the remove tools exist before the work starts; a missing one blocks the cleanup.

```
| Step | R | A | C | I |
| 1 <action> | Engineering | Workload owner | FinOps | - |
```

Default RACI: Workload owner is Accountable, Engineering is Responsible, FinOps is Consulted, nobody is Informed. A step that FinOps runs alone (for example, finding the spend) has FinOps as R and A. Use only the project's persona list; a role that is not on it is a code change, not a word in the text.

## 2. Why (one slide)

- **Problem:** 2 to 4 simple sentences. The pain the reader already feels.
- **Goal:** one sentence: what this guide helps the reader solve.
- **Source:** one source with the number or fact that backs the claim. Official or primary data only.
- **Figure:** at best one figure that shows the problem. Callout style (Skill `svg-figures`, house styles) when the problem sits in several places.

## 3. What (concepts)

- 2 to 6 concepts. Each explains one part of the Why problem. A term that solves nothing in Why does not belong here.
- Each concept has four parts: the term, a plain definition, what it costs or changes, and one self-check question the reader can answer from their own bill or console ("Do you pay for volumes no instance uses?"). A self-check question is not a rhetorical question: the reader can check the answer.
- Each concept links to the How step that solves it ("Read more" to the step anchor). The What section is then the map, and the reader jumps from it to the detail.
- Format: one interactive overview (Skill `interactive-figures`) or one slide per concept. Never both.
- No separate "The steps" overview slide in How: the What overview does that job.

## 4. How (steps)

- One slide per step. The step id is the same id the runbook uses for that step.
- Layout, top to bottom: the RACI row, then text and code side by side at 50:50.
- **Text:** one command or action, what to look for in the result, a link to the runbook step. Add detail here, not in What.
- **Code:** AWS, Azure and GCP, each checked against the official docs of that cloud (Firecrawl). No checked command: no code panel for that cloud, never a command from memory.
- Group long step lists in one sentence on the first step ("Steps 1 and 2 find the spend, steps 3 to 8 trim it, steps 9 and 10 guard the result.").

## 5. Runbook

- Built from the How steps 1:1: same order, same ids, same titles, same RACI.
- Each runbook step links back to its guide slide, and the start step links to step 1.
- Check after every change to How: same count, every anchor resolves.

## 6. Preview round

- Show every figure and interactive page to the operator before upload: a rendered image, or the page in a viewer.
- One round of feedback a figure. Record each correction as a rule for next time (the project writing guide or the skill that owns it).

## 7. Cleanup before publishing

1. List the media the draft names. List the media in the store with the guide's prefix.
2. Every file in the store that no draft names: show the list to the operator, then remove it only with consent.
3. Remove the slides, chapters and links that point to removed content. Every anchor resolves.
4. Re-check the runbook 1:1 (section 5).

## 8. Fastest way to the three drafts

The three drafts are the content file `<topic>.md`, the runbook and the guide.

1. One message: the questions in section 1.
2. On the answer, in parallel: `content-writer` (the text, the step commands from Firecrawl) and one `graphics-architect` per figure (the figures need only the concept list).
3. In parallel: `editor` on the text, `graphics-builder` per brief.
4. Preview round (section 6).
5. One pass makes the runbook and the guide from `<topic>.md` (the project's model author), runbook first, so the guide links to real step ids. Verify both, then save as drafts.
6. Cleanup (section 7). The operator publishes.

## Definition of Done

- [ ] Why has a problem, a goal, one source and at most one figure.
- [ ] Every concept maps to a Why problem and links to its How step.
- [ ] Every step has RACI, text and code (or an explicit "no code"), and the same id in the runbook.
- [ ] The runbook matches How 1:1; every anchor resolves.
- [ ] No unused media in the store; the operator confirmed each removal.
