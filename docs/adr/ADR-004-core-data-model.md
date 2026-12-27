# ADR-004: One branch is one listing, with its draft kept apart from its published page

Status:   Proposed
Door:     one-way
Deciders: the owner

## Context

Every feature hangs on the same few things: people, schools, who controls which school, what is public, and which school has paid. Changing these after schools have claimed pages means moving live data. The model must allow a school to be listed before anyone claims it, one person to control several schools, a page to be edited without changing what the public sees, and a parent to save schools into lists.

It must also be able to show who wrote each public block of text and when. That need comes from research and is an input here, not yet a rule.

## Options considered

**Who owns what**
1. One account is one school.
   + Simplest.  − A second branch or a second staff member needs a rebuild.
2. **People, organisations and branches, with access given per branch** (chosen).
   + Several branches, staff logins and one bill per group fit without moving data.  − Two more tables than the first version strictly needs.

**What the public sees**
3. One row per school, with a "published" mark.
   + Simplest.  − An edit to a live page shows at once.
4. Every version stored as rows across many tables (programmes, fees, hours).
   + The database checks each field.  − Each save copies many rows, and each new kind of block needs new tables.
5. **Each version stored as one document, with a separate published copy for reading and searching** (chosen).
   + Publishing is one step, history comes free, and public pages never touch drafts.  − The same facts exist twice, and only publishing may write the second copy.

## Decision

**People and schools**
- A **person** is one human with one email, whether owner, parent or operator, or more than one of these.
- A **branch** is one school at one place. It is what screens call "a school", what has a page, and what pays.
- An **organisation** is who pays for one or more branches. It is made with an owner's first claim, later claims by the same owner join it, and it gives nobody access by itself. A branch with no organisation is unclaimed.
- A **membership** gives one person one role in one branch. It is the only way to reach a school's private data, other than being an operator. The first role is `owner`; others can be added. A claimed branch always has at least one owner.
- A **claim** records who asked for which branch, its state (pending, approved, refused), who decided, when and why. Approving it makes the organisation and membership in the same transaction. A pending claim gives no access.
- A branch is `open`, `closed` (it stopped trading) or `removed` (taken off the site). Branch rows are never deleted, so an import cannot add a removed school again.

**Draft and published**
- Each branch has at most one draft: one document (JSONB) with a format version and a save number. A save that names an old number is refused, so a stale tab cannot overwrite newer work.
- Each block in the document records who last changed it and when.
- Publishing, in one transaction, freezes the draft as a numbered revision and writes the published copy: the page's document, plus search rows for town, programmes, ages, fees and facilities. The database checks those rows, for example that ages are in order. Revisions are never edited.
- Operator-written listings use the same path. Each fact also records its source and date. A claim changes nothing in public: the operator's version stays until the school publishes.
- The two declarations (data protection, photo consent) are add-only records for each branch. Withdrawing the first deletes the published copy and keeps the draft and revisions. The operator's earlier version does not come back by itself.

**Lists and plans**
- A **list** belongs to one person and holds branches, each at most once. A school that closes or goes offline stays in the list, marked as no longer listed. Schools are never told who saved them, or how many did.
- A **subscription** belongs to one branch. No subscription means the free plan. One function answers "may this branch use this feature now?", and every paid feature asks it. Going back to free hides extra content and deletes nothing.

**Common rules**
- Keys are [`uuidv7()`](https://www.postgresql.org/docs/18/functions-uuid.html) values. An id is never treated as a secret.
- Times are stored in UTC and shown in Kuala Lumpur time. Money is stored in whole sen. Each branch stores its state and town from the start.
- Deleting an account deletes its lists and sessions and erases its name, email and phone. If a revision, claim or declaration refers to the person, a bare id stays so that history still holds.

## Consequences

+ Staff logins, several branches, group billing and later features (enquiries, campaigns) attach to a branch without moving data.
+ A draft cannot leak through a public page, because public pages read only published copies.
− The published copy must be rebuilt for every school when the search rows change shape. A command that rebuilds all of them is needed from the first version.
− The database cannot check inside a draft document; the app does, and old formats must stay readable.
− Revisions add up. How long they are kept is not decided here.
− Selling a school to a new owner means changing both its organisation and its memberships.

## Revisit when

- Revisions take more than a quarter of the database's size.
- More than 5 organisations ask for staff access that a role per branch cannot express.
- Two people editing one school refuse each other's saves more than 10 times in a month: consider a draft per block.

Design-Opus5.6-agent
