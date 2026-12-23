# Chapters

One directory per chapter: `chNN/` containing:

- `chapter.md` — the prose. First line carries a status comment:
  `<!-- status: draft | in-review | approved -->` (updated by the
  orchestrator; `approved` is only set with a `chapter-approval` ADR in
  `story/bible/decisions/`).
- `summary.md` — the continuity record, written by the writer after approval
  (one-question session). Later chapters' writers read all summaries; the
  director and summary advocate review them for arc coherence and fidelity.
  Writers read summaries, not review logs.
- `review-log.md` — the orchestrator's terse, mechanical process record for
  the chapter pipeline. It is the workflow manager's data source for advisory
  uptake and priority-drift tracking; it is not canon and not an ADR.

## summary.md template

> **Length bound:** the whole summary fits on one screen — roughly 350 words,
> bullet lists, no prose paragraphs. The summary advocate blocks on bloat past
> this bound; if the chapter genuinely needs more, propose a ruling instead.

```markdown
# Chapter N summary

## Events
- What actually happens, in order.

## Character beats
- Per major character: what they learn, decide, feel — and what they now KNOW.

## Canon changes approved in this chapter
- Entries added to bible files (cite the decision ADR ID).

## Foreshadowing planted
- Threads opened (cite the plot.md ledger rows updated).

## Open threads
- Dilemmas and questions live going into the next chapter.

## Debt list carried forward
- Advocate findings deferred by ruling; the next writer addresses them.
```

## review-log.md template

Written/updated by the orchestrator before hand-off (and after every pass that
changes an outcome). Keep it terse: IDs, dispositions, and one-line reasons —
no prose retelling of the chapter.

```markdown
# Chapter N review log

## Active concerns
- <slug> — standing | scope-matched (why active for this chapter)

## Blocking items and outcomes
- [<advocate> <ID>] <one-line finding> → fixed / routed to steer / accepted by ruling <ADR>

## Advisory dispositions
- [<advocate> <ID>] <one-line advisory> → incorporated | declined | deferred — <writer's one-line reason>

## Contested calls
- <concerns/advocates involved> — outcome: <what won> — basis: writer choice | author priority | director ruling <ADR>
- <presentation/priority-drift observations if any>

## Verify result and debt carried
- Verify: <closed-list result per advocate or "all fixed">
- Debt carried forward: <new findings / deferred items>
```
