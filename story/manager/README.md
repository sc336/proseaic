# Workflow manager reports

Reports written by the **workflow manager** observer at the end of every
orchestrator session (a separate `.opencode/roles/workflow-manager.md` role).
The orchestrator runs the workflow; the workflow manager reads the persisted
record and recommends. Its reports are **not canon and not ADRs**, never block
hand-off, and never enter an advocate's brief.

## Files

- **Chapter sessions:** `chapter<NN>-log-<timestamp>.md` — e.g.
  `chapter03-log-20261223T153000.md` (timestamp `YYYYMMDDTHHMMSS`).
- **Non-chapter sessions** (Phase 1, disputes, author sessions):
  `session-log-<timestamp>.md`.
- Never overwrite an earlier report; use a fresh timestamped filename.

The manager's own long-term notes live separately at
`story/agent-notes/workflow-manager/`. Only the workflow manager writes under
`story/manager/`; the author reads the reports and uses them to tune, merge,
or retire concerns.

## What reports cover

- Concern health: findings per concern (blocking vs advisory), advisory
  uptake (`incorporated` / `declined` / `deferred`) and decline reasons,
  zero-yield concerns, always-declined concerns, recurring declined
  advisories.
- Contested-call outcomes and priority drift, including presentation-style
  bias (e.g. sharper wording winning contested calls) and unwritten de facto
  hierarchies.
- Overlap or duplication between concerns, built-in advocates, and
  `style.md`.
- Budget/steer pressure and how many concerns/advocates are active against
  the documented advisory limits.
- An explicit tuning assessment of the proposed limits (is a standing-concern
  cap useful and at what number? too many scoped concerns active? advisory
  volume manageable?).
- Recommendations only: keep, tighten examples, narrow scope, merge,
  demote/retire a concern, or raise a policy question for the author.

The data source is mostly `story/chapters/chNN/review-log.md` plus decision
ADRs, concern files, session notes, and plot/summaries as needed. The manager
may read notes across advocates for trend analysis but reports patterns, not
private reasoning.

Author guide: `docs/working-with-advocates.md` (in a story repository:
`system/docs/working-with-advocates.md`).
