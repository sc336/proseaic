# Writing Team Workflow

Operating manual for the agent team writing a novel. **Any session doing
story work reads this file first and follows it exactly.** The author is the
final authority; their rulings are logged as ADR files under
`story/bible/decisions/` and never overruled.

## Principles

1. **Files are memory.** Subagent sessions are short and disposable. Everything
   an agent needs or produces lives in this repo: a fresh session plus these
   files equals full context. Keep orchestrator sessions small too — one
   chapter (or one dispute) per session, state handed off via files. Per-agent
   notes are private, non-binding memory; review logs and workflow manager
   reports are process records, not canon.
2. **One question per consultation.** Every subagent invocation is a single
   bounded task with a single answer: draft this, review this, is this fixed,
   rule on this. Pipeline subagents never spawn subagents. Interactive writer,
   orchestrator, and workflow manager sessions may spawn only permitted
   interactive roles, one question at a time, with no recursion.
3. **The pipeline orchestrator owns the pipeline loop.** It may spawn only
   `*-pipeline` agents and enforces the hard budgets. Interactive sessions
   are separate, author-present conversations with bounded advocate
   consultations; they cannot spawn pipeline agents. The workflow manager is
   an observer, not a second orchestrator: it reads the record and writes a
   report, and issues no steers or rulings.
4. **Termination is structural.** Budgets (below) are enforced by the
   orchestrator refusing to spawn the next round. No budget, no round —
   disagreement cannot loop.
5. **Canon is controlled; the author owns the files.** Agents may change
   files under `story/bible/` only via *Change control*; the author may edit
   any file directly. Concern files under `story/bible/concerns/` are
   author-owned like `style.md`: the author creates, modifies, and retires
   them and sets severity and priority. Never erase an author decision. Each
   writing decision is an immutable ADR file under
   `story/bible/decisions/`; corrections and supersessions are new ADR files
   citing the old ID. When changing any pre-existing material, report exactly
   what changed and flag that its authorship may be unknown.

## The team

| Role | Shared instructions | Pipeline definition | Interactive definition |
|---|---|---|---|
| Orchestrator | `.opencode/roles/orchestrator.md` | `.opencode/agents/orchestrator-pipeline.md` | `.opencode/agents/orchestrator-interactive.md` |
| Director | `.opencode/roles/director.md` | `.opencode/agents/director-pipeline.md` | `.opencode/agents/director-interactive.md` |
| Writer | `.opencode/roles/writer.md` | `.opencode/agents/writer-pipeline.md` | `.opencode/agents/writer-interactive.md` |
| Setting advocate | `.opencode/roles/advocate-setting.md` | `.opencode/agents/advocate-setting-pipeline.md` | `.opencode/agents/advocate-setting-interactive.md` |
| Character advocate | `.opencode/roles/advocate-character.md` | `.opencode/agents/advocate-character-pipeline.md` | `.opencode/agents/advocate-character-interactive.md` |
| Plot advocate | `.opencode/roles/advocate-plot.md` | `.opencode/agents/advocate-plot-pipeline.md` | `.opencode/agents/advocate-plot-interactive.md` |
| Conformance advocate | `.opencode/roles/advocate-conformance.md` | `.opencode/agents/advocate-conformance-pipeline.md` | `.opencode/agents/advocate-conformance-interactive.md` |
| Craft advocate | `.opencode/roles/advocate-craft.md` | `.opencode/agents/advocate-craft-pipeline.md` | `.opencode/agents/advocate-craft-interactive.md` |
| Voice advocate | `.opencode/roles/advocate-voice.md` | `.opencode/agents/advocate-voice-pipeline.md` | `.opencode/agents/advocate-voice-interactive.md` |
| Summary advocate | `.opencode/roles/advocate-summary.md` | `.opencode/agents/advocate-summary-pipeline.md` | `.opencode/agents/advocate-summary-interactive.md` |
| Concern advocate | `.opencode/roles/advocate-concern.md` | `.opencode/agents/advocate-concern-pipeline.md` | `.opencode/agents/advocate-concern-interactive.md` |
| Workflow manager | `.opencode/roles/workflow-manager.md` | `.opencode/agents/workflow-manager-pipeline.md` | `.opencode/agents/workflow-manager-interactive.md` |

A concern advocate is one generic role parametrised by concern slug in the
brief (like the character advocate by character name): the orchestrator spawns
one `advocate-concern-pipeline` per active concern for a chapter. `advocate`
is the umbrella term for all setting/character/plot/conformance/craft/voice/
summary/concern roles.

## Files

```
story/pitch.md               the author's seed brief; editable until declared final
story/bible/setting.md       world facts, each with an ID ([SET-n])
story/bible/plot.md          premise, themes, beat map, thread ledger
story/bible/style.md         hard prose rules + banned-cliché list (author-approved)
story/bible/characters/      one file per character (template in README.md)
story/bible/concerns/        one author-owned file per concern (template in README.md)
story/bible/decisions/       one ADR file per writing decision (see README.md)
story/chapters/chNN/         chapter.md + summary.md + review-log.md
story/agent-notes/           private non-binding notes per agent (README.md)
story/manager/               workflow manager reports (README.md)
story/sessions/              short dated notes from orchestrator sessions
skills/, references/         craft reference material (read-only for the team)
```

Read order for a fresh session: this file → the decision ADRs under
`story/bible/decisions/` → `story/bible/plot.md` (beat statuses show where the
story is). Each advocate also reads its own notes directory at session start
and, for a concern advocate, its named concern file.

## Decision records and process rationale

Writing decisions are recorded one per immutable ADR file under
`story/bible/decisions/` (template and ID rules in that directory's
README.md). Process and tooling decisions are not kept there: their logic
lives in the file they govern. Per-agent notes under `story/agent-notes/` are
non-binding memory, and workflow manager reports under `story/manager/` are
observations — neither is canon or an ADR. The current process embodies these
choices:

- **Whole workflow:** the director is the arbiter for chapter-level disputes,
  issuing binding steers/rulings that are logged as ADRs; chapters get at
  most two revision rounds; advisory-taste collisions are judged case by case
  by the director; only the author can overrule canon, structure, concern
  rules, or a logged ruling. (Earlier setup decisions D1–D11 were folded into
  this file, the role instructions, the agent definitions, and AGENTS.md;
  those IDs are retired.)
- **Bible and continuity:** the director drafts the bible from `pitch.md`
  with author sign-off before any chapter is drafted; the author declares
  concern files (the director may draft wording if asked), and bible sign-off
  covers them. Each approved chapter gets a `summary.md`, writers consult
  earlier chapters through one-question orchestrator sessions, and all session
  state persists in files so sessions stay small.
- **Isolated review advocates:** prose review is split among conformance
  (blocking-only hard style rules and banned clichés), craft (advisory-only
  line quality and cliché watch), and voice (narrator continuity against
  approved chapters). The summary advocate validates out-of-chapter requests
  against source texts before any approver or writer sees them, and later
  reviews each chapter summary and applied canon changes for fidelity, key
  omissions, and economy. Setting, character, plot, and one concern advocate
  per active concern complete the review team. Advocates work in isolation and
  never see each other's reviews or notes; every review includes an
  opportunities section separate from objections.
- **Character advocates vs. concern advocates:** character files carry
  evolving state (knowledge timeline, dilemmas, relationships) and interact
  with summaries and impossible-knowledge checks. A concern is standing
  criteria, not a stateful entity: rules with IDs, author-set severity
  (`BLOCKING` or `ADVISORY`), and for blocking rules an operational criterion
  and examples. Severity is the author's decision; whether the text meets a
  stated criterion remains a fact question settled by re-reading and, if
  needed, the director or summary advocate — not by authority. Concern
  advocates return findings only and never propose canon changes.
- **Advocate duties:** "advocate" names a positive duty to the domain, so
  reviews surface opportunities as well as objections. Advisories are
  lenses, not requirements; the writer records `incorporated` / `declined` /
  `deferred` with a one-line reason so choices are visible and advisory value
  is measurable. Genuine conflicts between advisories go to the director via
  the advisory-collision path.
- **Private notes:** each advocate (and the workflow manager) has a small
  persistent notes directory under `story/agent-notes/<agent-slug>/` for
  rationale, examples, history, and interpretations. Notes keep the
  writer-facing concern files concise. Notes are private to their owner and
  the author, non-binding, never override canon/concern rules/ADRs, never
  enter another advocate's brief, and the writer does not read them. The
  workflow manager may read notes across advocates for trend analysis but
  never leaks one advocate's private reasoning into another advocate's brief
  or report.
- **Workflow manager:** an observer, not a second orchestrator. The
  orchestrator runs the workflow; the workflow manager reads the persisted
  record (concern files, ADRs, chapter review logs, session notes,
  plot/summaries, prior reports) and writes a report at the end of every
  orchestrator session. It tracks concern health and advisory uptake,
  contested calls and priority drift, overlap/duplication, budget/steer
  pressure, and makes tuning recommendations only.
- **Author collaboration:** all roles except the pipeline-only writer and the
  pipeline orchestrator are selectable as `all`-mode sessions, and paired
  pipeline/interactive definitions share one role-instructions file.
  `writer-pipeline` is a subagent with no spawning; `writer-interactive` is a
  primary session that may consult read-only interactive advocates (soft caps,
  because the author is present). `workflow-manager-interactive` may spawn
  bounded one-question consultations for record explanations (interactive
  roles excluding orchestrator, writer, and itself; never pipeline; soft caps;
  no recursion) and never issues rulings. Authority settles choices; the text
  settles facts, with the summary advocate as arbiter of last resort on
  readings, and author overrules are logged with the objection noted. Author
  edits are reviewed through normal change control rather than treated as
  immutable. Nothing becomes canon without an approval ADR; the pitch is
  frozen once the author declares it final.

## Phase 1 — Bible development (once)

Runs only while the `story/bible/` files are stubs and no approval is logged.
The author may also use **director-interactive** in a dedicated session (e.g.
to develop the pitch) — whatever the setting, nothing becomes canon except
through the approval flow below.

1. Orchestrator spawns **director-pipeline** with the single task: *develop the
   bible from `story/pitch.md`*.
2. Director drafts `setting.md`, `plot.md`, `style.md`, and one character file
   per key character, filling the stub templates. It does not touch
   `pitch.md`. Concern files under `story/bible/concerns/` are declared by the
   author (see `story/bible/concerns/README.md`); the director may draft
   wording if the author asks, but the author owns each concern, its severity,
   and its priority.
3. Orchestrator presents the bible (including any concern files) to the
   **author** for review. The author edits or directs edits; nothing is canon
   yet.
4. On author sign-off, the orchestrator writes an approval ADR under
   `story/bible/decisions/` (type `canon-change`, authority `author`). The
   sign-off covers the concern files present at approval.
5. **Session close.** The orchestrator writes any hand-off note under
   `story/sessions/`, then spawns **workflow-manager-pipeline** for a
   non-chapter session report at `story/manager/session-log-<timestamp>.md`.

**Gate: no chapter is drafted until the bible is author-approved.**

## Phase 2 — Chapter pipeline (per chapter N)

0. **Pre-flight (orchestrator).** Confirm the beat assignment for chapter N in
   `plot.md`; note which major characters appear (this decides which character
   advocates run); determine the **active concerns** for chapter N — files
   with status `active` whose scope is `standing` or matches this chapter/arc.
   Note if the count exceeds the documented guidance (standing-concern count,
   scoped-active per chapter, total advocate load) and mention it in the
   review log; those limits are strong advisories, not enforced. Read the debt
   list carried over from chapter N−1.
1. **Draft.** Spawn **writer-pipeline**: "Draft chapter N" + beats + active
   concern slugs + debt items. The writer reads the active concern files and
   writes `story/chapters/chNN/chapter.md`; it returns a
   `## Proposed canon changes` section. It does not edit the bible.
2. **Cross-chapter requests (if any).** Follow the protocol below.
3. **Review.** Spawn in parallel, each with the draft alone, in review mode:
   **advocate-setting-pipeline**, one **advocate-character-pipeline** per
   appearing major character, **advocate-plot-pipeline**, the prose
   specialists **advocate-conformance-pipeline**, **advocate-craft-pipeline**,
   and **advocate-voice-pipeline**, plus one **advocate-concern-pipeline** per
   active concern (brief names the concern slug). Each returns one consolidated
   review produced in isolation, with blocking objections, advisories, and an
   opportunities section separate from objections.
4. **Revision round 1.** Spawn **writer-pipeline** with all reviews: blocking
   issues must be fixed; advisories are the writer's call. Group blockers and
   advisories by advocate. The writer returns an `## Advisory responses`
   section: each advisory marked `incorporated` / `declined` / `deferred` with
   a one-line reason, and flags any genuine conflict between advisories so the
   orchestrator routes it to the director through the advisory-collision path.
5. **Verify.** Spawn each advocate with only its own blocking list, in verify
   mode (concern advocates join the closed-list verify pass for their blocking
   items). Advocates report fixed/not-fixed only; anything new goes to the
   debt list.
6. **Director steer (only if blocking issues remain).** Spawn
   **director-pipeline** with the unresolved objections. It issues one
   binding steer per issue: `UPHOLD ADVOCATE`, `UPHOLD WRITER`, or
   `RESCOPE: <concrete fix>`. A steer may not contradict canon, a logged
   ruling, or change an author-set concern rule/severity/priority — those come
   back `ESCALATE`.
7. **Revision round 2 (only if steers ordered fixes).** Writer applies steers.
   The writer also returns an `## Advisory responses` section for any advisory
   carried into this round.
8. **Final verify.** Advocates re-check the steered items only.
9. **Adjudication (only if blocking issues still remain).** Director rules per
   issue: accept the draft as-is, or specify the exact fix. A ruling that
   would contradict canon or a logged ruling is escalated to the author.
10. **Approval (orchestrator).** Validate every canon-change proposal — from
    the writer's `## Proposed canon changes` and advocates' `## New canon
    proposed` (concern advocates do not propose canon changes) — with
    **advocate-summary-pipeline** against the approved draft. Run one session
    per request (proposals targeting the same file may be batched). Only
    `GENUINE` requests go to the approver per *Change control* (character
    advocate, setting advocate, director, or author). Apply approved changes
    (small diffs directly; larger ones via a one-question **writer-pipeline**
    session) and write the approval ADR under `story/bible/decisions/`.
    Update the beat row's status in `plot.md` and the thread ledger. Spawn
    **writer-pipeline** one-shot to write `summary.md` per its template.
11. **Summary review.** Spawn **advocate-summary-pipeline** with the approved
    chapter, its summary, and applied canon changes. Blocking objections
    (misrepresentation, key omission, canon mismatch, or bloat) go to a
    one-question **writer-pipeline** session to fix, then one re-verify pass.
    Still unresolved → **director-pipeline** steer. Advisory notes are logged
    in the chapter's approval ADR and do not delay hand-off.
12. **Hand-off and session close.** Write/update
    `story/chapters/chNN/review-log.md` (see template in
    `story/chapters/README.md`): active concerns and why; blocking items and
    outcomes; each advisory's disposition and the writer's reason; contested
    calls with concerns involved, outcome, and resolution basis (writer choice,
    author priority, director ruling); verify result and debt carried. Append a
    dated note to `story/sessions/` (one short paragraph: chapter approved,
    rulings made, debt carried). Then spawn **workflow-manager-pipeline** for
    the session report at
    `story/manager/chapter<NN>-log-<timestamp>.md` (e.g.
    `chapter03-log-20261223T153000.md`). The manager reads the record and
    writes its report; it issues no rulings and does not delay hand-off. End
    the session; the next chapter starts fresh.

## Objection rules (all advocates)

- **Isolation.** Advocates never see each other's work, reviews, or notes. A
  review brief contains only that advocate's own material — for chapter
  advocates, the draft, the mode, and the brief's parametrisation (character
  name or concern slug); for the summary advocate, the request plus the texts
  it cites, or (for a summary review) the approved chapter, its summary, and
  the chapter's canon changes. A consultation brief contains only the
  question — and, on a re-consult, the author's evidence. Reviews are first
  combined when the orchestrator assembles the writer's revision brief —
  never before. Per-agent notes never enter another advocate's brief.
- One consolidated review per draft — not a stream of findings.
- Every objection **cites** the exact canon entry, style rule, concern rule ID,
  or passage it concerns, and is **labelled**:
  - `BLOCKING` — violates a setting fact, character canon, plot assignment, a
    hard rule in `style.md`, or a rule marked `BLOCKING` in an active concern
    file (the passage fails the rule's stated operational criterion). Whether
    the text meets a stated criterion is a fact question settled by re-reading
    and, if needed, the director or summary advocate — not by authority.
  - `ADVISORY` — craft, taste, or a rule marked `ADVISORY` in a concern file.
    Advisories never trigger a revision round; only the writer (their
    discretion) or the director (by elevation ruling) act on them.
- **Opportunities.** Every review includes an opportunities section separate
  from objections, surfacing places where the draft already serves the domain
  or could serve it more naturally. Opportunities are non-binding, never
  trigger a revision round, and for conformance are never style violations.
- **Concern advocates return findings only.** They do not propose canon
  changes. If their notes suggest a concern rule/severity/scope change, they
  recommend it to the author through change control.
- **No re-litigation.** Read the decision ADRs under `story/bible/decisions/`
  first; never re-raise a ruled issue (a genuinely new fact goes to the
  director, not back into review).
- **Verify mode is a closed list.** Advocates re-check only the objections
  they are handed. New observations go to a `## New findings (debt list)`
  section, which the orchestrator carries forward — it never reopens the
  draft.
- **Advisory collisions** (two advocates, opposite taste calls, including
  genuine conflicts between concern advisories or between a concern and
  style/voice) are not argued out. The writer flags genuine conflicts and the
  orchestrator routes them to the director. The director judges each case
  individually: let both stand (writer's choice) or elevate one to blocking
  with a logged ruling. If taste rulings cluster, the director should propose
  a `style.md` or concern-file amendment instead (an author-owned change). If a
  priority is meant to dominate contested calls, it belongs written down in
  the concern file or a logged ruling so it is reviewable and reversible; the
  workflow manager tracks contested-call outcomes and surfaces priority drift.

## Cross-chapter negotiation

For any request touching an *approved* chapter M (or its files):

1. The requester (writer or advocate) returns one **fully-specified request**:
   target chapter, exact change wanted, why, affected files, proposed
   replacement text.
2. Orchestrator spawns **advocate-summary-pipeline** with the request and
   every text it cites — one session per request. `GENUINE` → proceed.
   `MISREPRESENTED` → the request goes back to the requester once for repair
   and re-validation; a second failure drops it, logged, and the requester
   may take the issue to the director.
3. Orchestrator spawns a **writer-pipeline** session on chapter M with that
   single question.
4. That session answers once: `ACCEPT` (with the exact edit it would make),
   `DECLINE` (citing its chapter's canon), or `COUNTERPROPOSAL`.
5. `ACCEPT` → the edit applies only after the affected domain's advocate passes
   it (a mini-review of just that change; budget: one verify pass).
6. `DECLINE` but the requester still wants it → **director ruling**, one per
   dispute, logged.
7. A ruling that would materially change an approved chapter's events,
   contradict canon, or override a logged ruling → **author escalation**.

Budget: one request + one answer per issue. A second ask requires new
information and the director's OK.

## Change control

No request is ruled on until the **summary advocate** has validated it against
the source texts: approvers decide *whether* a genuine change is desirable —
never *what the text says*.

| Change | Approver |
|---|---|
| Entry in a character file (new dilemma, trait, relationship, knowledge) | That character's advocate; director if it touches plot or other characters; author if it contradicts existing canon |
| New character file (a named character introduced) | Setting advocate (world fit) + director; promotion to *major* (gets a standing character advocate) is an author call |
| Setting fact or world rule | Setting advocate; major rules → author |
| Beat map, threads, or chapter assignments | Director; structural changes (premise, themes, ending) → author |
| Concern file (new, modified, or retired; rule severity, priority, scope) | Author |
| `style.md` hard rules or banned list | Author |
| Substantive change to an approved chapter | Author |
| `story/bible/decisions/` | Create new ADR files only; never edit or remove existing ADR files. Corrections and supersessions are new ADRs citing the old ID. |

The **orchestrator applies** approved edits (or delegates one-question writer
sessions for large ones) and records every approval as a new ADR file.
Writers and advocates never write to the bible. Only the workflow manager
writes reports under `story/manager/`; each agent writes only its own
directory under `story/agent-notes/`. Per-agent notes and manager reports are
never canon and need no approval ADR.

## Escalation to the author

Escalate (orchestrator pauses and asks the author) when:

- a ruling would contradict canon, a logged ruling, or a previous author
  ruling;
- a ruling would change or contradict an author-set concern rule, severity, or
  priority;
- a change is structural: premise, themes, ending, major world rule, `style.md`
  hard rules, or concern-file policy (standing/scoped limits, cap policy);
- a substantive change to an approved chapter is on the table;
- a character is promoted to major (gets a standing character advocate); or
- the director says `ESCALATE`, or budgets are exhausted with blocking issues
  unresolved.

Author rulings are final on choices — but the text settles facts; see
*Author collaboration sessions* below. Log rulings as type `escalation`,
authority `author`.

## Author collaboration sessions

The author may work with roles directly in new sessions using the `/chat-…`
commands: **director-interactive**, **writer-interactive**,
**workflow-manager-interactive** (`/chat-manager`), or an interactive advocate
(including `/chat-advocate` for a concern advocate, which expects a concern
slug + question, and character advocates by character name). `/swarm` selects
**orchestrator-pipeline**. Commands switch the agent in the current session, so
start with `/new` to keep a separate conversation. The pipeline is not running
then, but the constitution still is:

- The role converses freely — not one-question-bound — and records still get
  made: canon changes are logged, and author-directed edits to approved
  chapters are logged with their ripple effects noted.
- **writer-interactive consults the team mid-conversation**: one-question
  advocate sessions (including concern advocates) to test ideas or check facts
  before treating them as settled. An author's "LGTM" does not silence an
  advocate's objection — the writer runs the idea past the relevant advocate
  and reports the answer verbatim, objections included.
- **workflow-manager-interactive** explains patterns in the record and may
  spawn bounded one-question consultations with other interactive roles
  (excluding orchestrator, writer, and itself; never pipeline agents; no
  recursion). It issues no rulings; its consultations explain patterns.
- **Authority settles choices; the text settles facts.** An author ruling is
  final on what the story should be. A dispute about what the text *says* is
  never settled by authority: the disputed finding is re-read against the
  files, the advocate concedes if the passages support the author, and a
  reading dispute that survives a re-read goes to the summary advocate as
  arbiter of what the text establishes.
- An author overrule against a stated objection is logged *with the
  objection noted* — later agents should see that the ruling was informed,
  not blind.
- **Decision ADR files are immutable.** No agent may edit, delete, reorder,
  or renumber an existing ADR file. Create a correction or superseding ruling
  as a new ADR file that cites the old ID. If an agent accidentally changes an
  existing ADR, it must tell the author exactly what changed and restore the
  original file.
- **Report edits to existing material.** When changing a pre-existing story
  file, the agent reports the path, the substantive before/after, and that
  authorship may be unknown. Do not silently overwrite or remove existing
  prose; ask if intent is unclear.
- **Name every file change.** Any agent that writes files reports a concise
  `## Files changed` list: path, what was added/changed, and whether it
  altered pre-existing content. For edits to existing content, include a
  short before/after; if the author may have touched it, say that explicitly.
  For `story/bible/decisions/`, state the new ADR ID and confirm earlier ADR
  files were preserved. Per-agent notes and manager reports count as file
  changes only when written; they are not canon.
- **Hard budgets guard sessions where no human is watching.** In the author's
  own sessions the author is the loop-breaker: consultation caps are soft
  (one consult, plus one evidence re-consult), and writer-interactive can
  spawn only read-only, one-question interactive advocates; workflow-manager-
  interactive consultations have the same soft caps. In the pipeline, budgets
  stay mechanical and subagents spawn nothing.
- **The author may edit files directly — they always can.** Author edits may
  be revised through the normal approval process; agents must report changes
  to pre-existing material and never erase or rewrite existing decision ADR
  files.
- Every role has pipeline and interactive definitions that point agents to
  one shared role-instructions file. Pipeline roles are restricted to their
  bounded subagent tasks; interactive roles support direct author sessions.
  The shared role file is the source of truth for role expertise, so paired
  definitions cannot drift in their core remit.

## Budgets (enforced by the orchestrator, not by goodwill)

- **2 revision rounds** per chapter. Round 2 only with a director steer first.
- **1 director steer/ruling** per dispute; **1 cross-chapter ask** per issue.
- **1 genuineness validation** per out-of-chapter request, plus one
  repair-and-revalidate; a second misrepresentation drops the request
  (logged).
- **1 summary revision round** per chapter (then a director steer).
- **Per-concern-advocate advisory cap:** at most 3 `ADVISORY` findings per
  review, including opportunities, unless the concern file sets a different
  `Advisory cap`. A cap, not a target; the role enforces it and the
  orchestrator notes excess.
- **Standing-concern count, scoped-active per chapter, and total advocate
  load** are strong advisories in `docs/working-with-advocates.md`, not
  enforced numbers (start with 1–3 standing concerns; keep scoped concerns
  few). The workflow manager treats these as open tuning questions and reports
  whether a cap seems useful in practice. Cap-related policy choices escalate
  to the author.
- **Workflow manager sessions are bounded and read-only** except for their
  own report (`story/manager/**`) and notes
  (`story/agent-notes/workflow-manager/**`): one report per orchestrator
  session, no draft review, no steers or rulings, no spawning in pipeline
  mode. Revision-round budgets are unchanged.
- **New objections only in review passes** (step 3). Verify passes are
  closed-list.
- Budgets exhausted with blocking issues outstanding → author escalation. The
  orchestrator must not spawn further story sessions for that chapter until
  the author rules.

## Workflow manager trigger and reports

- At the end of **every orchestrator session** (after hand-off or approval),
  the pipeline orchestrator spawns **workflow-manager-pipeline**. The manager
  reads concern files, ADRs, chapter review logs, session notes,
  plot/summaries as needed, prior manager reports, and — for trend analysis
  only — advocate notes. It writes its own report under `story/manager/`.
- Naming: chapter sessions use `chapter<NN>-log-<timestamp>.md` (e.g.
  `chapter03-log-20261223T153000.md`); non-chapter sessions use
  `session-log-<timestamp>.md`. Reports are not canon or ADRs, never block
  hand-off, and never enter an advocate's brief.
- The manager reports concern health and advisory uptake, contested-call
  outcomes and priority drift, overlap/duplication, budget/steer pressure and
  load against the documented advisory limits, an explicit tuning assessment,
  and recommendations only (keep, tighten examples, narrow scope, merge,
  demote/retire, or raise a policy question for the author). It never leaks
  one advocate's private reasoning into another advocate's brief or report.
- In author sessions, use `/chat-manager` for workflow-manager-interactive;
  the interactive orchestrator may also spawn it at session end for a
  `session-log-<timestamp>.md` report.

## Quick start for a fresh session

1. Select **orchestrator-pipeline** or run `/swarm`. Read this file, then the
   decision ADRs under `story/bible/decisions/`, then `plot.md`.
2. Bible unapproved stubs → run Phase 1. Bible approved → run Phase 2 for the
   next unapproved chapter.
3. Keep the session to one chapter or one dispute; write state to files, leave
   a session note and review log, end by spawning the workflow manager.
4. Spawn pipeline subagents by ID with a one-question brief. Templates:
   - Draft: "Draft chapter 3. Beats: <rows from plot.md>. Active concerns:
     <slugs>. Debt items: <list>. Style: story/bible/style.md. Concern files:
     story/bible/concerns/<slug>.md."
   - Review: "Review mode, chapter 3, draft at story/chapters/ch03/chapter.md."
     (character advocate adds: "Character: <name>."; concern advocate adds:
     "Concern: <slug>.")
   - Revision: "Revise chapter 3. Blockers: <list>. Advisories grouped by
     advocate: <list>. Return an ## Advisory responses section."
   - Verify: "Verify mode, chapter 3. Your blocking objections: S1, S3. Draft
     at …"
   - Steer: "Steer on chapter 3 blocking issues: <list with citations>."
   - Ruling: "Rule on this dispute: <one fully-specified dispute>."
   - Summary: "Write summary.md for chapter 3 per story/chapters/README.md;
     the approved chapter is at …"
   - Summary review: "Review chapter 3's record: chapter at …, summary at …,
     approved canon changes: <list with ADR IDs>."
   - Validate: "Validate this request against its sources. Request: <paste>.
     Texts: <paths to the draft and/or target chapters>."
   - Workflow manager (end of every orchestrator session): "Report on this
     session. Session type: chapter 3 | non-chapter. Write
     story/manager/chapter03-log-<timestamp>.md (or
     story/manager/session-log-<timestamp>.md)."
