# Glossary

<!-- Lead-Fable5.2-agent, 2026-12-22. Public: an id and its meaning, never a
     private file's path or title. -->

## Words
- **center**: what screens call one place of one type: a preschool, a tuition center or a child development center. Public pages spell it "centre".
- **child development center**: offers therapy and early intervention, enrichment classes, both, or more. At launch only enrichment and early learning are listed.
- **listing**: a center in the code and the data. A place that is both a preschool and a tuition center has two.
- **brand**: a name shared by several centers. Owning one gives no access to them.
- **company**: a business that runs centers, owns brands, or both.
- **service**: one thing a child development center offers, such as speech therapy, from a list the platform admins keep.
- **platform admin**: one of the people who run Puascari. One of them, the superadmin, manages the others. Never someone from a center, and never the company that runs one. ADR-002 to ADR-008 say "operator" for the same people.
- **center owner**: the person who controls a center's page and its plan, and who adds, changes and removes its center admins.
- **center admin**: someone a center owner lets work on that center's page and enquiries. Not a platform admin.
- **reviewed field**: a fact that needs a platform admin's approval each time it changes.
- **report**: anyone's request to hide a page or a photo.
- **log**: the list platform admins see of every change that went live (ADR-009).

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
