# Character files

One file per named character, in lowercase kebab-case (e.g.
`character-name.md`). Created by
the director in Phase 1; afterwards only through the workflow's change
control (the character's advocate reviews entries; the director approves
anything that touches plot or other characters; contradictions of existing
canon go to the author). Writers never edit these files — they propose.

**Major characters** have a standing character advocate invoked on every
chapter they appear in. Promoting a character to major (and giving them a
standing advocate) is an author call. The character advocate's private,
non-binding notes live under `story/agent-notes/advocate-character-<name>/`.

Concerns (tone, symbolism, product placement, class rubrics, and the like) are
not characters and have no evolving state; they live as author-owned standing
criteria under `story/bible/concerns/` with one generic concern advocate per
active concern.

## Template

```markdown
# <Name>

> Maintained under process/workflow.md change control. One-sentence identity.

## Identity
- Role in the story: ...
- One-line essence: ...

## Core (Want / Need / Wound / Lie)
<!-- See skills/fiction-workshop/references/character-work.md -->
- Want (conscious goal): ...
- Need (unconscious truth they must learn): ...
- Wound (past injury driving them): ...
- Lie (the false belief they act on): ...

## Voice
- Speech patterns, vocabulary, rhythms; what they never say.

## Knowledge timeline
- What they know and when they learn it (chapter refs). Character advocates
  use this for impossible-knowledge objections.

## Relationships
- Per character: stance, history, how it shifts.

## Dilemmas ledger
| Dilemma | Raised (ch) | Status | Resolved (ch) |
|---|---|---|---|
| | | open | |

Status: `open` → `forced` (they had to act) → `resolved` / `abandoned`.

## Arc notes
- Where they are in their arc, chapter by chapter, briefly.
```
