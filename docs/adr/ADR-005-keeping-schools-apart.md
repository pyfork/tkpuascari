# ADR-005: Check access in one place, and have PostgreSQL enforce it as well

Status:   Proposed (Accepted when this file merges)
Door:     one-way in practice (every private query is written this way from the start)
Deciders: the owner

## Context

One school must never see or change another's drafts, figures, enquiries or billing. One parent must never see another's lists. All of this sits in one database behind one program, so a single query that forgets to ask "whose?" is enough to break the promise. Adding a safeguard later would mean revisiting every query.

## Options considered

1. One access check in the app, and every query filters by branch.
   + Least to build.  − A forgotten filter shows another school's data, and only a test or a reviewer can catch it.
2. **The same check, with PostgreSQL's row-level security behind it** (chosen).
   + A forgotten filter returns nothing instead of someone else's rows.  − Every private query runs in a transaction that first says who is asking, and there are two database logins.
3. A separate schema or database for each school.
   + Strongest wall.  − Every migration runs once per school, and search across schools becomes hard.

## Decision

- Every private route asks one function: may this person do this action on this branch, or on this list? The function opens a transaction, sets its scope to the signed-in person, and reads their memberships and operator role from the database. The browser is never trusted for either.
- On yes, it adds the branch with its organisation, or the operator role, to the scope. The scope lasts for that transaction only ([`SET LOCAL`](https://www.postgresql.org/docs/18/sql-set.html) or its function form). Code reaches private tables only through such a transaction.
- Every table holding a school's or a person's private data has [row-level security](https://www.postgresql.org/docs/18/ddl-rowsecurity.html) on. Its policy compares the row's own branch, organisation or person id with the scope. Old revisions and the records of erasures and access changes open to operators only. With no scope set, the table returns nothing.
- Two database logins. One owns the tables and runs migrations. The app uses the other, which owns nothing and cannot bypass the policies. Neither is the superuser. This adds one login to ADR-001.
- Four kinds of table have no policy, and each is named with its reason in the test below: what is public anyway (published copies, page addresses, towns); the sign-in tables, read before anyone is known and only by the sign-in module; which paid features a branch has on and until when, which public pages must read; and the shared tools' own tables, such as the job queue, which holds ids and never personal details.
- Operators can reach any branch's private data; opening it is recorded. Operators have no policy for parents' lists, so the app cannot show them.
- A background job runs in the scope of the branch or person it is for.
- Some rows for private tables arrive with nobody signed in. Only the **public actions** below may add them. Each has its own scope, which names the action and one branch, and allows adding rows to the tables shown and nothing else. It can read no private row, not even the one it just added.

| Public action | May add | Before it adds |
|---|---|---|
| Count a page view | One view | The branch has a published page |
| Count a contact tap | One tap | The branch has a published page |
| Send an enquiry | One enquiry, and its notice in the job queue | The branch has a published page and its enquiry form is on |
| Record a payment event | One event, stored once per provider event id | The provider's signature is verified. The branch comes from the verified event, never from the address or a form |

- A payment event changes nothing when it arrives. A background job then applies it, in a scope that can read and update only that branch's subscription and its list of paid features. Totals of views and taps are also added up by a job.
- The list lives in one file. Adding to it is an access change, so the owner approves it.
- Someone without access gets the same "not found" answer (404) as for something that does not exist.
- Five tests fail the build:
  1. a route with neither a "wrong person is refused" test nor a place on the list of public routes;
  2. any table with neither a policy nor a place on the exempt list;
  3. a private table that returns a row when no scope is set;
  4. an app login that owns a table or can bypass row-level security;
  5. a public action that is not on the list, or a policy that lets one do more than its line says. For each action the test proves that it adds its own row, and that it is refused another branch's row, any other table, and any read, change or deletion.

## Consequences

+ Two separate mistakes are needed before one school sees another's data.
+ New tables are covered from the day they are made, because the build fails otherwise.
− Each private request holds a database connection for its whole transaction, so slow outside calls must never happen inside one.
− An empty result can mean "no rows" or "no scope set", which makes some bugs harder to find.
− A public action cannot read back what it added, so a repeated view, tap or event is noticed only by the database refusing it.
− Uniqueness and foreign-key checks still see every row, so their error messages must not reach the user.
− Figures across all schools need the operator scope and their own tests.

## Revisit when

- The policies add more than 20 ms to the 95th-percentile private request.
- A customer's contract asks for its data to be held apart.

Design-Opus5.6-agent
