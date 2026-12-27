# adr

One technical decision per file, numbered.

## Points of ADR-001 changed by later ADRs

An accepted ADR is never edited, so changes to it are listed here. Each one counts once its own file has merged. Everything else in ADR-001 stands.

| ADR-001 says | Changed by | Now |
|---|---|---|
| Context: "a preschool directory for Selangor", with "organisation, branch, revision" | ADR-004 | A directory of preschools, tuition centers and child development centers. The words are company, listing and version |
| Data: PostgreSQL "with its own database and login" | ADR-005 | Two logins: one owns the tables and runs migrations, the app uses the other. Neither is the superuser |
| Consequences: data location goes to a local reviewer "before parent data is collected (Phase 3)" | ADR-008 | The review is finished, and its answers built, before anyone outside the operators signs up |
| Email: "WhatsApp is decided at Phase 3" | ADR-008 | WhatsApp notices to centers are built in Phase 3, as well as email |
