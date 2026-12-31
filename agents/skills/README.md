# Agent Skills — Development Workflow

This is a personal playbook for how I chain skills together. Pick the flow that matches the work, not the other way around.

## Core principle

**`grill-with-docs` belongs near the front of every greenfield/feature flow.** It produces `CONTEXT.md` (domain glossary) and `docs/adr/` (architectural decisions). Every downstream skill — `prd-writer`, `kanban-generator`, `improve-codebase-architecture` — gets sharper when those exist. Without them, every PRD re-invents vocabulary and every architecture review re-litigates settled decisions.

## Execution conventions

Two non-negotiable defaults that override what individual skills suggest:

1. **Stay in the current checkout for direct tasks.** For board tickets, `develop` defaults to branch mode unless I request a worktree or resume one.
2. **Always stop after each ticket for review.** Never run tickets back-to-back autonomously. I review the diff after each task; small reviews compound, big PRs don't get reviewed.

## Everyday Orca workflow

Run `/grill-with-docs <idea>`, agree on the scope, then type `/develop` in the same tab.
You can also start with `/develop <task>`. The original agent implements and checks the
change, sends a fresh OpenCode worker to simplify it, verifies the result, then sends
a second worker to run `/pr-review local` without tests or edits. Both apply `ponytail`.
Review findings come back to the original tab for a decision. Nothing is committed.

Requires Orca `orchestration`, an enabled OpenCode worker and the machine-local `pr-review`
skill with local mode. The shared installer supplies `develop`, `code-simplifier` and `ponytail`.

## Flows

### Flow A — Greenfield feature

```
idea-expander → grill-with-docs → prd-writer → kanban-generator → develop
```

- `idea-expander` only when the idea is vague. Skip it when the shape is already clear.
- `grill-with-docs` extends `CONTEXT.md` _before_ the PRD so the PRD uses real domain terms.
- `develop` includes simplification and local review for each ticket.

### Flow B — Building on an existing codebase

```
improve-codebase-architecture → (optional refactor) → grill-with-docs → prd-writer → kanban-generator → develop
```

`improve-codebase-architecture` runs _first_ to surface friction before stacking new code on shallow modules. Two outcomes:

- **Friction is real** → deepen first via a refactor PR, then build on the deepened seam.
- **Friction is acceptable** → record an ADR ("we know this is shallow, building on it anyway because…") so future-me doesn't re-litigate.

### Flow C — Bug fix / small change

```
analyze-bug → develop
```

No PRD, no kanban. <50 LOC changes don't need ceremony.

### Flow D — Pure refactor

```
improve-codebase-architecture → develop
```

The grilling loop is built into `improve-codebase-architecture` now — no separate `grill-me` step. Pick a candidate, walk the design tree inside the skill, hand the resulting GitHub issue (or `tickets.json`) to `develop`.

## Skill index

| Skill                           | Role in the flow                                                                  | Status |
| ------------------------------- | --------------------------------------------------------------------------------- | ------ |
| `idea-expander`                 | Scope a vague idea before PRD work                                                | Active |
| `grill-with-docs`               | Build/extend `CONTEXT.md` and ADRs                                                | Active |
| `prd-writer`                    | Grill into a Product Requirements Document                                        | Active |
| `kanban-generator`              | Break a PRD into blocked/unblocked tickets                                        | Active |
| `develop`                       | Implement one task and coordinate simplification and review                       | Active |
| `code-simplifier`               | Simplify task changes using existing patterns while preserving behavior           | Active |
| `ponytail`                      | Apply the smallest complete solution in editing or review                        | Active |
| `improve-codebase-architecture` | Find deepening opportunities, run grilling loop                                   | Active |
| `research-cacher`               | Pre-load technical context into `research.md`                                     | Active |
| `throwaway-prototyper`          | Isolated UI/implementation experiments                                            | Active |

## Future skills to add

### `retro-extractor` (high priority)

After a feature ships, scan the diff + PR comments + test failures and propose updates to `CONTEXT.md` and `docs/adr/`. Closes the loop — without it, the docs `grill-with-docs` produces go stale and `improve-codebase-architecture` loses its grounding over time.

**Trigger:** "I just merged X, what should we capture?" or run on a cron after merges.

**Output:**

- Diff summary of `CONTEXT.md` term additions/sharpenings
- Draft ADRs for decisions made during implementation that weren't pre-recorded
- Notes on patterns worth promoting / anti-patterns worth flagging

**Where it sits:**

```
... → develop → review → merge → retro-extractor → (CONTEXT.md / ADR updates)
```

### Other candidates (lower priority)

- **`adr-recorder`** — standalone "capture this decision now" without a full grilling session.
- **`migration-planner`** — multi-PR migrations too big for one ticket; sits between `kanban-generator` and `develop`.
- **`release-notes`** — generate user-facing notes from a closed kanban column.
- **`prd-validator`** — sanity-check a PRD against `CONTEXT.md` before kanban breakdown to catch domain drift early.

## When in doubt

If a task feels too small for Flow A, it probably is. Use Flow C. If Flow B feels overkill for a tiny tweak, the friction probably isn't real — just build the thing. The flows are tools, not rituals.
