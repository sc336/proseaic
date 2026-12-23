# Agent notes

Private, persistent, **non-binding** memory for team agents. Notes let each
advocate retain long-term detail (rationale, detailed examples, history,
interpretations, candidate ideas) while keeping the writer-facing concern
files concise. Notes are **not canon** and never override canon, concern
rules, or decision ADRs.

## Layout

One directory per agent holding `notes.md` plus any long-term detail files:

```
story/agent-notes/
  advocate-setting/                 fixed built-in advocate
  advocate-plot/
  advocate-conformance/
  advocate-craft/
  advocate-voice/
  advocate-summary/
  advocate-character-<name>/        one per character
  advocate-concern-<slug>/          one per concern
  workflow-manager/
```

Create a directory on first use; it appears in `git status` as a normal story
file. The author may read all notes. Suggested contents for `notes.md`: what I
am watching, interpretations of rules/criteria that were settled (with ADR
references), recurring examples, candidate ideas for the author, and a short
history of past reviews.

## Boundary

- **Ownership:** each agent reads its own notes at session start and may write
  only its own directory. Existing read-only agents gain edit permission only
  to their own notes directory (the agent definitions scope it); the role
  instruction binds them to their own subdirectory.
- **Private to owner and author:** the workflow manager may read notes across
  advocates for trend analysis, but other advocates never see them, and notes
  never enter another advocate's brief. The workflow manager never leaks one
  advocate's private reasoning into another advocate's brief or report.
- **Writer does not read notes:** the writer reads the concise concern files
  so all concerns stay readable and bounded. Do not put a rule the writer must
  follow only in notes — put it in the concern file (author-owned) or
  `style.md`.
- **Non-binding:** notes never override canon, concern rules, or ADRs. If
  notes suggest a rule change, recommend it to the author through change
  control; concern advocates do not propose canon changes and return findings
  only.
- **Other roles:** writer/director/orchestrator already have canonical memory
  files (chapters, ADRs, session notes, review logs); do not duplicate that
  state in notes.

Author guide: `docs/working-with-advocates.md` (in a story repository:
`system/docs/working-with-advocates.md`).
