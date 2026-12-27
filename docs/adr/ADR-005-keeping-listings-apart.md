# ADR-005: Check access in one place, and have PostgreSQL enforce it as well

Status:   Proposed (Accepted when this file merges)
Door:     one-way in practice (every private query is written this way from the start)
Deciders: the owner

## Context

One center must never see or change another's drafts, figures, enquiries or billing. One parent must never see another's lists. All of this sits in one database behind one program, so a single query that forgets to ask "whose?" is enough to break the promise. Adding a safeguard later would mean revisiting every query.

## Options considered

1. One access check in the app, and every query filters by listing.
   + Least to build.  − A forgotten filter shows another center's data, and only a test or a reviewer can catch it.
2. **The same check, with PostgreSQL's row-level security behind it** (chosen).
   + A forgotten filter returns nothing instead of someone else's rows.  − Every private query runs in a transaction that first says who is asking, and there are two database logins.
3. A separate schema or database for each center.
   + Strongest wall.  − Every migration runs once per center, and search across centers becomes hard.

## Decision

- Every private route asks one function: may this person do this action on this listing, or on this list? The function opens a transaction, sets its scope to the signed-in person, and reads their memberships and operator role from the database. The browser is never trusted for either.
- On yes, it adds the listing with its company, or the operator role, to the scope. The scope lasts for that transaction only ([`SET LOCAL`](https://www.postgresql.org/docs/18/sql-set.html) or its function form). Code reaches private tables only through such a transaction.
- Every table holding a center's or a person's private data has [row-level security](https://www.postgresql.org/docs/18/ddl-rowsecurity.html) on. Its policy compares the row's own listing, company or person id with the scope. The records of erasures and access changes open to operators only. A version opens to operators, and to the listing's own members from the point where their history starts (ADR-004). With no scope set, the table returns nothing.
- Two database logins. One owns the tables and runs migrations. The app uses the other, which owns nothing and cannot bypass the policies. Neither is the superuser. This adds one login to ADR-001.
- Four kinds of table have no policy, and each is named with its reason in the test below: what is public anyway (published copies, page addresses, areas, brands, services); the sign-in tables, read before anyone is known and only by the sign-in module; which paid features a listing has on and until when, which public pages must read; and the shared tools' own tables, such as the job queue, which holds ids and never personal details.
- Operators can reach any listing's private data; opening it is recorded. Operators have no policy for parents' lists, so the app cannot show them.
- Access never comes from a brand or a company. Owning a brand, or sharing a company, opens no listing.
- A background job runs in the scope of the listing or person it is for.
- Some rows for private tables arrive with nobody signed in. Only the **public actions** below may add them. Each has its own scope, which names the action and one listing, and allows adding rows to the tables shown and nothing else. It can read no private row, not even the one it just added.

| Public action | May add | Before it adds |
|---|---|---|
| Count a page view | One view | The listing has a published page |
| Count a contact tap | One tap | The listing has a published page |
| Send an enquiry | One enquiry, and its notice in the job queue | The listing has a published page and its enquiry form is on |
| Record a payment event | One event, stored once per provider event id | The provider's signature is verified. The listing comes from the verified event, never from the address or a form |

- A payment event changes nothing when it arrives. A background job then applies it, in a scope that can read and update only that listing's subscription and its list of paid features. Totals of views and taps are also added up by a job.
- The list lives in one file. Adding to it is an access change, so the owner approves it.
- Someone without access gets the same "not found" answer (404) as for something that does not exist.
- Five tests fail the build:
  1. a route with neither a "wrong person is refused" test nor a place on the list of public routes;
  2. any table with neither a policy nor a place on the exempt list;
  3. a private table that returns a row when no scope is set;
  4. an app login that owns a table or can bypass row-level security;
  5. a public action that is not on the list, or a policy that lets one do more than its line says. For each action the test proves that it adds its own row, and that it is refused another listing's row, any other table, and any read, change or deletion.

## Consequences

+ Two separate mistakes are needed before one center sees another's data.
+ New tables are covered from the day they are made, because the build fails otherwise.
− Each private request holds a database connection for its whole transaction, so slow outside calls must never happen inside one.
− An empty result can mean "no rows" or "no scope set", which makes some bugs harder to find.
− A public action cannot read back what it added, so a repeated view, tap or event is noticed only by the database refusing it.
− Uniqueness and foreign-key checks still see every row, so their error messages must not reach the user.
− Figures across all centers need the operator scope and their own tests.

## Revisit when

- The policies add more than 20 ms to the 95th-percentile private request.
- A customer's contract asks for its data to be held apart.

Design-Opus5.6-agent
