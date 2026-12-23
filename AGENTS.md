# Writing System

This repo is the reusable writing system for an agent-team novel workflow. It
is not a story repo and holds no live story canon. Live stories live in their
own repos and consume this system as a dependency. The templates under `story/`
show the layout each story repo uses.

- Before changing the workflow, role definitions, or story templates, read
  `process/workflow.md` — it is the operating manual for the team, and it
  defines budgets, approvals, and escalation.
- `scripts/new-story.sh` scaffolds a new story repository from this repo
  (see `README.md`, "Setting up a new story repository").
- Story repos hold their own canon under `story/` (pitch, bible, chapters).
  Follow the workflow's change-control rules there. Writing decisions are one
  immutable ADR per file under `story/bible/decisions/`; never edit, delete,
  reorder, or renumber an existing ADR — corrections and supersessions are
  new files citing the old ID. Process/tooling decisions live in the files
  they govern.
- Concerns live under `story/bible/concerns/` as author-owned standing
  criteria, with one generic concern advocate per active concern. Per-agent
  notes under `story/agent-notes/` are private, non-binding memory; workflow
  manager reports under `story/manager/` are observations, not canon or ADRs.
- The team's shared role instructions live in `.opencode/roles/`; paired
  pipeline and interactive definitions live in `.opencode/agents/`. To run
  the pipeline, use `/swarm` or select **orchestrator-pipeline**. To talk
  directly to a role, start a new session and use its `/chat-…` command
  (including `/chat-advocate` for a concern advocate and `/chat-manager` for
  the workflow manager). Authority settles choices; the text settles facts —
  see the workflow.
- `skills/` and `references/` are craft reference material; the team consumes
  them read-only.
- The author guide for declaring concerns and reading advocate/workflow
  manager output is `docs/working-with-advocates.md`.

Keep this repo story-agnostic: story-specific instructions, canon, and config
belong in the story repo.
