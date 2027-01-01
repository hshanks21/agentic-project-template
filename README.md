<!-- TEMPLATE NOTE — delete once filled in.
Purpose: the front door. What this is, how to run it, where the docs are.
Update:  when the pitch, quickstart or doc set changes.
Not here: the plan, design rationale or data model. Link to them instead. -->

# <Project Name>

<One paragraph: what this project is and why it exists. Plain language.>

## Quickstart

```bash
git config core.hooksPath .githooks   # once per clone: enables the secret scan
cp .env.example .env                  # then fill in real values
# install, run — the shortest path to "it's working locally"
./scripts/check.sh                    # lint, types, tests
```

## Documentation

| Document | What it defines |
|----------|-----------------|
| [PLAN.md](./PLAN.md) | Committed work, now and next. **Start here.** |
| [HANDOFF.md](./HANDOFF.md) | Where we left off and the next step. |
| [AGENTS.md](./AGENTS.md) | How agents and contributors work here. |
| [docs/specs/](./docs/specs/) | One spec per task: scope, acceptance criteria, how to verify. |
| [docs/decisions/](./docs/decisions/) | Why we chose what we chose. |
| [ARCHITECTURE.md](./ARCHITECTURE.md) | Components and data flow. |
| [SCHEMA.md](./SCHEMA.md) | Data model and invariants. |
| [DESIGN.md](./DESIGN.md) | UI/UX spec and design tokens. |
| [IDEAS.md](./IDEAS.md) | Maybes. Not committed. |
| [RELEASING.md](./RELEASING.md) | How to cut a version. |
| [CHANGELOG.md](./CHANGELOG.md) | What shipped, per version. |

## Tech stack

- <language / framework / datastore / key libraries — decided, not aspirational>
