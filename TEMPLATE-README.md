# Agentic Project Template

A starting point for software projects built with AI coding agents. It gives an agent
three things: **context** it can find, **tasks** it can finish, and **checks** it can't
talk its way past.

## Start a new project

1. Click **Use this template** on GitHub (enable it under Settings → Template
   repository), or copy the files into a new repo. Include the dotfiles.
2. **Delete this file.** It describes the template, not your project.
3. Turn on the secret scan: `git config core.hooksPath .githooks` (once per clone).
   Installing [gitleaks](https://github.com/gitleaks/gitleaks) makes it more thorough.
4. Fill in the commands in `scripts/check.sh` and `AGENTS.md`. The check fails until you
   configure at least one command.
5. Fill in `README.md` and `PLAN.md`, deleting each `TEMPLATE NOTE` comment as you go.
6. Delete what you don't need, along with its links in `AGENTS.md` and `README.md`:
   no UI → `DESIGN.md`; no datastore → `SCHEMA.md`; no releases → `RELEASING.md`.
7. Copy `docs/specs/_TEMPLATE.md` to write your first task.

## The loop

Read `HANDOFF.md` → pick up a spec → build on a branch → run `./scripts/check.sh` →
update the spec and `HANDOFF.md` → human review.

## What's here

| File | Purpose |
|---|---|
| `AGENTS.md` | Working protocol, commands and guardrails. Auto-loaded by most agent tools. |
| `HANDOFF.md` | Where the last session stopped. Overwritten each session. |
| `PLAN.md` | Committed work: Now and Next. |
| `IDEAS.md` | Maybes. Optional. |
| `docs/specs/` | One file per task, with acceptance criteria and how to verify them. |
| `docs/decisions/` | One file per settled decision, so agents don't reopen it. |
| `ARCHITECTURE.md` | Components and data flow. |
| `SCHEMA.md` | Data model and invariants. |
| `DESIGN.md` | UI/UX spec and design tokens. |
| `CHANGELOG.md` / `RELEASING.md` | What shipped, and how to ship it. |
| `scripts/check.sh` | One command for lint, types and tests. |
| `.env.example` | Which variables exist, without the secrets. |
| `.githooks/pre-commit` | Blocks commits containing secrets. |
| `.claude/settings.json` | Claude Code permission rules. Other tools ignore it. |

CI is left out on purpose. When you add it, have it run `./scripts/check.sh`.

## Keep `AGENTS.md` as the only agent instruction file

Claude Code (2.1.277 and later) and Hermes both read `AGENTS.md` directly. By default,
adding a tool-specific file **replaces** it instead of adding to it:

- **Claude Code** skips `AGENTS.md` if there is a `CLAUDE.md` or `CLAUDE.local.md`. If you
  need a `CLAUDE.md`, put `@AGENTS.md` on its first line.
- **Hermes** loads one type of file, and `.hermes.md` wins over `AGENTS.md`.

## What is enforced and what isn't

`AGENTS.md` is guidance; an agent can ignore it. The pre-commit hook and
`.claude/settings.json` do block actions, but the hook can be skipped with `--no-verify`
and the permission rules match command text, so they don't catch every variation. For a
hard stop, protect `main` on GitHub and require a pull request.

## The golden rule

Don't add a file because it's "standard." Add it because a human or an agent will use it.
Keep files current: a stale doc is worse than no doc.
