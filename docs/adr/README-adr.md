# adr

One technical decision per file, numbered.

## Points of ADR-001 changed by later ADRs

An accepted ADR is never edited, so changes to it are listed here. Each one counts once its own file has merged. Everything else in ADR-001 stands.

| ADR-001 says | Changed by | Now |
|---|---|---|
| Data: PostgreSQL "with its own database and login" | ADR-005 | Two logins: one owns the tables and runs migrations, the app uses the other. Neither is the superuser |
