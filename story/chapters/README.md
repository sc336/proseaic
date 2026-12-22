# Chapters

One directory per chapter: `chNN/` containing:

- `chapter.md` — the prose. First line carries a status comment:
  `<!-- status: draft | in-review | approved -->` (updated by the
  orchestrator; `approved` is only set with a `chapter-approval` ADR in
  `story/bible/decisions/`).
- `summary.md` — the continuity record, written by the writer after approval
  (one-question session). Later chapters' writers read all summaries; the
  director reviews them for arc coherence.

## summary.md template

> **Length bound:** the whole summary fits on one screen — roughly 350 words,
> bullet lists, no prose paragraphs. The summary checker blocks on bloat past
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
- Checker findings deferred by ruling; the next writer addresses them.
```
