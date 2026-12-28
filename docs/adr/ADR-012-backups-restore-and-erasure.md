# ADR-012: Backups are encrypted and kept 35 days, a restore repeats what was ended since, and an erasure reaches every copy

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Adds to ADR-001 and changes points of ADR-004, listed in `README-adr.md`. Everything else in them stands.

## Context

The product allows one day of work to be lost at most, from nightly backups, and asks for a practised restore. ADR-004 says how one block is erased, and that erasures must be repeated after a restore, but the record of them sits in the database being replaced. Still open: what is backed up, for how long, who can read it, what a restore must put right before the site opens, and every place an erasure must reach. If these are wrong, work is lost for good, or a restore brings back something a person was told is gone.

## Options considered

**How a restore learns what was ended since the backup**
1. Platform admins repeat it by hand from their own notes.
   + Nothing to build.  − It depends on memory, on the worst day.
2. **A list kept off the server, repeated by a command** (chosen).
   + Complete and testable, and the site cannot open without it.  − One more thing to write each time something is ended.
3. Continuous backup of every database change.
   + Almost nothing is lost.  − More to run on a small shared server, and a restore to an earlier moment still needs the list.

**How an erasure finds every copy**
4. Each feature remembers to erase its own.
   + Nothing shared.  − A forgotten table is noticed by nobody.
5. **One list of places, and a test that fails when one is missing** (chosen).
   + A new table cannot be forgotten.  − Every new table with personal details adds a line.

## Decision

**Backups** (adds to ADR-001)
- Every night a job backs up the whole database, and every photo original not yet backed up. Proof files are never backed up (ADR-011). Public photo copies are not either: they are made again from the originals.
- Backups go to a bucket used for nothing else, with its own access key, and old versions kept.
- Each is encrypted on the server with [`age`](https://github.com/FiloSottile/age) before it is sent. The server holds only the key that locks. The key that opens is never on the server: there are two copies, kept in different places.
- A key the app uses to encrypt single fields is kept with the opening key, and never inside a backup.
- A database backup can be restored for 35 days and is then gone, its old versions included. A photo original's backup goes within 35 days of the original being deleted.
- A check that runs outside the server expects word of a finished backup each day, and alerts the platform admins the same day if none comes or it is far smaller than the last.

**The restore list** (changes ADR-004)
- These are also written to a list kept off the server, in a bucket of its own:
  - an erasure, and a deleted account;
  - a membership that ended, and a change of center owner;
  - a platform admin removed, and a passkey removed;
  - an account locked or unlocked, and a changed sign-in email;
  - a declaration withdrawn, and a center given up, suspended, closed or removed;
  - a photo removed, and anything hidden by a report or brought back.
- An entry holds the kind of event, ids and the time. It never holds a name, an email, a reason or what was erased.
- The entry is a job made in the same transaction as the event. It is retried until written, and platform admins are alerted if one waits more than 15 minutes.
- Entries are encrypted like backups, and deleted after 36 days, when no backup older than them is left.
- A later feature that lets something be ended, withdrawn or hidden adds its kind to this list.

**Restoring**
- One command restores a backup and then does the following, in order. The app refuses to start on a restored database until the command has finished.
  1. Ends every session, forgets every remembered browser, and cancels every code, sign-in link, handover and contact change that was waiting.
  2. Drops the jobs that were waiting in the backup, so that no old email is sent again. Those still needed are made again.
  3. Repeats the restore list, oldest first, from the time of the backup.
  4. Locks each account whose sign-in email changed after the backup. It is unlocked as in ADR-010.
  5. Reads the state of every plan from the payment provider.
  6. Applies every date that has passed: certificates, photo consent and set times for deletion.
  7. Deletes every public photo that the database does not say is public, and clears both caches (ADR-011).
- If a center's new owner is not in the backup, the earlier owner still loses access, and the page stays offline until the superadmin settles it.
- If the list cannot be read, the site stays closed until the superadmin decides, with a written reason.
- The site opens after a platform admin has checked it. Every center owner is then told by email which day and time the site went back to.

**Practising it**
- A restore is practised before the first sign-up, and every three months after that, following written steps.
- It runs on a machine that the public cannot reach and that cannot send email. Everything on it is deleted the same day.
- It passes when the published pages match the live ones, a photo opens, and an item ended after the backup is still ended. The time taken is recorded. The target is under 3 hours.

**Erasing** (widens ADR-004)
- An erasure is of one block (ADR-004), or of one person. A person's is done when they delete their account, or by a platform admin when they ask.
- One list in the code names every place that holds personal details, and what an erasure does there. Each module erases its own tables (ADR-007). To ADR-004's places it adds:

| Place | What an erasure does |
|---|---|
| Passkeys, sessions, remembered browsers, sign-in attempts | Deleted with the account |
| Earlier emails still held, and a draft kept after a claim (ADR-010) | Deleted |
| Certificate and practitioner checks | The name or number is erased; the rest of the record stays |
| Reasons and notes typed on requests, claims, reports, hides and locks | The text is erased; who, when and the outcome stay |
| Enquiries the person sent, and reports they made | Deleted, found by the email or phone they gave |
| Photo originals, public copies and both caches | Deleted and cleared (ADR-011) |
| Proof files | Deleted |
| Logs | Never hold a name, email, phone, message or registration number. Ids go when the log does |
| Backups | Gone within 35 days. Until then, the restore list covers them |

- The business record and certificate records stay for their set time (ADR-009, ADR-011), even if the account is deleted. The person is told this before they confirm. A detail in them about someone else can be erased.
- The database part happens in one transaction. Jobs then clear files and caches, and retry until done. The person is told when it is finished.
- Email already delivered, and what the payment provider keeps under its own rules, cannot be recalled. The person is told that too.
- An erasure cannot be undone, and a platform admin's needs a new passkey check (ADR-010). Its record is as in ADR-004.

**Logs**
- Access logs and security logs are kept 90 days. Access logs hold shortened network addresses, and never the words someone searched for.

**Tests that fail the build**
1. A table with a column of personal details that is not on the erasure list.
2. A marked name put in every place on that list, then erased, that any table or bucket still holds.
3. A kind of event on the restore list that a restore does not repeat.
4. The app starting on a restored database before the command has finished.

## Consequences

+ A restore cannot bring back an erased person, a removed admin or a hidden photo without a test failing first.
+ A new table with personal details cannot be left out of erasures.
+ A backup cannot be read without the opening key.
− Up to a day's work is lost in a restore, and centers have to enter it again.
− If both copies of the opening key are lost, no backup can be read.
− A restore signs everyone out, and some people must confirm who they are.
− Someone must practise a restore four times a year.
− Every later feature must think about both lists.

## Revisit when

- A practised restore takes more than 3 hours.
- The nightly backup takes more than 30 minutes, or slows public pages past their speed budget.
- Losing a day's work costs a center an enquiry or a payment: consider continuous backup.

Design-Opus5.6-agent
