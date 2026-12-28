# adr

One technical decision per file, numbered.

## Points of ADR-001 changed by later ADRs

An accepted ADR is never edited, so changes to it are listed here. Each one counts once its own file has merged. Everything else in ADR-001 stands.

| ADR-001 says | Changed by | Now |
|---|---|---|
| Context: "a preschool directory for Selangor", with "organisation, branch, revision" | ADR-004 | A directory of preschools, tuition centers and child development centers. The words are company, listing and version |
| Data: PostgreSQL "with its own database and login" | ADR-005 | Two logins: one owns the tables and runs migrations, the app uses the other. Neither is the superuser |
| Consequences: data location goes to a local reviewer "before parent data is collected (Phase 3)" | ADR-008 | The review is finished, and its answers built, before anyone outside the platform admins signs up |
| Email: "WhatsApp is decided at Phase 3" | ADR-008 | WhatsApp notices to centers are built in Phase 3, as well as email |
| Files: one private bucket and one public | ADR-011 | A third, private one holds proof files such as certificates. It is never backed up |
| Consequences: after a photo changes, new object keys are used, "not cache purges" | ADR-011 | New keys, and the old public files are deleted and both caches cleared |

## Points of later ADRs changed since

The same rule applies: each one counts once its own file has merged.

| It said | Changed by | Now |
|---|---|---|
| ADR-004: contacts change like any other unreviewed field | ADR-009 | A new phone number or email is first confirmed through the old one |
| ADR-004: a check may have an end date | ADR-009 | A page goes offline when a required registration ends |
| ADR-004: how long versions are kept is not decided | ADR-009 | 12 months to compare or bring back, then a private record until three years |
| ADR-005: four public actions | ADR-009 | Five: "Report a page" is added |
| ADR-002: one address can be sent 5 codes an hour | ADR-010 | 5 codes in 2 hours, then a sign-in link. The daily ceilings stand |
| ADR-002: a sign-in link is ruled out | ADR-010 | Used after 5 codes, and only in the browser that asked for it |
| ADR-002: what needs a code or passkey check in the last 15 minutes | ADR-010 | Adds changing a contact, and adding or changing a center admin. Opening enquiries needs one from the last 7 days |
| ADR-002: a person changes their own email with a code | ADR-010 | Not platform admins: the superadmin changes an admin's, and a command on the server the superadmin's |
| ADR-003: a passkey check lasts up to 12 hours | ADR-010 | Five kinds of action need a new one every time |
| ADR-004: a claimed listing has at least one owner | ADR-010 | Exactly one center owner. Every other member is a center admin |
| ADR-004: the new owner accepts a handover and an operator approves it | ADR-010 | The center owner confirms it with a passkey. A change of company is still approved |
| ADR-003 and ADR-004: only the superadmin approves a claim on a center that has an owner | ADR-010 | Once the documents are verified, the present owner's approval completes it. If they refuse, do not decide or cannot be reached, the superadmin decides |
| ADR-004: approving a claim on a center that has an owner first does everything giving it up does | ADR-010 | Not if the present owner approved it: the page stays online, and the plan runs to the end of the paid period |
| ADR-004: both declarations belong to the listing, whoever its owner is | ADR-010 | The new owner makes both again after a claim, or if a handover changes the business |
| ADR-002: handing over a center needs a code or passkey check in the last 15 minutes | ADR-010 | A passkey check made for that one action, with a passkey at least 7 days old |
| ADR-003: a passkey is optional for center owners | ADR-010 | Still optional, except to hand over a center |
| ADR-004: approving a claim deletes the earlier owner's draft | ADR-010 | Kept for 30 days, for platform admins only, if the superadmin approved it. It stays with the listing if the owner did |
| ADR-009: a new phone number or email is confirmed through the old one | ADR-010 | So are the WhatsApp number and the website link, and an old contact brought back |
| ADR-004: what a check holds | ADR-011 | A certificate's check holds more, is never edited, and a renewal adds a new one |
| ADR-009: the center is warned 30 days before a registration ends | ADR-011 | 60, 30, 10 and 3 days before |
| ADR-009: the page returns when a platform admin records the new registration | ADR-011 | It returns by itself once a platform admin confirms that the title, serial number and expiry date match the certificate |
| ADR-009: the uploaded certificate is deleted once the application is decided | ADR-011 | Or 30 days after the upload, if undecided. The same for every proof file |
| ADR-004: restoring a backup means repeating later erasures | ADR-012 | A command repeats them from a list kept off the server, with everything else that was ended since, before the site opens |
| ADR-004: what erasing a block, or deleting an account, reaches | ADR-012 | Every place on one list, such as passkeys, checks, typed reasons and earlier emails |
| ADR-009: a report starts a 12-hour timer | ADR-013 | 72 hours |
