# Choosing models for the writing team (per story)

Every story repository can decide which AI model each team role runs on —
a stronger model for the director's rulings, a different family for the
writer than for the checkers, or a cheaper model for routine passes. This
is a per-story setting: it lives in the story repository, not in the
writing system, so each story can make its own choice and the shared team
definitions stay model-neutral.

This guide is for the story owner. No changes to the writing system
(`system/`) are needed, and nothing about the workflow itself changes —
same roles, same budgets, same approvals.

## Where the setting goes

Open your story repository's `opencode.json` (the file in the story's top
folder, next to `AGENTS.md`). It looks like this when the story was
created:

```json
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

Add an `"agents"` section. Each entry names one team agent and the model
it should use:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["./system/skills"],
  "references": {
    "system": {
      "path": "./system",
      "description": "Writing workflow, roles, and craft references"
    }
  },
  "agents": {
    "orchestrator-pipeline": { "model": "anthropic/claude-sonnet-5-5" },
    "writer-pipeline": { "model": "anthropic/claude-opus-4-5" },
    "director-pipeline": { "model": "anthropic/claude-opus-4-5#high" },
    "checker-conformance-pipeline": { "model": "openai/gpt-6.1-sol" }
  }
}
```

Model names above are examples only — use whichever models your OpenCode
setup offers. The format is `provider/model`, optionally followed by
`#variant` (for example `#high`) when a provider offers reasoning
variants. The provider must already be set up with its credentials in
your OpenCode installation; if a named model isn't available, that agent
will fail to run.

Save the file. OpenCode picks up config changes live — no restart needed.
Commit the change to your story repository so the choice travels with the
story.

## Finding agent names

The team's agents are listed in your story repo under
`.opencode/agents/` (a link into the writing system). The agent name is
the file name without `.md`. The full list:

| Role | Pipeline agent (used by `/swarm`) | Interactive agent (used by `/chat-…`) |
|---|---|---|
| Orchestrator | `orchestrator-pipeline` | `orchestrator-interactive` |
| Director | `director-pipeline` | `director-interactive` |
| Writer | `writer-pipeline` | `writer-interactive` |
| Setting checker | `checker-setting-pipeline` | `checker-setting-interactive` |
| Character checker | `checker-character-pipeline` | `checker-character-interactive` |
| Plot checker | `checker-plot-pipeline` | `checker-plot-interactive` |
| Conformance checker | `checker-conformance-pipeline` | `checker-conformance-interactive` |
| Craft checker | `checker-craft-pipeline` | `checker-craft-interactive` |
| Voice checker | `checker-voice-pipeline` | `checker-voice-interactive` |
| Summary checker | `checker-summary-pipeline` | `checker-summary-interactive` |

Any agent you don't list simply keeps the default behavior (see below).
Setting a role's pipeline and interactive agents to the same model keeps
the role consistent whether it runs in the pipeline or in a direct
`/chat-…` session.

## How OpenCode picks the model

- **Agents you configured** always run on the model you named for them.
- **Agents you didn't configure** inherit the model of the session that
  launched them. In the pipeline, that means every unconfigured checker
  runs on the orchestrator session's model.
- **Your default session model** can be set once per story with a
  top-level `"model"` line in the same file (also `provider/model`
  format). This is what new sessions and unconfigured agents fall back
  to.
- **Slash commands** (`/swarm`, `/chat-writer`, …) select an agent; the
  agent's configured model then applies automatically. You never need to
  set a model on the commands themselves.

A minimal setup that only fixes the default:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "model": "anthropic/claude-sonnet-5-5",
  "skills": ["./system/skills"],
  "references": {
    "system": {
      "path": "./system",
      "description": "Writing workflow, roles, and craft references"
    }
  }
}
```

## Choosing sensibly

A few rules of thumb for this workflow in particular:

- **Don't switch a checker's model between its review and verify passes.**
  A checker re-checking its own objections should be the same model that
  raised them. Because the model is set per agent (not per pass), this
  happens automatically — just don't change the config mid-chapter.
- **Consider a different model family for writers and checkers.** Gates
  catch more when they don't share the writer's blind spots. This is a
  per-story judgement call, not a rule.
- **Spend strength where decisions are binding.** Director steers and
  rulings, and the summary checker's genuineness calls, are the points
  where a wrong decision is expensive. Routine verify passes are the
  cheapest place in the pipeline.
- **Measure before committing to a big change.** Run one chapter with the
  new arrangement and read the reviews before adopting it for the whole
  book.

## Per-computer differences (optional)

If different machines use different providers, keep the committed
`opencode.json` neutral and put the model choices in a file that isn't
committed. Two options:

- Reference an environment variable in the model string:
  `"model": "{env:STORY_WRITER_MODEL}"`.
- Or add `.opencode/opencode.json` in the story repo with the `agents`
  block — it overrides the root `opencode.json` — and leave it out of
  git (`git add` it only on machines that should share it).

## What not to do

- **Don't set models in `.opencode/agents/` or `process/workflow.md` in
  the writing system.** Those files are shared by every story through the
  `system/` submodule. Edit them and you change every story at once on
  the next system update.
- **Don't rename or duplicate agents to get a second model.** The
  workflow's budgets and isolation rules assume the named team above.

## Undoing a change

Delete the agent's entry (or the whole `"agents"` block) from
`opencode.json` and save. The agent immediately falls back to default
inheritance. Nothing else in the story is affected — model choices leave
no trace in the story files or decision records.
