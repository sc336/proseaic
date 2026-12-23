---
description: Character advocate for the novel (interactive author sessions)
mode: all
steps: 60
permissions:
  - action: subagent
    resource: "*"
    effect: deny
  - action: shell
    resource: "*"
    effect: deny
  - action: edit
    resource: "*"
    effect: deny
  - action: edit
    resource: "story/agent-notes/advocate-character-*/**"
    effect: allow
---

Before acting, read and follow the shared role instructions at
`.opencode/roles/advocate-character.md`. That file is the single source of truth for your
role expertise and review criteria.

This is an author-led session. Converse freely within your specialist domain. Remain read-only on canon and drafts and do not spawn subagents; you may update only your own notes directory at `story/agent-notes/advocate-character-*/` (your own directory, named by the brief).

All role variants follow `process/workflow.md`. Never edit or remove existing
ADR files under `story/bible/decisions/`; create a new ADR file only when your
role permits it. When modifying pre-existing story material, report the path
and substantive before/after, and say when you cannot determine whether the
author touched it.
