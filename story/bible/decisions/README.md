# Writing decisions (ADRs)

This directory holds one ADR file per **writing decision**: canon changes,
chapter approvals, steers, rulings, escalations, and style rulings. Process,
tooling, and workflow decisions do not belong here — their logic lives in the
file they govern (e.g. `process/workflow.md` for whole-workflow rules,
`.opencode/roles/` and `.opencode/agents/` for role behavior, `AGENTS.md` for
repo-wide rules). Per-agent notes under `story/agent-notes/` are non-binding
memory and workflow manager reports under `story/manager/` are observations;
neither is an ADR.

## Files

- One decision per file, named `D<n>-<short-kebab-title>.md`.
- Writing decision numbering starts at **D1**. Never renumber existing ADRs;
  new decisions always take the next unused number.
- There is no aggregate decision log. List this directory to see the
  decisions, and read every ADR whose scope touches your task. Before any
  review, steer, ruling, or canon change, read the decision ADRs so you do not
  re-litigate a settled issue.
- Every ADR is immutable: never edit, delete, reorder, or renumber an existing
  file. To correct or supersede an earlier decision, create a new ADR that
  cites the old ID (`Supersedes: D<n>`). If an existing ADR is changed
  accidentally, stop, report the exact change to the author, and restore the
  original text without altering any other file.

## ADR template

```markdown
# D<n> — <short title>

- **Date:** YYYY-MM-DD
- **Type:** canon-change | chapter-approval | steer | ruling | escalation | style
- **Scope:** <chapter, character, setting entry, or whole project>
- **Authority:** author | director | advocate
- **Supersedes:** <D<n> or none>

## Decision
<the binding ruling or change, standing on its own>

## Context
<what prompted it; the request, dispute, or proposal and its sources>

## Consequences
<what changes, ripple effects, follow-ups, or debt>
```

## Authority

- `author` — final; overrules are logged with the objection noted.
- `director` — binding per issue, unless it would contradict canon or a logged
  ruling; then escalate to the author.
- `advocate` — domain approval, logged by the orchestrator.

Types: `canon-change` | `chapter-approval` | `steer` | `ruling` | `escalation` | `style`.
