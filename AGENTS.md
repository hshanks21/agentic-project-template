<!-- TEMPLATE NOTE — delete once filled in.
Purpose: operating protocol, auto-loaded by most agent tools. Keep it under ~200 lines.
Update:  when commands, conventions or guardrails change.
Not here: the plan or data model. Link to them instead. -->

# AGENTS.md — Working Protocol

## Every session
1. **Start:** read [HANDOFF.md](./HANDOFF.md), then the spec it points to in `docs/specs/`.
2. **Work:** one spec at a time, on its own branch. Stay inside the spec's scope.
3. **Verify:** run `./scripts/check.sh` and report its real output.
4. **Stop:** update the spec's status and HANDOFF.md before ending the session.

## Load when relevant
- [PLAN.md](./PLAN.md) — what we're building, now and next.
- [ARCHITECTURE.md](./ARCHITECTURE.md) — before changing a component or boundary.
- [docs/decisions/](./docs/decisions/) — before revisiting a settled choice.
- [SCHEMA.md](./SCHEMA.md) — before touching data or types that mirror it.
- [DESIGN.md](./DESIGN.md) — before touching UI.
- [RELEASING.md](./RELEASING.md) — before cutting a release.

## Commands
| Task | Command |
|---|---|
| Setup | `<install command>` |
| Run locally | `<dev command>` |
| All checks | `./scripts/check.sh` |
| Single test | `<command for one test file or case>` |
| Lint / format | `<command>` |

## How we work here
- New work that takes more than a quick fix starts from a spec: copy
  `docs/specs/_TEMPLATE.md`. Its acceptance criteria define done.
- Small, scoped changes. Note unrelated problems in HANDOFF.md; don't fix them mid-task.
- A choice that would be costly to reverse gets a file in `docs/decisions/`.
- `IDEAS.md` is not a work queue. Never build from it unless asked.
- <branch naming, commit style, review flow>

## Coding conventions
- <language style, naming, error-handling norms>
- <where types live, how modules are organized>

## Guardrails (do NOT)
- Commit secrets, or read or print the contents of `.env` files. Use `.env.example`
  to see which variables exist.
- Delete data, force-push, tag, or release without explicit human approval.
- Weaken, skip or delete a test or check to make it pass.
- Bypass the pre-commit hook with `--no-verify`.
- Claim something works without running it.
- <project-specific off-limits files or areas>

## Definition of done
- Every acceptance criterion in the spec is met and was verified.
- `./scripts/check.sh` passes, with tests covering the change.
- Affected docs, CHANGELOG.md `[Unreleased]`, the spec status and HANDOFF.md are current.
