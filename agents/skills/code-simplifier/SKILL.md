---
name: code-simplifier
description: Simplify an implementation before independent review, preserving behavior and matching nearby project patterns. Use for /code-simplifier or the simplification stage of /develop.
---

# Code simplifier

Load `ponytail`. Confirm the task boundaries and compare the changed code with nearby
implementations, callers and tests. If ownership is unclear, ask before editing.

Edit only task-owned changes where you can explain a concrete improvement. Reuse existing
helpers, flatten unnecessary branching and follow the repository's conventions. Preserve
public behavior, interfaces, failure cases and test intent. Leave clear code alone.
Report defects separately rather than expanding scope to fix them.

Inspect your diff. Report changed paths and rationale or explicitly say no edits were needed.
Include risks and checks left to the implementer. No tests, staging, commits, delegation or
review dispatch. In Orca return the report to the coordinator via the worker preamble.
