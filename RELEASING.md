<!-- TEMPLATE NOTE — delete once filled in.
Purpose: how to cut a version, with human approval before any tag or push.
Update:  when the release convention changes.
Not here: what shipped (CHANGELOG.md). -->

# RELEASING — <Project Name>

Cut a versioned release: document → commit → **approval gate** → tag HEAD → push.
Tags are immutable; the whole point is to be deliberate.

## Core principles
- **Tags always go on HEAD** — never an older commit. A tag describes what's
  deployed right now.
- **Never tag or push without explicit human approval.** Stop and wait for a
  "green light" every time. A pushed tag is hard to take back.
- **One tag per release.** Immutable — never reuse, move, or overwrite.
- **Semantic versioning:** `vMAJOR.MINOR.PATCH`, always with the `v` prefix.
- **Annotated tags only:** `git tag -a` (carries message, author, date).
- **Releases go out from `main`** (merge the feature branch first).

## Version bump
- **MAJOR (`vX.0.0`)** — breaking changes (incompatible API, schema migration,
  removals). Stays `0` until the first production release.
- **MINOR (`v0.Y.0`)** — new, non-breaking functionality.
- **PATCH (`v0.0.Z`)** — fixes, perf, docs, dependency bumps, no-behavior refactors.

## Workflow

### Phase 0 — Pre-flight (gather state, don't assume)
```bash
git status --short                          # dirty tree? staged?
git branch --show-current                   # expect: main
git tag -l -n1 | sort -V | tail -5          # recent tags → latest version
git log origin/main..HEAD --oneline         # commits not yet pushed
```
On a feature branch → merge to `main` first. Detached HEAD → stop. Uncommitted changes
→ stop and ask; a release commit holds only the changelog and version bump.
Run `./scripts/check.sh`. If it fails → stop.

### Phase 1 — Update CHANGELOG.md
Turn `[Unreleased]` into the new version (date + Added/Fixed/Changed/Removed) and leave
a fresh, empty `[Unreleased]` above it.

### Phase 2 — Commit (changelog included in this commit)
```bash
git add CHANGELOG.md <version file>         # by name, never `git add -A`
git diff --cached --stat                    # confirm nothing else is staged
git commit -m "<type>: <summary> (vX.Y.Z)

- what / why / notes"
```
Type prefix (`feat|fix|refactor|docs|chore`), version in the subject `(vX.Y.Z)`.

### Phase 3 — STOP. Present + wait for approval ⏸️
```
✅ CHANGELOG.md updated
✅ Committed to HEAD (<sha>)
⏸️ Waiting for approval
Proposed tag: vX.Y.Z   (<MAJOR/MINOR/PATCH> — one-line justification)
Push target:  main → origin
On approval:  git tag -a vX.Y.Z -m "vX.Y.Z - <summary>"
              git push --atomic origin main vX.Y.Z
```
A question or vague reply is NOT approval.

### Phase 4 — Tag HEAD (after approval only)
```bash
git tag -a vX.Y.Z -m "vX.Y.Z - <one-line summary>"
```

### Phase 5 — Push commits + tag together, then verify
```bash
git push --atomic origin main vX.Y.Z        # only this tag; both land or neither does
git ls-remote --tags origin "vX.Y.Z"        # confirm it landed
```
**If `main` is protected:** land the Phase 2 commit through a pull request, pull `main`,
then do Phases 3–4 and push only the tag: `git push origin vX.Y.Z`.

## Hard rules
**Never:** tag/push before approval · tag a non-HEAD commit · move/overwrite a
pushed tag · `git push --tags` (pushes every local tag) · lightweight tags · release from anywhere but `main`.
**Always:** wait for approval · annotated tag on HEAD · semver with `v` ·
changelog in the tagged commit · push that one tag by name and verify on the remote.
