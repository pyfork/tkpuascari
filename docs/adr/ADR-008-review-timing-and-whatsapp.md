# ADR-008: Data-protection review before saved lists; WhatsApp notices are part of Phase 3

Status:   Proposed
Door:     two-way
Deciders: the owner

Changes two points of ADR-001. Everything else in ADR-001 stands.

## Context

ADR-001 sends the question of where data is stored to a local reviewer "before parent data is collected (Phase 3)". Since then the owner has added parents' saved lists to the first group of features, straight after search. They need a parent's email, so parents' details now arrive well before Phase 3.

ADR-001 also leaves WhatsApp to be "decided at Phase 3". The owner has since put WhatsApp notices on the build path, in Phase 3.

## Options considered

**When the review must be finished**
1. Leave it at Phase 3.
   + Nothing to change.  − Saved lists would collect parents' emails before the answer is known.
2. **Before the first feature that asks a parent for details** (chosen).
   + If the answer changes where data is stored, no parent's data has to move.  − Saved lists wait for the reviewer.
3. Before anyone signs up, school owners included.
   + No personal data moves at all.  − The first school sign-ups wait as well.

**How WhatsApp fits**
4. A WhatsApp message in place of an email.
   + One message for each enquiry.  − If that channel fails, the school hears nothing.
5. **A WhatsApp message as well as the email** (chosen).
   + The email always goes, so an enquiry is never missed because of WhatsApp.  − Two channels to run.

## Decision

**Replaces ADR-001's timing**
- No feature that asks a parent for personal details opens to the public until the owner confirms that the local review is finished and its answers are built. Saved lists come first; enquiry forms follow the same rule.
- One setting controls this, off by default in production. While it is off, no Save button or enquiry form is shown, their addresses answer "not found" (404), and the sign-in page says it is for schools. A test covers this.
- If the review finds that the storage location must change, ADR-001's own "Revisit when" applies before the setting is turned on.

**Replaces "WhatsApp is decided at Phase 3"**
- WhatsApp notices to schools are built in Phase 3, after enquiries by email work.
- They are a second kind of job in the same outbox. The email is always sent too.
- A notice holds no parent's name, contact details or message, only a link that needs sign-in.
- Sign-in codes stay email only (ADR-002).
- The provider is not chosen here. That feature's plan compares at least two. If the choice is costly to reverse, it gets its own ADR.

## Consequences

+ Parents' data has one rule, and one switch that enforces it.
+ WhatsApp needs no change to the design, only a new kind of job.
− Saved lists cannot open until someone outside the project has answered. The review should be booked early.
− The rule covers parents only. School sign-ups do not wait for it.
− WhatsApp adds a provider, message templates to get approved, and a record of which schools agreed to receive notices.

## Revisit when

- The review is finished: its answers become decisions, and the setting is removed once every parent feature is live.
- More than 5% of WhatsApp notices fail in a month.

Design-Opus5.6-agent
