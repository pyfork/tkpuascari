# ADR-011: Certificates are checked, recorded and then deleted, and a photo that stops being public leaves the internet

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Changes points of ADR-001, ADR-004 and ADR-009, listed in `README-adr.md`. Everything else in them stands.

## Context

A center sends its business registration and its license before its page can be public (ADR-009), and a claim can also bring a signed letter (ADR-010). Photos have a private original and public copies (ADR-001). Still open: where these files are kept, who opens them and how, when they are deleted, what stays on record once a certificate is gone, and what happens when a certificate is renewed. If these are wrong, a private file is opened by the wrong person, a page stays up without a valid certificate, or a photo stays public after it was taken down.

## Options considered

**How a private file is opened**
1. A link straight to the storage that works for a short time.
   + The file does not pass through the server.  − For that time, the link works for anyone who has it.
2. **The app checks the person, then sends the file itself** (chosen).
   + One access check, the same as for every private page, and no link to pass on.  − Each file passes through the shared server.

**What stays after a certificate is checked**
3. The file.
   + It can be looked at again.  − Papers with personal details are held for years.
4. **A record of what was confirmed, without the file** (chosen).
   + The decision can still be explained.  − The paper cannot be looked at again; the center must send it again.

**When a photo stops being public**
5. Give its replacement a new address and leave the old files, as in ADR-001.
   + Nothing to clear.  − The old address keeps working.
6. **Delete the public files and clear both caches** (chosen).
   + The old address stops working.  − Two outside services to call, and to retry when one fails.

## Decision

**Where files are kept** (changes ADR-001)
- A **proof file** is any paper sent to support a request: a business registration, a license, or a signed letter.
- There are three buckets: proof files (private), photo originals (private), and public photo copies. Each has its own access key, limited to that bucket.
- The proof bucket and the public bucket keep no old versions of a file. The proof bucket is left out of every backup.
- A file's name in storage is random. It never holds the center's name, a person's name or the name the file was uploaded with.
- A proof file is a PDF, JPEG or PNG. The type is read from the file itself, not from its name.

**Opening a private file**
- Private files open only through the app, which asks ADR-005's access check first. No storage address or storage link is ever given out. Anyone refused gets "not found".
- A proof file opens for the person who uploaded it until it is sent. After that it opens for platform admins only.
- A photo original, or a photo that is not public, opens for the listing's members and platform admins.
- These answers are never cached, by the browser or by Cloudflare, and the file cannot run anything in the site's pages.
- Every opening of a proof file, and every opening of a private photo by a platform admin, is recorded: who, which file and when.
- These routes are private routes, so ADR-005's "wrong person is refused" test covers them.

**The certificate form**
- The form takes the certificate's title, serial number and expiry date, with the file. There is one for the business registration and one for the license.
- A certificate that shows no expiry date is marked "no expiry date" in place of one.
- The center owner or a center admin fills it in, the first time and at each renewal. In a claim, the person claiming does.
- What was typed counts for nothing until a platform admin has opened the file and confirmed that the title, the serial number and the expiry date, or its absence, each match it. Until then a new page cannot be approved, and an earlier expiry date stands.
- If one does not match, it goes back to the center. A platform admin does not correct it.

**The record** (adds to ADR-004's check)
- Each certificate confirmed is a new record. It holds:
  - the title, serial number and expiry date;
  - the name on the certificate, and who issued it;
  - what the authority's register showed, or that it has none that can be searched;
  - where the platform admin found the contact they used, if they used one;
  - a fingerprint (SHA-256) of the file;
  - who sent it, who confirmed it, and when.
- Nobody can edit a record, and the database refuses it. Only an erasure can change one.
- A typing mistake found after confirming is fixed by sending the certificate again, which makes a new record.
- A refused certificate leaves only who refused it, when and why.
- Center owners and center admins see the current certificate's title, serial number, expiry date and the day it was confirmed. They never see an earlier one, or the rest of the record. Platform admins see every record, current and past.
- Records are kept while the listing is on the site and for three years after, like the business record (ADR-009).

**Deleting proof files** (changes ADR-009)
- A proof file is deleted once the request it was sent for is decided: an application, a renewal, a claim, an account unlock or a changed contact. Asking for changes is not a decision.
- If the request is still undecided 30 days after the upload, the file is deleted then. A file that was never sent is deleted at the same age, and one that has been replaced is deleted at once.
- The request itself stays open. The person who sent the file is told by email, and must send it again before the request can be approved, unless that certificate was already confirmed. An untouched application still lives 90 days (ADR-004).
- A job deletes the file and retries until it is gone. Another runs daily, compares the bucket with these rules, deletes what should not be there, and alerts the platform admins if a file is left.

**Renewals** (changes ADR-009)
- The center owner and center admins are emailed 60, 30, 10 and 3 days before a confirmed expiry date. This replaces the single warning at 30 days.
- Each email has a link to the form, and asks for the new certificate at least 5 working days before the expiry date. A working day is Monday to Friday.
- The emails stop once the new certificate is sent, and the center sees "Received, being checked". If it is refused, the center is told at once, and the remaining emails start again.
- Platform admins see renewals waiting, soonest expiry first. The target is to confirm or refuse each within 2 working days. Past that, every platform admin gets an email each day until it is done.
- A renewal that is sent but not decided 3 days before the expiry date moves to the top, marked urgent, and the superadmin is alerted. One sent later than that is urgent on arrival.
- The page goes offline at the start of the expiry date, Kuala Lumpur time, even if the renewal was sent in time. It returns by itself when a platform admin confirms the new certificate, unless something else also keeps it offline.

**Photos** (changes ADR-001)
- A public copy is made only when the photo becomes public. Its address is random and used once.
- A photo stops being public when it is removed or replaced, hidden by a report, erased, or over the plan's limit; when photo consent is withdrawn or runs out; and when its page goes offline for any reason.
- It leaves the page at once. A job then deletes every public copy, clears the Spaces CDN, then clears Cloudflare. It retries until all three are done, then opens the old addresses and expects "not found". If that has not happened within 15 minutes, the platform admins are alerted.
- Browsers may keep a public copy for one hour at most.
- A photo that becomes public again gets new copies, at new addresses, made from the original.
- The original stays private for as long as a version can still show it (ADR-009). Erasing a photo deletes the original too.

## Consequences

+ One access check covers private pages and private files.
+ A decision can be explained years later without holding anyone's papers.
+ A photo taken down stops being served, not only hidden from the page.
− A platform admin who wants to look at a deleted certificate again must ask the center for it.
− An application can outlive its certificates, and the center then has to send them again.
− A renewal that waits too long takes a good page offline, so platform admins must keep up.
− Weekday public holidays count as working days, so some alerts come early.
− The app needs keys to clear two caches, and an outage at either one delays a take-down there.
− A page that goes offline and returns has all its photo copies made again, one job at a time.
− A visitor who has just seen a photo can still have it in their browser for up to an hour.

## Revisit when

- More than 1 in 10 renewals in a month wait longer than 2 working days.
- More than 1 in 10 applications lose a certificate at 30 days before they are decided.
- More than 1 in 100 take-downs in a month need longer than 15 minutes.

Design-Opus5.6-agent
