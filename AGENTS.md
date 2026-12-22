# Project Cubecrash

This repo hosts a collaboratively written novel produced by an agent team.

- Before any story work, read `process/workflow.md` — it is the operating
  manual for the team, and it defines budgets, approvals, and escalation.
- Story canon lives under `story/` (pitch, bible, chapters). Follow the
  workflow's change-control rules. Writing decisions are one immutable ADR per
  file under `story/bible/decisions/`; never edit, delete, reorder, or
  renumber an existing ADR — corrections and supersessions are new files
  citing the old ID. Process/tooling decisions live in the files they govern.
- The team's shared role instructions live in `.opencode/roles/`; paired
  pipeline and interactive definitions live in `.opencode/agents/`. To run
  the pipeline, use `/swarm` or select **orchestrator-pipeline**. To talk
  directly to a role, start a new session and use its `/chat-…` command.
  Authority settles choices; the text settles facts — see the workflow.
- `skills/` and `references/` are craft reference material; the team consumes
  them read-only.
