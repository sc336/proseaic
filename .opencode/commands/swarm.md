---
description: Run the Cubecrash writing pipeline
agent: orchestrator-pipeline
subagent: false
---

Run the Cubecrash writing-team pipeline according to `process/workflow.md`.
Task: $ARGUMENTS

If no task was supplied, inspect the persisted story state and run the next
eligible stage (Bible development if not yet approved; otherwise the next
unapproved chapter).
