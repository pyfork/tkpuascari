# ADR-007: One program, split into modules that each own their tables

Status:   Proposed (Accepted when this file merges)
Door:     two-way at first; costly once features cross the lines
Deciders: the owner

## Context

ADR-001 puts everything in one Go program with one database. Without lines inside it, any page can read or change any table, and a change to one feature breaks another. The lines are cheap to draw before the first code and expensive to draw after.

## Options considered

1. Folders by kind: all handlers, all services, all queries.
   + Familiar and quick to start.  − Nothing shows or stops one feature using another's tables.
2. **Folders by subject, each owning its tables, with a check that fails the build** (chosen).
   + A change stays inside one module, and the rule does not depend on memory.  − Some screens need two calls where one joined query would do.
3. Separate services.
   + The hardest walls.  − More to deploy and run on one shared server, and publishing could no longer be one transaction.

## Decision

| Module | Owns | May call |
|---|---|---|
| `identity` | people, sign-in attempts, sessions, remembered browsers, passkeys | none |
| `access` | memberships, operator roles, the record of access changes; the one access check and the list of public actions (ADR-005) | `identity` |
| `plans` | subscriptions, payment-provider events, which paid features each listing has on | `identity`, `access` |
| `directory` | published copies, search rows, areas, brands, services, curricula, subjects, levels, page addresses; every public page | `plans` |
| `listings` | companies, listings, claims, drafts, change requests, versions, checks, erasure records, declarations, photos | `identity`, `access`, `plans`, `directory` |
| `lists` | parents' lists | `identity`, `access`, `directory` |

- Shared tools (database, job queue, email, clock, files, page layout) live in `platform`. It holds no product rules and calls no module.
- A module lives in `internal/<name>/`. Others may import only `internal/<name>/api`. `main` only connects the parts.
- A module reads and writes only its own tables. A foreign key may point to another module's id.
- When one action must change two modules at once, such as publishing, the caller passes its transaction to the other module's `api`. Work that can wait goes through the job queue.
- No module calls back up the table. If a lower one needs to tell a higher one something, it adds a job. Deleting an account shows both ways: it starts in `listings`, which checks that no center is left without an owner, then calls `identity` to erase the person, and `identity` adds a job that has `lists` delete theirs.
- A new feature that owns new tables gets its own module, and the pull request that adds it adds its row to the architecture document. Modules are made when first needed, not as empty folders.
- Two checks fail the build: [`depguard`](https://golangci-lint.run/docs/linters/configuration/#depguard) on imports, and a script that finds a module's SQL naming a table it does not own.

## Consequences

+ A public page cannot reach a draft: `directory` cannot import `listings`.
+ A module can be understood, tested and changed alone.
− Some screens make two queries. A list of saved centers asks `lists`, then `directory`.
− Passing a transaction between modules ties them to one database. That is accepted: ADR-001 has one.
− A figure that spans modules, such as owners who have published, is put together from several calls.

## Revisit when

- Three slices in a row have to change more than two modules each.
- A page misses its speed budget because of calls between modules: allow one named, read-only query across them.

Design-Opus5.6-agent
