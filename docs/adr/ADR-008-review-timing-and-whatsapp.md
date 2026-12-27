# ADR-008: Data-protection review before anyone signs up; WhatsApp notices are part of Phase 3

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Changes two points of ADR-001. Everything else in ADR-001 stands.

## Context

ADR-001 sends the question of where data is stored to a local reviewer "before parent data is collected (Phase 3)". Since then parents' saved lists have joined the first group of features, so parents' details would arrive well before Phase 3. School owners' details arrive earlier still, with the first sign-up.

ADR-001 also leaves WhatsApp to be "decided at Phase 3". The owner has since put WhatsApp notices on the build path, in Phase 3.

## Options considered

**When the review must be finished**
1. Leave it at Phase 3.
   + Nothing to change.  − Sign-ups and saved lists would collect details before the answer is known.
2. Before the first feature that asks a parent for details.
   + School owners can sign up straight away.  − If the answer changes where data is stored, their accounts have to move.
3. **Before anyone signs up, school owners included** (chosen).
   + Only the operators' own accounts might have to move, and one rule covers everybody.  − The first school sign-ups wait for the reviewer.

**How WhatsApp fits**
4. A WhatsApp message in place of an email.
   + One message for each enquiry.  − If that channel fails, the school hears nothing.
5. **A WhatsApp message as well as the email** (chosen).
   + The email always goes, so an enquiry is never missed because of WhatsApp.  − Two channels to run.

## Decision

**Replaces ADR-001's timing**
- Nobody outside the operators signs up, and no form asks the public for personal details, until the owner confirms that the local review is finished and its answers are built. This covers school owners, parents' accounts and lists, and enquiry forms.
- One production setting controls this. It is off by default. While it is off:
  - no page shows a link to sign up, claim a school, save a school or send an enquiry, and the addresses for claims, lists and enquiries answer "not found" (404);
  - the sign-in page works for operators only. It gives everyone the same answer, sends a code only to an operator's address, and stores no other address typed into it;
  - operators can sign in, add admins, and add and edit listings.
- A test covers each of these with the setting off.
- Operator addresses come from two places only: the superadmin's is set by a command run on the server, and the superadmin adds the admins'.
- If the review finds that the storage location must change, ADR-001's own "Revisit when" applies before the setting is turned on.
- Whether listings made by operators are shown to the public before the review is finished is not decided here.

**Replaces "WhatsApp is decided at Phase 3"**
- WhatsApp notices to schools are built in Phase 3, after enquiries by email work.
- They are a second kind of job in the same outbox. The email is always sent too.
- A notice holds no parent's name, contact details or message, only a link that needs sign-in.
- Sign-in codes stay email only (ADR-002).
- The provider is not chosen here. That feature's plan compares at least two. If the choice is costly to reverse, it gets its own ADR.

## Consequences

+ Everyone's details follow one rule, and one switch enforces it.
+ Sign-in, claims and listings can be built and tried by operators while the review runs.
+ WhatsApp needs no change to the design, only a new kind of job.
− The first school sign-ups wait for someone outside the project to answer, and then for those answers to be built. The product can be finished and still have no schools signing up. Nothing in the build shortens that wait, so the review has to be booked early.
− Schools cannot be invited to claim their pages until the setting is on.
− WhatsApp adds a provider, message templates to get approved, and a record of which schools agreed to receive notices.

## Revisit when

- Sign-up has been open for 30 days: remove the setting.
- A later feature asks for a kind of personal detail that the review did not cover: that feature stays closed until it is checked.
- More than 5% of WhatsApp notices fail in a month.

Design-Opus5.6-agent
