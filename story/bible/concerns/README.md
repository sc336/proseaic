# Concerns

This directory holds one **author-owned** file per concern: standing criteria
the author wants the team to advocate for (tone, symbolism, product placement,
a class rubric, legal or contractual requirements, or anything else). A
concern is not a character and has no evolving state; characters stay under
`story/bible/characters/`. One generic **concern advocate** role
(`.opencode/roles/advocate-concern.md`) is spawned per active concern by slug,
so adding a concern needs no new agent.

- File name: `<slug>.md` in lowercase kebab-case (e.g. `tone.md`,
  `class-rubric.md`). The slug is what the brief names.
- The **author** creates, modifies, retires, and sets severity/priority/scope,
  like `story/bible/style.md`. Agents never edit these files; the director may
  draft wording if the author asks.
- The concern file is the **concise binding contract**. Long-term rationale,
  examples, history, and interpretations go in the concern advocate's private
  non-binding notes at `story/agent-notes/advocate-concern-<slug>/`. The
  writer reads the concise concern file, not the notes.
- What the text does or does not contain is a fact question: whether a passage
  meets a stated criterion is settled by re-reading and, if needed, the
  director or summary advocate — not by authority. Severity and priority are
  the author's choice.

Author guide: `docs/working-with-advocates.md` (in a story repository:
`system/docs/working-with-advocates.md`).

## Template

```markdown
# Concern: <human-readable name>

- **Slug:** <slug> (matches this file name)
- **Status:** active | retired
- **Scope:** standing | chapters <3, 5-7> | arc: <arc name>
- **Priority / balancing note:** <optional author note for conflicts; e.g.
  "higher priority than <concern>" or "beat/voice always win over this">
- **Advisory cap:** 3 (optional; default 3 per review, a cap not a target)

## Purpose
One or two sentences: what the author cares about and why it matters to this
story. No broad mission statements; this file is a working checklist for the
advocate.

## Rules

### R1 — <short rule name>
- **Severity:** BLOCKING | ADVISORY
- **Criterion:** For BLOCKING, an operational test the writer can apply (what
  must be present/absent/within bounds). Not a vague aspiration.
- **Positive example:** A short concrete illustration of satisfying the rule.
- **Negative example:** A short concrete illustration of violating it.

### R2 — <short rule name>
- **Severity:** ADVISORY
- **Criterion:** ...
- **Positive example:** ...
- **Negative example:** ...

## Out of scope
What this concern does not care about (avoid overlap with built-in advocates
and other concerns).

## Evidence requirement
Findings must cite the rule ID (`R<n>`) and quote the passage. Blocking
findings must tie the passage to the stated criterion.
```

## Limits (strong advisory guidance, not enforced)

These are strong advisories from the design discussion, deliberately **not
enforced** while the author is tuning the system. The workflow manager reports
on them and treats them as open tuning questions; cap-related policy choices
still belong to the author.

- **Start small:** keep **1–3 standing concerns** active at once. More is
  usually a sign to scope or merge them.
- **Scoped active per chapter:** keep the number of scoped concerns active for
  any one chapter small (a couple of overlapping lenses is plenty). Prefer
  named chapters/arcs over `standing` when a concern only matters in places.
- **Total advocate load:** a chapter already runs setting, character, plot,
  conformance, craft, and voice advocates. Each extra concern advocate adds a
  review to read and a set of advisories for the writer to weigh.
- **Per-concern advisory cap is enforced:** `ADVISORY` findings and
  opportunities are capped at 3 per review by default (a ceiling, not a
  target). The concern file may set a different `Advisory cap`.
- **Avoid checklist prose and collisions:** long lists of don't-do rules
  encourage signalling in the prose and collide with each other. Write few,
  operational rules with examples and an explicit *Out of scope* section; use
  the workflow manager's reports to spot overlap, zero-yield concerns, and
  recurring declined advisories.

See `docs/working-with-advocates.md` for plain-language guidance, worked
examples (tone, symbolism for a class, product placement), and how to choose
severity and priority.
