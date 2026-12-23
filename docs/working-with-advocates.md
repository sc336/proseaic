# Working with advocates

This guide is for authors — no technical background needed. It explains what
the team's **advocates** do, how to declare a **concern** you care about, how
to choose severity and priority, what the writer's advisory responses mean,
and how to read the **workflow manager's** reports so you can tune the system.

## What advocates are

The team has built-in advocates for setting, characters, plot,
style-conformance, line craft, voice, and summaries. You can also declare
**concerns** — standing criteria such as tone, symbolism for a class, product
placement, legal requirements, or a rubric — and each active concern gets its
own **concern advocate** (one generic role, parametrised by the concern file).

An advocate's job is to *advocate* for its domain, so a review does two things:

- **Objects** when something is wrong, with a label:
  - `BLOCKING` — a violation of canon or of a rule you marked blocking.
  - `ADVISORY` — a suggestion, craft note, or taste call. Advisories never
    trigger a revision round; the writer decides whether to act on them.
- **Surfaces opportunities** in a separate section — places where the draft
  already does well or could naturally do better. Opportunities are
  non-binding and never trigger a revision round.

Every finding cites its source (a setting ID, style rule, concern rule ID, or
character/plot entry) and quotes the passage. Advocates work in isolation and
never see each other's reviews or notes.

## How to write a concern

A concern lives in its own file at `story/bible/concerns/<slug>.md` (start from
the template in `story/bible/concerns/README.md`). Keep it **short and
operational**:

1. **Purpose** — one or two sentences on what you care about and why, for this
   story.
2. **Scope** — `standing` (every chapter) or scoped to named chapters/arcs
   (e.g. `chapters 3, 5-7` or `arc: Act II`). Scope it where the concern
   actually matters; do not leave everything standing by default.
3. **Rules with IDs** (`R1`, `R2`, ...), each with:
   - **Severity** — `BLOCKING` or `ADVISORY` (your decision; see below).
   - **Operational criterion** — for blocking rules, a concrete test the
     writer can apply: what must be present, absent, or within bounds. "Feels
     off" is not a criterion.
   - **Positive and negative examples** — one short illustration of each.
     Examples show the writer what satisfies the rule without turning the
     chapter into a checklist.
4. **Out of scope** — what this concern does *not* care about. This prevents
   overlap with built-in advocates and other concerns.
5. **Evidence requirement** — findings cite the rule ID and quote the passage.
6. **Optional priority / balancing note** — how this concern wins or yields in
   conflicts with others.
7. **Status** — `active` or `retired`. Retired concerns stay on file for
   history but are not run.

You own the concern files, just like `style.md`: you create, modify, retire,
and set severity and priority. Agents can suggest wording (the director may
draft it if you ask), but they never edit a concern file.

A blocking rule is only blocking when the passage fails the stated criterion.
Whether the text meets a criterion is a **fact question**, settled by re-reading
the passage and, if needed, the director or summary advocate — not by anyone's
authority. If two people disagree about what the text says, the text wins.

### Choosing severity

Severity is **your call**, per rule. As advice:

- **`BLOCKING`** fits hard requirements: a class rubric or required beat, a
  contract or sponsorship obligation (for example a product-placement
  deliverable), a legal or compliance requirement, or a harm you will not
  publish. Blocking rules must have a clear operational criterion and
  examples — if you cannot state what satisfies it, it is probably advisory.
- **`ADVISORY`** fits enrichment: tone texture, a symbolism motif you would
  love to see, a product mention that adds authenticity but is not required.
  Advisories are lenses and opportunities; the writer may decline them with a
  reason if they require signalling or hurt the prose.

A concern can mix both: `R1` blocking (e.g. the required class rubric topic is
absent) and `R2` advisory (a motif that would enrich a scene). Keep blocking
rules few and precise.

The author guide is also linked from the concern and notes templates
(`story/bible/concerns/README.md`, `story/agent-notes/README.md`).

## How many concerns? Limits to keep in mind

Too many concerns create checklist prose, repetitive advisories, and
collisions. Use this guidance:

- **Start with 1–3 standing concerns.** Fewer, sharper concerns work better.
- **Keep scoped-active concerns per chapter small** — a couple of lenses
  active in one chapter is plenty. Prefer narrow scope over standing.
- **Watch total advocate load.** Every chapter already runs setting,
  character, plot, conformance, craft, and voice advocates; each concern adds
  another review and more advisories for the writer to weigh.
- **One cap is enforced:** each concern advocate returns at most **3**
  `ADVISORY` findings per review (including opportunities) by default. It is a
  **cap, not a target**; the concern file may set a different `Advisory cap`.
- **Avoid over-lap and checklist prose.** Write few operational rules with
  examples and an explicit *Out of scope*; split a concern before letting it
  grow into a wish list.

The standing-concern count, scoped-active count, and total load are **strong
advice, not enforced rules** while you are tuning the system. The workflow
manager reports on them and treats them as open questions (for example,
whether a standing-concern cap would help and what number). Any policy change
about caps goes to you as the author.

## Priority and conflicts

When advisories disagree, or a concern seems to fight the beat, canon, or
voice:

- **Author-set priority breaks ties.** Put it in the concern file as a plain
  note, for example "higher priority than `tone`" or "beat and voice always
  win over this concern." A rule/priority written down is reviewable and
  reversible.
- **Without priority, the default order is: beats and voice first, then the
  concern.** Protect the story's beats, canon, and voice; integrate concerns
  naturally where they fit; decline an advisory if satisfying it would require
  signalling it or would degrade the prose.
- **The writer records every advisory choice** in an `## Advisory responses`
  section: `incorporated`, `declined`, or `deferred`, with a one-line reason.
  - `incorporated` — the writer made the change.
  - `declined` — the writer chose not to, with a reason (e.g. it would require
    signalling or hurt the prose).
  - `deferred` — noted for a later chapter or the debt list.
- **Genuine conflicts go to the director.** If two advisories conflict (or a
  concern conflicts with style/voice), the writer flags it and the orchestrator
  routes it to the director through the advisory-collision path. The director
  either lets both stand (writer's choice) or elevates one to blocking with a
  logged ruling. Repeated taste rulings may mean the rule belongs in
  `style.md` or a concern file — both author-owned.

Why record choices? Without the record, declined advisories get re-proposed
every chapter and you cannot see whether a concern is useful. With it, the
workflow manager can measure advisory uptake and flag always-declined or
zero-yield concerns.

**Priority drift:** if one concern wins contested calls over and over without
you ever writing a priority rule, that is a de facto hierarchy. The workflow
manager tracks contested-call outcomes and surfaces drift; if you want that
concern to dominate, write the priority in its file so it is explicit.

## Private agent notes

Each advocate keeps a small persistent notes directory under
`story/agent-notes/<agent-slug>/` (for example
`story/agent-notes/advocate-concern-tone/`). Notes hold long-term detail:
rationale, fuller examples, history, interpretations of settled calls, and
ideas for you. They keep the concern files concise and readable for the
writer.

- Notes are **private to their owner and you** (the workflow manager may read
  across them for trend analysis only).
- Notes are **non-binding memory**: they never override canon, concern rules,
  or decision ADRs, and never enter another advocate's brief.
- The **writer does not read notes** — only the concise concern file. If a rule
  must be followed, put it in the concern file (or `style.md`), not in notes.
- You can read notes to see an advocate's reasoning or ideas for changing a
  concern; changes still go through you, not the notes.

## Reading workflow manager reports

At the end of every orchestrator session the **workflow manager** — an
observer, not a second orchestrator — writes a report under
`story/manager/`:

- chapter sessions: `chapter<NN>-log-<timestamp>.md`
  (e.g. `chapter03-log-20261223T153000.md`);
- other sessions: `session-log-<timestamp>.md`.

Reports are not canon or ADRs and never block hand-off. They read the
chapter's `review-log.md`, concern files, ADRs, session notes, and prior
reports, and cover:

- **Concern health:** findings per concern (blocking vs advisory), advisory
  uptake and decline reasons, zero-yield or always-declined concerns, recurring
  declined advisories.
- **Contested calls and priority drift:** who was involved, what won, and
  whether the basis was writer choice, author priority, or a director ruling;
  presentation-style bias (e.g. sharper wording winning).
- **Overlap and duplication:** concerns overlapping each other, built-in
  advocates, or `style.md`.
- **Load and budget pressure:** active concerns/advocates per chapter against
  the guidance, advisory volume, and revision/steer pressure.
- **Tuning assessment:** whether the proposed limits (standing-concern count,
  scoped-active per chapter, advisory volume) seem useful in practice.
- **Recommendations only:** keep, tighten examples, narrow scope, merge,
  demote/retire a concern, or ask you a policy question.

Use reports to tune: retire a zero-yield concern, merge overlapping concerns,
tighten a blocking criterion with better examples, narrow scope, or write down
a priority that practice has already revealed. If you disagree with a
recommendation, you decide — the workflow manager never rules. You can also
talk to it directly with `/chat-manager`.

## Worked examples

### 1. Tone (advisory, standing)

```markdown
# Concern: Wry warmth

- **Slug:** tone
- **Status:** active
- **Scope:** standing
- **Priority / balancing note:** beat and voice always win over this concern.
- **Advisory cap:** 3

## Purpose
The story should feel wry and warm, not grim or sarcastic; humour comes from
characters, not narration showing off.

## Rules

### R1 — Dry humour stays character-led
- **Severity:** ADVISORY
- **Criterion:** Comic beats come from a character's observation or action;
  narration does not wink at the reader.
- **Positive example:** A character mutters a practical complaint in a tense
  moment, undercutting it without stopping the scene.
- **Negative example:** The narrator adds a wisecrack that the characters
  never acknowledge.

### R2 — Warmth under pressure
- **Severity:** ADVISORY
- **Criterion:** Even bleak scenes include at least one small gesture of care
  or solidarity between characters where the beat allows.
- **Positive example:** A character shares a coat without comment.
- **Negative example:** Everyone is cruel or indifferent for a whole scene
  with no counterweight.

## Out of scope
Dialogue punctuation, pacing, and voice-continuity (handled by built-in
advocates).

## Evidence requirement
Cite the rule ID and quote the passage; identify whether the tone is
character-led.
```

Here both rules are advisory enrichment; the concern advocate offers at most
three suggestions/opportunities, and the writer can decline with a reason
without triggering a revision round.

### 2. Symbolism for a class (blocking rubric + advisory motif)

```markdown
# Concern: Grade 10 literature rubric — recurring light/dark motif

- **Slug:** class-light-motif
- **Status:** active
- **Scope:** chapters 2-12
- **Priority / balancing note:** rubric items are blocking; the optional motif
  is advisory.
- **Advisory cap:** 3

## Purpose
The class unit requires at least two explicit motif moments per assigned
chapter and one reflective discussion of what the motif means.

## Rules

### R1 — Two motif moments per assigned chapter
- **Severity:** BLOCKING
- **Criterion:** At least two passages in the chapter use the light/dark
  motif in a way a student could quote and analyse (not merely "the sun was
  bright" as weather).
- **Positive example:** A character chooses to read by a small lamp rather
  than the bright window because the bright light exposes them.
- **Negative example:** One passing mention of "a dark room" and no second,
  analysable use.

### R2 — One reflective discussion
- **Severity:** BLOCKING
- **Criterion:** A character or narration explicitly reflects on what the
  motif suggests about the chapter's theme.
- **Positive example:** A character notices they are keeping themselves in
  shadow and says why.
- **Negative example:** The motif appears twice but no one reflects on it.

### R3 — Broaden the motif beyond weather
- **Severity:** ADVISORY
- **Criterion:** Consider light/dark as knowledge, secrecy, or visibility, not
  only as weather or time of day.
- **Positive example:** A secret literally comes to light through a choice.
- **Negative example:** Every use is "night fell" or "dawn broke".

## Out of scope
Historical accuracy and setting facts (handled by the setting advocate).

## Evidence requirement
Cite the rule ID (`R1`, `R2`, `R3`) and quote each passage; for blocking
findings state how the passage meets or fails its criterion.
```

Because `R1` and `R2` are blocking, the writer must satisfy them. `R3` is a
lens, not a requirement. If the class rubric changes, you edit this file — no
agent edits it for you.

### 3. Product placement (contract blocking + advisory integration)

```markdown
# Concern: Sponsor product placement — TrailGear canteen

- **Slug:** product-trailgear
- **Status:** active
- **Scope:** chapters 4, 8, 12
- **Priority / balancing note:** contract deliverables are blocking; natural
  integration is advisory and should never be signposted.
- **Advisory cap:** 2

## Purpose
The sponsorship agreement requires a visible, accurate TrailGear canteen in
three named chapters; it must feel like normal use, not an advertisement.

## Rules

### R1 — Required appearance in named chapters
- **Severity:** BLOCKING
- **Criterion:** The chapter shows a TrailGear canteen in use or clearly
  visible, with the brand name spelled correctly, in at least one scene.
- **Positive example:** A hiker refills a dented TrailGear canteen at the tap
  and complains about the dent.
- **Negative example:** The brand is never named, or a competitor's canteen is
  used instead.

### R2 — No advertised copy or slogans
- **Severity:** BLOCKING
- **Criterion:** The passage does not use marketing language or slogans
  ("rugged, reliable, built for adventure") and does not make the brand the
  subject of a paragraph of praise.
- **Positive example:** The canteen is mentioned once in an action beat.
- **Negative example:** Narration describes how the canteen "delivers
  adventure-grade durability".

### R3 — Natural integration
- **Severity:** ADVISORY
- **Criterion:** The canteen does something in the scene (thirst, weight,
  sharing water) rather than sitting in a list of possessions.
- **Positive example:** A character offers another character water from it.
- **Negative example:** The canteen is only in the author's stage direction.

## Out of scope
Other sponsors and real-world product accuracy beyond the named item.

## Evidence requirement
Cite `R1`, `R2`, or `R3` and quote the passage; for `R1` name the scene and
the exact spelling used.
```

Legal/contractual delivery is blocking; craft/authenticity is advisory. When
the writer declines `R3`, the review log records the reason, and the workflow
manager can flag recurring declines if the requirement needs tuning with you.

## Getting started in an existing story

When you update a story to a newer system version, create the new story
directories if they do not exist yet (`story/bible/concerns/`,
`story/agent-notes/`, `story/manager/`) using the READMEs in this system's
templates, and rename any `checker-*` agent model keys in your
`opencode.json` to `advocate-*` (see `docs/agent-models.md`). Existing
historical ADR text is never rewritten. To run a concern directly in a
conversation, use `/chat-advocate` with a concern slug and question; use
`/chat-manager` to talk to the workflow manager.
