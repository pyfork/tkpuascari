# ADR-004: One center at one place is one listing, with its draft, public copy and history kept apart

Status:   Proposed (Accepted when this file merges)
Door:     one-way
Deciders: the owner

## Context

The directory lists three types of place: preschools, tuition centers and child development centers. A development center may offer therapy and early intervention, enrichment classes, both, or more. Companies own brands, brands have many centers, and a center may be run by its brand's owner or by a franchisee.

Every feature hangs on the same few things: people, centers, who controls which center, what is public, and which center has paid. Changing these after centers have joined means moving live data. The model must allow a center to change owners or have none for a while, one person to control several centers, a page to be edited without changing what the public sees, a wrong change to be undone, and a parent to save centers into lists.

An operator approves every center before it is public. After that, some facts need approval again when they change, and the rest do not. The owner has decided which.

## Options considered

**Who owns what**
1. One account is one center.
   + Simplest.  − A second center or a second staff member needs a rebuild.
2. **People, companies and listings, with access given per listing** (chosen).
   + Several centers, franchises, staff logins and one bill per group fit without moving data.  − More tables than the first version strictly needs.

**How three types fit**
3. A set of tables for each type.
   + The database checks each field.  − Search, approval, history and undo are each built three times.
4. **One listing with a type; what differs by type is a part of its document** (chosen).
   + Everything but the form and the filters is built once.  − The app, not the database, checks that a document fits its type.

**What the public sees**
5. One row per center, with a "published" mark.
   + Simplest.  − An edit to a live page shows at once.
6. Every version stored as rows across many tables (programmes, fees, hours).
   + The database checks each field.  − Each save copies many rows, and each new kind of block needs new tables.
7. **Each version stored as one document, with a separate published copy for reading and searching** (chosen).
   + Publishing is one step, history comes free, and public pages never touch drafts.  − The same facts exist twice, and only publishing may write the second copy.

**How a change waits for approval**
8. Hold a full copy of the page until it is approved.
   + One thing to look at.  − Approving an old copy undoes newer changes.
9. **Hold only the fields that need approval** (chosen).
   + The rest goes live at once, and an old request cannot undo newer work.  − One edit can be part live and part waiting, and the page must say which.

## Decision

**People, companies and listings**
- A **person** is one human with one email, whether owner, parent or operator, or more than one of these. An **operator** is one of the people who run Puascari, never the company that runs a center.
- A **listing** is one center of one type at one place. It is what screens call "a center", what has a page, and what pays. A place that is both a preschool and a tuition center has two listings. Several services in one development center stay in one.
- The type is `preschool`, `tuition` or `development`. It never changes after the first approval. A listing made with the wrong type is replaced by a new one, and its address points there (ADR-006).
- A **company** is a business. It may run listings, own brands, or both, and it pays for the listings it runs. It gives nobody access by itself. A listing with no company is unclaimed.
- A **brand** has a name, other names, and perhaps an owning company. A listing has one brand or none. Owning a brand gives no access to its listings. Only operators create, change or merge brands; a merged brand points to the one kept.
- How a listing is run is `company_owned`, `franchise`, `independent` or `unknown`. The center says which. The app never works it out from the brand or the company.
- A **membership** gives one person one role in one listing. It is the only way to reach a listing's private data, other than being an operator. The first role is `owner`; others can be added. A claimed listing always has at least one owner.
- A listing is `applying`, `rejected`, `open`, `suspended`, `closed` (it stopped trading) or `removed` (taken off the site). Once approved, its row is never deleted, so a removed center keeps its record and its address. An application left untouched for 90 days is deleted.

**Services**
- Operators manage the list of **services** and their categories. A service can be marked as needing a check; therapy is.
- A center that needs a service or a brand not on the list writes it in its draft. It stays private there until an operator adds it, or matches it to one that exists.

**Draft, published copy and versions**
- Each listing has at most one draft: one document (JSONB) with a format version and a save number. A save that names an old number is refused, so a stale tab cannot overwrite newer work.
- Each block in the document records who last changed it and when.
- Every change to what is live, in one transaction, freezes the whole document as a numbered **version** and writes the published copy: the page's document, plus search rows for area, brand, ages, fees, programmes, subjects, levels and services. The database checks those rows, for example that ages are in order. Versions are never edited, with one exception ("Erasing a block").
- When a version comes from anything but the center's own Publish, its changed fields are written into the draft too, so the next Publish cannot bring the old text back.
- The two declarations (data protection, photo consent) are add-only records for each listing. Withdrawing the first deletes the published copy and keeps the draft and versions.

**Approval**
- Operators do not list centers in advance. A person who starts a listing gets a membership in it at once, so they can fill it in. It is not public.
- Submitting it sends the whole document, with the data-protection declaration, to an operator. Approving it, in one transaction, sets the company, makes the address and the first version, and publishes. It needs an area and a map location. One approval covers both the page and the person's right to run it.
- After that, Publish compares the draft with what is live. Fields that need no approval go live at once. **Reviewed fields** go into a **change request**: name, other names, brand, how it is run, company, address with area and map location, licensing and registration, staff qualifications, and adding a service that needs a check.
- A change request holds only the fields asked for, their new values, and the version they were compared with. A listing has at most one open request; publishing again updates it. Its state is `pending`, `changes_requested`, `approved` or `rejected`, with who decided, when and why.
- Approving puts those fields on top of what is live now. It is refused if the request has changed since the operator opened it. If one of its fields has changed on the live page since it was asked for, the operator must choose.
- An operator may correct spelling and capitals, set the area and map location, and match a brand or service. Any other edit goes back to the center as a suggestion, and goes live when the center accepts it. The center sees every change an operator made.
- A **check** records what an operator confirmed: the person's right to run the center, a registration, or a practitioner. It holds the reference, what it was checked against, who, when, and any end date. It holds no copy of the document. A page may say something was checked only by repeating a check that still matches what is live, with its date.

**Undo**
- Any two versions can be compared. Bringing back chosen fields from an old version makes a new version, which names the old one. Fields not chosen stay as they are.
- The center can bring back fields that need no approval. Only an operator can bring back a reviewed field.

**Claims**
- A **claim** asks for control of a listing that is already on the site. It records who asked, its state (pending, approved, refused), who decided, when and why. An operator decides every claim, contested or not; nothing approves one automatically. Until then it gives no access.
- A claim on a listing that already has owners needs the superadmin's approval; an admin can only ask for it. Approval then first does everything giving it up does (below).

**Erasing a block**
- When a person's data or words must go, an operator can erase one block from every version, every change request, the draft and the published copy, with its search rows and any photo files, in one action. The save number moves on, so an open tab cannot put it back, and undo cannot either.
- The erasure is recorded: which listing and block, who, when, and a reason picked from a fixed list. The record never holds what was erased. The version keeps its number and shows that the block was erased.
- If the block is one that a page must have, the page goes offline until the center publishes again.

**Giving up a center, and deleting an account**
- A listing's only owner must hand it over or give it up before their account can be deleted. The superadmin must hand over that role first (ADR-003).
- Handing over starts with the owner. The new owner must accept it, and an operator must approve it, as with a claim. The listing then keeps its page, draft, versions and records. If the company changes, the plan runs to the end of the paid period and does not renew; the new one starts its own.
- Giving up a listing, in one transaction, ends its memberships, removes its company, deletes its draft and any open request, counts both declarations as withdrawn and deletes the published copy. The listing is then unclaimed.
- The plan ends at once, not at the end of the paid period, and the page says so before the owner confirms. A job tells the payment provider to end it, and retries until the provider confirms. The account is erased only after that.
- The public then sees "not found" at the center's address, as after a withdrawn declaration. The page returns when a new owner's claim is approved and their first submission is approved in full.
- The next owner starts with an empty draft and sees nothing private from the last one. The listing records the version its present owner's history starts from, and earlier ones open to operators only.
- Deleting an account deletes its lists, sessions and remembered browsers, and erases its name, email and phone. A bare id stays, so that versions, claims and declarations still hold.

**Lists and plans**
- A **list** belongs to one person and holds listings, each at most once. A center that closes or goes offline stays in the list, marked as no longer listed. Centers are never told who saved them, or how many did.
- A **subscription** belongs to one listing. No subscription means the free plan. One function answers "may this listing use this feature now?", and every paid feature asks it. Going back to free hides extra content and deletes nothing.

**Common rules**
- An **area** is a state, a town or a neighbourhood, and sits inside a larger one. Search uses this to offer a wider area. Each listing has one, set by an operator.
- Keys are [`uuidv7()`](https://www.postgresql.org/docs/18/functions-uuid.html) values. An id is never treated as a secret.
- Times are stored in UTC and shown in Kuala Lumpur time. Money is stored in whole sen.

## Consequences

+ A new type needs a form, a checklist, filters and an address prefix. Approval, history, undo, access and billing need nothing new.
+ Staff logins, several centers, group billing and later features (enquiries, campaigns) attach to a listing without moving data.
+ No center changes hands, name, address or licence without a person deciding.
+ A draft cannot leak through a public page, because public pages read only published copies.
− Every new center, and every change to a reviewed field, waits for an operator, and operators must keep up.
− A place with two types keeps its address twice, and must change it twice.
− Agreements between a brand's owner and a franchisee are not stored. Nothing needs them yet.
− Backups keep an erased block until they age out, and restoring one means repeating later erasures.
− Every later feature with private data for a listing must say what giving up does to it, because the row-level rule in ADR-005 does not by itself tell a past owner from the present one.
− The published copy must be rebuilt for every center when the search rows change shape, and for a brand's centers when it is renamed. A command that rebuilds them is needed from the first version.
− The database cannot check inside a draft document; the app does, and old formats must stay readable.
− Versions add up. How long they are kept is not decided here.

## Revisit when

- More than 1 in 10 submissions, change requests or claims in a month wait longer than 2 working days for a decision.
- Versions take more than a quarter of the database's size.
- More than 5 companies ask for staff access that a role per listing cannot express.
- A feature needs the terms between a brand's owner and a franchisee.
- Two people editing one listing refuse each other's saves more than 10 times in a month: consider a draft per block.

Design-Opus5.6-agent
