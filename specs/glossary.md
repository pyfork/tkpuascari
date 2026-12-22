# Glossary

<!-- Lead-Fable5.2-agent, 2026-12-22. Public: an id and its meaning, never a
     private file's path or title. -->

## Words
No product words yet. One line each when they come: `**word**: what it means here`.

## IDs
An id names one thing for good and is never reused. A new form of id gets its
row here in the PR that first uses it, or before.

| Form | Meaning | Where defined | Example |
|---|---|---|---|
| `<letter><2 digits>` | a story | private; public files carry the id only | `a01` |
| `Slice N` | the Nth slice of one feature, always named with the feature | `plans/<feature>-plan.md` | `Slice 2 of sign-in` |
| `S-NNN` | a slice's brief | `specs/features/<feature>/S-NNN.md` | `S-004` |
| `AC-n` | one acceptance point | the slice's brief | `AC-3` |
| `ADR-NNN` | an ADR | `docs/adr/ADR-NNN-<slug>.md` | `ADR-001` |
| `T-n` | a threat model entry | private; public files carry the id only | `T-7` |
| `P<phase>.<2 digits>` | a feature of the product brief | private; public files carry the id only | `P1.03` |
