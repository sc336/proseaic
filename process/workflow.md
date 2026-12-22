# Writing Team Workflow — Project Cubecrash

Operating manual for the agent team writing this novel. **Any session doing
story work reads this file first and follows it exactly.** The author is the
final authority; their rulings are logged as ADR files under
`story/bible/decisions/` and never overruled.

## Principles

1. **Files are memory.** Subagent sessions are short and disposable. Everything
   an agent needs or produces lives in this repo: a fresh session plus these
   files equals full context. Keep orchestrator sessions small too — one
   chapter (or one dispute) per session, state handed off via files.
2. **One question per consultation.** Every subagent invocation is a single
   bounded task with a single answer: draft this, review this, is this fixed,
   rule on this. Pipeline subagents never spawn subagents. Interactive writer
   and orchestrator sessions may spawn only permitted interactive checkers or
   roles, one question at a time.
3. **The pipeline orchestrator owns the pipeline loop.** It may spawn only
   `*-pipeline` agents and enforces the hard budgets. Interactive sessions
   are separate, author-present conversations with bounded checker
   consultations; they cannot spawn pipeline agents.
4. **Termination is structural.** Budgets (below) are enforced by the
   orchestrator refusing to spawn the next round. No budget, no round —
   disagreement cannot loop.
5. **Canon is controlled; the author owns the files.** Agents may change
   files under `story/bible/` only via *Change control*; the author may edit
   any file directly. Never erase an author decision. Each writing decision
   is an immutable ADR file under `story/bible/decisions/`; corrections and
   supersessions are new ADR files citing the old ID. When changing any
   pre-existing material, report exactly what changed and flag that its
   authorship may be unknown.

## The team

| Role | Shared instructions | Pipeline definition | Interactive definition |
|---|---|---|---|
| Orchestrator | `.opencode/roles/orchestrator.md` | `.opencode/agents/orchestrator-pipeline.md` | `.opencode/agents/orchestrator-interactive.md` |
| Director | `.opencode/roles/director.md` | `.opencode/agents/director-pipeline.md` | `.opencode/agents/director-interactive.md` |
| Writer | `.opencode/roles/writer.md` | `.opencode/agents/writer-pipeline.md` | `.opencode/agents/writer-interactive.md` |
| Setting checker | `.opencode/roles/checker-setting.md` | `.opencode/agents/checker-setting-pipeline.md` | `.opencode/agents/checker-setting-interactive.md` |
| Character checker | `.opencode/roles/checker-character.md` | `.opencode/agents/checker-character-pipeline.md` | `.opencode/agents/checker-character-interactive.md` |
| Plot checker | `.opencode/roles/checker-plot.md` | `.opencode/agents/checker-plot-pipeline.md` | `.opencode/agents/checker-plot-interactive.md` |
| Conformance checker | `.opencode/roles/checker-conformance.md` | `.opencode/agents/checker-conformance-pipeline.md` | `.opencode/agents/checker-conformance-interactive.md` |
| Craft checker | `.opencode/roles/checker-craft.md` | `.opencode/agents/checker-craft-pipeline.md` | `.opencode/agents/checker-craft-interactive.md` |
| Voice checker | `.opencode/roles/checker-voice.md` | `.opencode/agents/checker-voice-pipeline.md` | `.opencode/agents/checker-voice-interactive.md` |
| Summary checker | `.opencode/roles/checker-summary.md` | `.opencode/agents/checker-summary-pipeline.md` | `.opencode/agents/checker-summary-interactive.md` |

## Files

```
story/pitch.md               the author's seed brief; editable until declared final
story/bible/setting.md       world facts, each with an ID ([SET-n])
story/bible/plot.md          premise, themes, beat map, thread ledger
story/bible/style.md         hard prose rules + banned-cliché list (author-approved)
story/bible/characters/     one file per character (template in README.md)
story/bible/decisions/       one ADR file per writing decision (see README.md)
story/chapters/chNN/        chapter.md + summary.md (templates in README.md)
story/sessions/              short dated notes from orchestrator sessions
skills/, references/         craft reference material (read-only for the team)
```

Read order for a fresh session: this file → the decision ADRs under
`story/bible/decisions/` → `story/bible/plot.md` (beat statuses show where the
story is).

## Decision records and process rationale

Writing decisions are recorded one per immutable ADR file under
`story/bible/decisions/` (template and ID rules in that directory's
README.md). Process and tooling decisions are not kept there: their logic
lives in the file they govern. The current process embodies these choices:

- **Whole workflow:** the director is the arbiter for chapter-level disputes,
  issuing binding steers/rulings that are logged as ADRs; chapters get at
  most two revision rounds; advisory-taste collisions are judged case by case
  by the director; only the author can overrule canon, structure, or a logged
  ruling. (Earlier setup decisions D1–D11 were folded into this file, the
  role instructions, the agent definitions, and AGENTS.md; those IDs are
  retired.)
- **Bible and continuity:** the director drafts the bible from `pitch.md`
  with author sign-off before any chapter is drafted; each approved chapter
  gets a `summary.md`, writers consult earlier chapters through one-question
  orchestrator sessions, and all session state persists in files so sessions
  stay small.
- **Isolated review roles:** prose review is split among conformance
  (blocking-only hard style rules and banned clichés), craft (advisory-only
  line quality and cliché watch), and voice (narrator continuity against
  approved chapters). The summary checker validates out-of-chapter requests
  against source texts before any approver or writer sees them, and later
  reviews each chapter summary and applied canon changes for fidelity, key
  omissions, and economy. Checkers work in isolation and never see each
  other's reviews.
- **Author collaboration:** all roles except the pipeline-only writer and the
  pipeline orchestrator are selectable as `all`-mode sessions, and paired
  pipeline/interactive definitions share one role-instructions file.
  `writer-pipeline` is a subagent with no spawning; `writer-interactive` is a
  primary session that may consult read-only interactive checkers (soft caps,
  because the author is present). Authority settles choices; the text settles
  facts, with the summary checker as arbiter of last resort on readings, and
  author overrules are logged with the objection noted. Author edits are
  reviewed through normal change control rather than treated as immutable.
  Nothing becomes canon without an approval ADR; the pitch is frozen once the
  author declares it final.

## Phase 1 — Bible development (once)

Runs only while the `story/bible/` files are stubs and no approval is logged.
The author may also use **director-interactive** in a dedicated session (e.g.
to develop the pitch) — whatever the setting, nothing becomes canon except
through the approval flow below.

1. Orchestrator spawns **director-pipeline** with the single task: *develop the
   bible from `story/pitch.md`*.
2. Director drafts `setting.md`, `plot.md`, `style.md`, and one character file
   per key character, filling the stub templates. It does not touch `pitch.md`.
3. Orchestrator presents the bible to the **author** for review. The author
   edits or directs edits; nothing is canon yet.
4. On author sign-off, the orchestrator writes an approval ADR under
   `story/bible/decisions/` (type `canon-change`, authority `author`).

**Gate: no chapter is drafted until the bible is author-approved.**

## Phase 2 — Chapter pipeline (per chapter N)

0. **Pre-flight (orchestrator).** Confirm the beat assignment for chapter N in
   `plot.md`; note which major characters appear (this decides which character
   checkers run); read the debt list carried over from chapter N−1.
1. **Draft.** Spawn **writer-pipeline**: "Draft chapter N" + beats + debt
   items. The writer writes `story/chapters/chNN/chapter.md` and returns a
   `## Proposed canon changes` section. It does not edit the bible.
2. **Cross-chapter requests (if any).** Follow the protocol below.
3. **Review.** Spawn in parallel, each with the draft alone, in review mode:
   **checker-setting-pipeline**, one **checker-character-pipeline** per
   appearing major character, **checker-plot-pipeline**, and the prose
   specialists **checker-conformance-pipeline**,
   **checker-craft-pipeline**, and **checker-voice-pipeline**. Each returns
   one consolidated review produced in isolation.
4. **Revision round 1.** Spawn **writer-pipeline** with all reviews: blocking
   issues must be fixed; advisory issues are the writer's call.
5. **Verify.** Spawn each checker with only its own blocking list, in verify
   mode. Checkers report fixed/not-fixed only; anything new goes to the debt
   list.
6. **Director steer (only if blocking issues remain).** Spawn
   **director-pipeline** with the unresolved objections. It issues one
   binding steer per issue: `UPHOLD CHECKER`, `UPHOLD WRITER`, or
   `RESCOPE: <concrete fix>`. A steer may not contradict canon or a logged
   ruling — those come back `ESCALATE`.
7. **Revision round 2 (only if steers ordered fixes).** Writer applies steers.
8. **Final verify.** Checkers re-check the steered items only.
9. **Adjudication (only if blocking issues still remain).** Director rules per
   issue: accept the draft as-is, or specify the exact fix. A ruling that
   would contradict canon or a logged ruling is escalated to the author.
10. **Approval (orchestrator).** Validate every canon-change proposal — from
    the writer's `## Proposed canon changes` and checkers' `## New canon
    proposed` — with **checker-summary-pipeline** against the approved draft.
    Run one session per request (proposals targeting the same file may be
    batched). Only `GENUINE` requests go to the approver per *Change control*
    (character checker, setting checker, director, or author). Apply approved
    changes (small diffs directly; larger ones via a one-question
    **writer-pipeline** session) and write the approval ADR under
    `story/bible/decisions/`.
    Update the beat row's status in `plot.md` and the thread ledger. Spawn
    **writer-pipeline** one-shot to write `summary.md` per its template.
11. **Summary review.** Spawn **checker-summary-pipeline** with the approved
    chapter, its summary, and applied canon changes. Blocking objections
    (misrepresentation, key omission, canon mismatch, or bloat) go to a
    one-question **writer-pipeline** session to fix, then one re-verify pass.
    Still unresolved → **director-pipeline** steer. Advisory notes are logged
    in the chapter's approval ADR and do not delay hand-off.
12. **Hand-off.** Append a dated note to `story/sessions/` (one short
    paragraph: chapter approved, rulings made, debt carried). End the session;
    the next chapter starts fresh.

## Objection rules (all checkers)

- **Isolation.** Checkers never see each other's work. A review brief
  contains only that checker's own material — for chapter checkers, the
  draft and the mode; for the summary checker, the request plus the texts it
  cites, or (for a summary review) the approved chapter, its summary, and
  the chapter's canon changes. A consultation brief contains only the
  question — and, on a re-consult, the author's evidence. Reviews are first
  combined when the orchestrator assembles the writer's revision brief —
  never before.
- One consolidated review per draft — not a stream of findings.
- Every objection **cites** the exact canon entry, style rule, or passage it
  concerns, and is **labelled**:
  - `BLOCKING` — violates a setting fact, character canon, plot assignment, or
    a hard rule in `style.md`.
  - `ADVISORY` — craft or taste. Advisories never trigger a revision round;
    only the writer (their discretion) or the director (by elevation ruling)
    act on them.
- **No re-litigation.** Read the decision ADRs under `story/bible/decisions/`
  first; never re-raise a ruled issue (a genuinely new fact goes to the
  director, not back into review).
- **Verify mode is a closed list.** Checkers re-check only the objections they
  are handed. New observations go to a `## New findings (debt list)` section,
  which the orchestrator carries forward — it never reopens the draft.
- **Advisory collisions** (two checkers, opposite taste calls) are not argued
  out. The director judges each case individually: let both stand (writer's
  choice) or elevate one to blocking with a logged ruling. If taste rulings
  cluster, the director should propose a `style.md` amendment instead (an
  author-approved change).

## Cross-chapter negotiation

For any request touching an *approved* chapter M (or its files):

1. The requester (writer or checker) returns one **fully-specified request**:
   target chapter, exact change wanted, why, affected files, proposed
   replacement text.
2. Orchestrator spawns **checker-summary-pipeline** with the request and every
   text it cites — one session per request. `GENUINE` → proceed.
   `MISREPRESENTED` → the request goes back to the requester once for repair
   and re-validation; a second failure drops it, logged, and the requester
   may take the issue to the director.
3. Orchestrator spawns a **writer-pipeline** session on chapter M with that
   single question.
4. That session answers once: `ACCEPT` (with the exact edit it would make),
   `DECLINE` (citing its chapter's canon), or `COUNTERPROPOSAL`.
5. `ACCEPT` → the edit applies only after the affected domain's checker passes
   it (a mini-review of just that change; budget: one verify pass).
6. `DECLINE` but the requester still wants it → **director ruling**, one per
   dispute, logged.
7. A ruling that would materially change an approved chapter's events,
   contradict canon, or override a logged ruling → **author escalation**.

Budget: one request + one answer per issue. A second ask requires new
information and the director's OK.

## Change control

No request is ruled on until the **summary checker** has validated it against
the source texts: approvers decide *whether* a genuine change is desirable —
never *what the text says*.

| Change | Approver |
|---|---|
| Entry in a character file (new dilemma, trait, relationship, knowledge) | That character's checker; director if it touches plot or other characters; author if it contradicts existing canon |
| New character file (a named character introduced) | Setting checker (world fit) + director; promotion to *major* (gets a standing checker) is an author call |
| Setting fact or world rule | Setting checker; major rules → author |
| Beat map, threads, or chapter assignments | Director; structural changes (premise, themes, ending) → author |
| `style.md` hard rules or banned list | Author |
| Substantive change to an approved chapter | Author |
| `story/bible/decisions/` | Create new ADR files only; never edit or remove existing ADR files. Corrections and supersessions are new ADRs citing the old ID. |

The **orchestrator applies** approved edits (or delegates one-question writer
sessions for large ones) and records every approval as a new ADR file.
Writers and checkers never write to the bible.

## Escalation to the author

Escalate (orchestrator pauses and asks the author) when:

- a ruling would contradict canon, a logged ruling, or a previous author
  ruling;
- a change is structural: premise, themes, ending, major world rule, `style.md`
  hard rules;
- a substantive change to an approved chapter is on the table;
- a character is promoted to major; or
- the director says `ESCALATE`, or budgets are exhausted with blocking issues
  unresolved.

Author rulings are final on choices — but the text settles facts; see
*Author collaboration sessions* below. Log rulings as type `escalation`,
authority `author`.

## Author collaboration sessions

The author may work with roles directly in new sessions using the `/chat-…`
commands: **director-interactive**, **writer-interactive**, or an interactive
checker. `/swarm` selects **orchestrator-pipeline**. Commands switch the agent
in the current session, so start with `/new` to keep a separate conversation.
The pipeline is not running then, but the constitution still is:

- The role converses freely — not one-question-bound — and records still get
  made: canon changes are logged, and author-directed edits to approved
  chapters are logged with their ripple effects noted.
- **writer-interactive consults the team mid-conversation**: one-question
  checker sessions to test ideas or check facts before treating them as
  settled. An author's "LGTM" does not silence a checker's objection — the
  writer runs the idea past the relevant checker and reports the answer
  verbatim, objections included.
- **Authority settles choices; the text settles facts.** An author ruling is
  final on what the story should be. A dispute about what the text *says* is
  never settled by authority: the disputed finding is re-read against the
  files, the checker concedes if the passages support the author, and a
  reading dispute that survives a re-read goes to the summary checker as
  arbiter of what the text establishes.
- An author overrule against a stated objection is logged *with the
  objection noted* — later agents should see that the ruling was informed,
  not blind.
- **Decision ADR files are immutable.** No agent may edit, delete, reorder,
  or renumber an existing ADR file. Create a correction or superseding ruling
  as a new ADR file that cites the old ID. If an agent accidentally changes an
  existing ADR, it must tell the author exactly what changed and restore
  the original file.
- **Report edits to existing material.** When changing a pre-existing story
  file, the agent reports the path, the substantive before/after, and that
  authorship may be unknown. Do not silently overwrite or remove existing
  prose; ask if intent is unclear.
- **Name every file change.** Any agent that writes files reports a concise
  `## Files changed` list: path, what was added/changed, and whether it
  altered pre-existing content. For edits to existing content, include a
  short before/after; if the author may have touched it, say that explicitly.
  For `story/bible/decisions/`, state the new ADR ID and confirm earlier ADR
  files were preserved.
- **Hard budgets guard sessions where no human is watching.** In the author's
  own sessions the author is the loop-breaker: consultation caps are soft
  (one consult, plus one evidence re-consult), and writer-interactive can
  spawn only read-only, one-question interactive checkers. In the pipeline,
  budgets stay mechanical and subagents spawn nothing.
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
- **New objections only in review passes** (step 3). Verify passes are
  closed-list.
- Budgets exhausted with blocking issues outstanding → author escalation. The
  orchestrator must not spawn further story sessions for that chapter until
  the author rules.

## Quick start for a fresh session

1. Select **orchestrator-pipeline** or run `/swarm`. Read this file, then the
   decision ADRs under `story/bible/decisions/`, then `plot.md`.
2. Bible unapproved stubs → run Phase 1. Bible approved → run Phase 2 for the
   next unapproved chapter.
3. Keep the session to one chapter or one dispute; write state to files, leave
   a session note, end.
4. Spawn pipeline subagents by ID with a one-question brief. Templates:
   - Draft: "Draft chapter 3. Beats: <rows from plot.md>. Debt items:
     <list>. Style: story/bible/style.md."
   - Review: "Review mode, chapter 3, draft at story/chapters/ch03/chapter.md."
     (character checker adds: "Character: Mara.")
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
