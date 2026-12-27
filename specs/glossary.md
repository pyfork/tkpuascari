# Glossary

<!-- Lead-Fable5.2-agent, 2026-12-22. Public: an id and its meaning, never a
     private file's path or title. -->

## Words
- **center**: what screens call one place of one type: a preschool, a tuition center or a child development center. Public pages spell it "centre".
- **child development center**: offers therapy and early intervention, enrichment classes, both, or more.
- **listing**: a center in the code and the data. A place that is both a preschool and a tuition center has two.
- **brand**: a name shared by several centers. Owning one gives no access to them.
- **company**: a business that runs centers, owns brands, or both.
- **service**: one thing a child development center offers, such as speech therapy, from a list the operators keep.
- **operator**: one of the people who run Puascari: the superadmin or an admin. Never the company that runs a center.
- **reviewed field**: a fact that needs an operator's approval each time it changes.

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
