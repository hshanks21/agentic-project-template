<!-- TEMPLATE NOTE — delete once filled in.
Purpose: the data model and the invariants the app relies on.
Update:  with every migration. A wrong SCHEMA.md is worse than none.
Not here: how components use the data (ARCHITECTURE.md).
No datastore? Delete this file and its links in AGENTS.md and README.md. -->

# SCHEMA — <Project Name>

## Entities

| Entity | Represents | Key fields |
|--------|------------|------------|
| <table/type> | <what it models> | <pk, important cols> |

## DDL / migrations

<Inline the DDL, or link to the migrations directory. Keep migrations ordered
and append-only.>

## Relationships & constraints

<Foreign keys, uniqueness, checks. What the database enforces vs. what the app
enforces.>

## Invariants (the rules that must always hold)

- <e.g. "a card has exactly one owner while claimed"; "seq is unique per project">
