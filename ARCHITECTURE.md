<!-- TEMPLATE NOTE — delete once filled in.
Purpose: how the system fits together, for anyone about to change it.
Update:  when a component, boundary or data flow changes.
Not here: tables (SCHEMA.md), build order (PLAN.md), UI (DESIGN.md). -->

# ARCHITECTURE — <Project Name>

## Overview

<2–4 sentences: the shape of the system and its major pieces.>

## Components

| Component | Responsibility | Talks to |
|-----------|----------------|----------|
| <name> | <what it owns> | <neighbors> |

## Data flow

<How a request / event moves through the system, start to finish.>

## Consistency & concurrency model

<How the system stays correct under parallel access / failure. State the
invariants that must always hold.>

## Key decisions

Reasons and tradeoffs live in [docs/decisions/](./docs/decisions/). List the ones that shape the system:

- <decision, one line> — <link to its file>

## Non-goals

- <What this system deliberately does NOT do, so scope stays honest.>
