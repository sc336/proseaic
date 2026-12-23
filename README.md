# Proseaic — Writing System

Proseaic is the reusable writing system for a collaborative agent-team novel
workflow. This is the **system repository**, not a story repository: it holds
the process manual, story-repo templates, craft skills, and shared reference
material. No live pitch, story bible, chapters, or writing-decision ADRs live
here. The files under `story/` are templates and stubs showing the layout a
story repository uses; they are not a drafted novel.

This repository was forked from
[rhavekost/author-toolkit](https://github.com/rhavekost/author-toolkit) and
retains its craft skills and Claude Code plugin packaging. See
[Attribution](#attribution) and [License](#license).

## What is here

- `process/workflow.md` — operating manual for the writing team: phases,
  change control, objection rules, budgets, and escalation.
- `story/` — story-repository templates: `pitch.md`, bible files (including
  author-owned concern files under `bible/concerns/`), chapter layout, summary
  and review-log templates, decision ADR template, private per-agent notes
  under `agent-notes/`, and workflow manager reports under `manager/`.
- `skills/` — craft skills for fiction, narrative nonfiction, story structure,
  prose mechanics, and AI-writing detection/rewrite.
- `references/finding-schema.json` — shared JSON schema for diagnostic
  findings emitted by skill audits.
- `docs/working-with-advocates.md` — plain-language author guide: what
  advocates are, how to declare concerns, choose severity/priority, interpret
  advisory responses and workflow manager reports, plus worked examples.
- `docs/agent-models.md` — guide for story owners on choosing which model
  each team agent runs on (per-story config, no system changes needed).
- `AGENTS.md` — instructions for agents working on the system repository.
- `.claude-plugin/` — Claude Code plugin metadata retained from the upstream
  `author-toolkit` fork.
- `ATTRIBUTION.md` — upstream and vendored-skill credits.
- `LICENSE` — MIT license with upstream credit.

The workflow also names system-owned team role and agent definitions under
`.opencode/roles/` and `.opencode/agents/`. Those definitions belong to the
system, not to any one story, and should stay story-agnostic.

## Setting up a new story repository

Each story gets its own repository. The story repository holds the story
files; this repository is attached underneath it as `system/`.

### Quick setup (script)

From a checkout of this repository, run:

```sh
./scripts/new-story.sh ~/writing/my-story "My Story"
```

The script creates a new git repository at the target path (branch `main`),
adds this repository as the `system` submodule, copies the `story/`
templates, creates the expected symlinks, writes `opencode.json`, and writes
`AGENTS.md` with the story title filled in. It refuses to touch a non-empty
directory and does not commit or push.

By default, `system/` checks out the default branch of the system repository
(this checkout's `origin`, or the URL passed with `--system-remote`). To pin
the story to a specific branch, tag, or commit available on that remote:

```sh
./scripts/new-story.sh --system-ref my-branch ~/writing/my-story "My Story"
```

The ref must exist in the remote repository; local-only commits and
uncommitted changes are not included unless you pass the local checkout path
with `--system-remote /path/to/proseaic`.

If this checkout's `origin` is not the system remote you want stories to
track, pass it explicitly:

```sh
./scripts/new-story.sh --system-remote git@github.com:sc336/proseaic.git \
  ~/writing/my-story "My Story"
```

Then review the generated files, initialize the GitHub repository if you
want one, and commit:

```sh
cd ~/writing/my-story
git add .
git commit -m "Start story repository"
git remote add origin git@github.com:YOUR-NAME/my-story.git
git push -u origin main
```

Open the story repository's top folder in OpenCode, fill in
`story/pitch.md` (or develop it with `/chat-director`), then run `/swarm`
for Phase 1. To choose which AI model each team agent runs on in this
story (by default they inherit your session's model), see
[Choosing models for the writing team](docs/agent-models.md). To declare
concerns (tone, symbolism, product placement, etc.) and understand advocate
reviews, advisory responses, and workflow manager reports, read
[Working with advocates](docs/working-with-advocates.md). To update
the story later, see
[Updating a story to a newer system version](#updating-a-story-to-a-newer-system-version).

### Manual setup

The commands below are for a terminal on your computer and do the same setup
by hand. Replace `YOUR-NAME` and `my-story` with your GitHub account and the
new story's short repository name. Run each command from the folder where you
keep your writing projects.

1. **Create an empty repository on GitHub.** Name it after the story (for
   example `my-story`) and leave "Add a README file" unchecked. Keep it private
   if the story is private.

2. **Download the empty repository and enter it.**

   ```sh
   git clone git@github.com:YOUR-NAME/my-story.git
   cd my-story
   ```

3. **Attach this writing system as a submodule.** This creates a `system/`
   folder that points at a fixed version of Proseaic; the system files are not
   copied into your story repository.

   ```sh
   git submodule add git@github.com:sc336/proseaic.git system
   git submodule update --init --recursive
   ```

4. **Copy the story templates into place.**

   ```sh
   cp -R system/story ./story
   ```

   Fill in `story/pitch.md` and the files under `story/bible/` as the workflow
   directs. The template files are starting points; they are the story's live
   memory from this point on.

5. **Make the system files visible under the names the workflow expects.**
   These commands create shortcuts (symbolic links), not copies, so the story
   always reads the system files under `system/`:

   ```sh
   ln -s system/process process
   ln -s system/skills skills
   ln -s system/references references
   ```

6. **Link OpenCode's team definitions if present.** If the system repository
   contains `.opencode/roles`, `.opencode/agents`, or `.opencode/commands`,
   link them into the story repository so OpenCode can find the team's role
   instructions, pipeline definitions, and slash commands:

   ```sh
   mkdir -p .opencode
   ln -s ../system/.opencode/roles .opencode/roles
   ln -s ../system/.opencode/agents .opencode/agents
   ln -s ../system/.opencode/commands .opencode/commands
   ```

   If a folder does not exist in `system/.opencode/`, skip its line for now.

7. **Create `opencode.json` in the story repository root** with exactly this
   content. This points OpenCode at the fiction skills and the system
   reference:

   ```jsonc
   {
     "$schema": "https://opencode.ai/config.json",
     "skills": ["./system/skills"],
     "references": {
       "system": {
         "path": "./system",
         "description": "Writing workflow, roles, and craft references"
       }
     }
   }
   ```

   The `skills` entry is project-scoped: the fiction skills appear only when
   you open OpenCode in this story repository, not in your other projects.
   Open the story repository's top folder in OpenCode so the relative paths
   resolve.

8. **Create a story `AGENTS.md` in the story repository root.** Replace
   `<STORY TITLE>` with the story's name; the rest is the starting instruction
   set for agents in this story:

   ```md
   # <STORY TITLE>

   This is a story repository. Before any story work, read
   `process/workflow.md` — it is the operating manual for the team, and it
   defines budgets, approvals, and escalation.

   - Story canon lives under `story/` (pitch, bible, chapters). Follow the
     workflow's change-control rules. Writing decisions are one immutable ADR
     per file under `story/bible/decisions/`; never edit, delete, reorder, or
     renumber an existing ADR — corrections and supersessions are new files
     citing the old ID. Process/tooling decisions live in the files they
     govern.
   - Author-owned concerns live under `story/bible/concerns/` (one concern
     advocate per active concern). Per-agent notes under `story/agent-notes/`
     are private, non-binding memory; workflow manager reports under
     `story/manager/` are observations, not canon or ADRs.
   - The team's shared role instructions live in `.opencode/roles/`; paired
     pipeline and interactive definitions live in `.opencode/agents/`. To run
     the pipeline, use `/swarm` or select **orchestrator-pipeline**. To talk
     directly to a role, start a new session and use its `/chat-…` command
     (including `/chat-advocate` for a concern advocate and `/chat-manager`
     for the workflow manager). Authority settles choices; the text settles
     facts — see the workflow.
   - `skills/` and `references/` are craft reference material; the team
     consumes them read-only.
   ```

9. **Save and publish the story repository.**

   ```sh
   git add .
   git commit -m "Start story repository"
   git branch -M main
   git push -u origin main
   ```

   `git status` should show only story files and the small `system` pointer;
   the system files themselves are not copied into the story repository.

10. **Optional: add story-specific technical rules.** If this story has
    non-canon rules specific to it (local tooling conventions, working
    constraints, and the like), add them to this story repository's own
    `AGENTS.md`. Keep them out of canon under `story/` and out of the system
    repo; this system repository remains story-agnostic.

### Updating a story to a newer system version

When you change the writing system in this repository, a story keeps the
version it was set up with until you choose to update it. To update one story,
run these commands in the story repository:

```sh
git -C system fetch origin
git -C system switch main
git -C system pull --ff-only
git add system
git commit -m "Update writing system"
git push
```

Only the `system` pointer changes; nothing under `story/` is touched. Repeat
in each story you want to update. When cloning an existing story on another
computer, include the system checkout with:

```sh
git clone --recurse-submodules git@github.com:YOUR-NAME/my-story.git
```

### Adopting the advocate/concern changes in an existing story

Updating to a system version with declarations and advocates brings renamed
roles/agents and docs, but the story's own `story/` files do not gain new
template directories automatically. When adopting concerns:

- create `story/bible/concerns/`, `story/agent-notes/`, and `story/manager/`
  from the READMEs in `system/story/`;
- rename any `checker-*` agent model keys in `opencode.json` to `advocate-*`
  (see [Choosing models for the writing team](docs/agent-models.md));
- read [Working with advocates](docs/working-with-advocates.md) and write
  concern files under `story/bible/concerns/`.

Historical decision ADR text is never rewritten; process changes live in the
system files they govern.

## Skills included

- **fiction-workshop** — collaborative fiction workflow with five editorial
  personas (developmental editor, line editor, character consultant,
  continuity tracker, brainstorm partner) plus genre guides.
- **character-archetypes** — narrative-role and personality archetype
  taxonomies with analyzer, audit, conformance, and ensemble modes.
- **story-structure** — percentage-anchored landmark beats and signpost
  diagnostics, with Map and Audit modes.
- **narrative-nonfiction** — transformation arcs, metaphor consistency,
  exercise design, reveal engineering, and voice editing.
- **prose-mechanics** — 19 sentence-level diagnostic audits (including
  active/passive, parallel structure, sentence variance, readability, echoes,
  filter words, dialogue tags, clichés, show vs. tell, and POV consistency),
  run one at a time and emitting findings in the shared schema.
- **avoid-ai-writing** — detect and rewrite modes for removing AI-ism patterns.

These are project-scoped craft skills; they are not part of a general-purpose
coding setup. Vendored third-party skills retain their original licenses inside
their skill directories.

## Attribution

This repository is based on a fork of
[rhavekost/author-toolkit](https://github.com/rhavekost/author-toolkit)
(MIT License, Copyright (c) 2026 rhavekost). The upstream copyright notice and
MIT license terms are retained in [`LICENSE`](LICENSE).

It also vendors the `avoid-ai-writing` skill by
[Conor Bronsdon (@ConorBronsdon)](https://github.com/ConorBronsdon), sourced
from [conorbronsdon/avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing)
and licensed under the MIT License. The upstream `LICENSE` and `README` are
preserved inside [`skills/avoid-ai-writing/`](skills/avoid-ai-writing/). Full
attribution and the vendored commit SHA are recorded in
[ATTRIBUTION.md](ATTRIBUTION.md).

## License

MIT. See [LICENSE](LICENSE). Vendored third-party skills retain their original
licenses inside their skill directories — see
[ATTRIBUTION.md](ATTRIBUTION.md) for details.
