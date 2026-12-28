# ADR-010: Sign-in links after five codes, accounts that can be locked, and one owner for each center

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Changes points of ADR-002, ADR-003, ADR-004 and ADR-009, listed in `README-adr.md`. Everything else in them stands.

## Context

ADR-002 settles sign-in, ADR-003 the platform admins' second check, ADR-004 who controls a center, and ADR-009 how a phone number or email changes. Some points are still open: what happens when someone has asked for several codes, how platform admins help a person who has lost control of an account, which actions need a new check, what a claim is decided on, and which contacts count. If these are wrong, a person cannot get back into their account, or a center's page is run by someone who should not run it.

## Options considered

**After several codes**
1. Send no more until time has passed, as in ADR-002.
   + Nothing to build.  − A person whose codes keep failing can only wait.
2. **Send a sign-in link that works only in the browser that asked** (chosen).
   + Nothing to type, and the person can go on at once.  − The link must be opened in that same browser.
3. Send a link that works on any device.
   + Easiest to open.  − It signs in whichever device opens the email, which is why ADR-002 ruled links out.

**Helping someone who has lost control of an account**
4. Leave it to the person: "sign out everywhere", or a new account.
   + No work for platform admins.  − It needs a working sign-in, and a new account does not hold the center.
5. **A platform admin can lock an account, and unlock it once the person is confirmed** (chosen).
   + Works when the person cannot sign in.  − Platform admins must check who is asking.

**Who controls a center**
6. One or more owners, as in ADR-004.
   + Partners can share it.  − Two owners can disagree, and a second owner can be added with no approval.
7. **Exactly one center owner; everyone else is a center admin** (chosen).
   + It is always clear who decides.  − Partners must choose one of them.

**How a center is handed over**
8. A platform admin approves it, as in ADR-004.
   + A second person looks at it.  − The center waits, for a choice that is its owner's to make.
9. **The center owner confirms it with a passkey** (chosen).
   + Done in minutes, by the person who decides.  − The owner needs a passkey, set up some days before.

## Decision

**Codes, then a link** (changes ADR-002)
- A code still ends after five wrong tries. One address can be sent 5 codes in any 2 hours, in place of 5 an hour. The next request sends a sign-in link instead, and the page then shows no code box.
- Links go on until a sign-in succeeds or a set time has passed, kept with the figures named below.
- Codes and links count together toward ADR-002's daily ceilings, which stay as they are. A successful sign-in does not reset them.
- A remembered browser still has its own count, for codes and links alike.
- The page switches in the same way, with the same words, whether or not the address has an account.
- The link works only in the browser that asked for it, once, for 10 minutes, and ends when a newer code or link is made. Opening it shows a page with one button; only pressing the button signs the person in. The first sign-in makes the account, as with a code.
- Opened anywhere else, it signs nobody in, is not used up, and says to open it in the browser that asked.
- The link holds a random value of at least 128 bits. It is made, sent and stored as ADR-002 says for codes: only a keyed hash is kept, and the value never appears in logs. Its page does not pass its own address to any other site.
- Wrong codes are also counted across the whole site. At set levels every platform admin is alerted. At a higher one, 6-digit codes stop and browsers that are not remembered get a link; codes come back by themselves when the count falls. The figures are kept outside this repository.
- Wherever ADR-002, ADR-003 or this file asks for a code, a sign-in link counts as well.

**Locking an account**
- A platform admin can lock the account of a center owner, a center admin or a parent. Only the superadmin can lock an admin's. The superadmin's own cannot be locked from the site.
- Locking ends every session, forgets every remembered browser, cancels any contact change still waiting to be confirmed, and stops codes, links and passkeys for that account. The sign-in page's words do not change.
- The center's page stays as it is, and its other members keep their access. Nothing is deleted.
- The person is told by email, at the current address and at every earlier one still held.
- An account stays locked until a platform admin unlocks it, having confirmed the person:
  - a center owner, by the same proof as a claim (below);
  - a center admin, by the center owner, if the owner's account is not locked and its email has not changed in the last 30 days; otherwise by the same proof as a claim;
  - a parent, by a code sent to one address only: the current email if it had not changed in the 30 days before the lock, otherwise the oldest earlier one still held;
  - an admin, by the superadmin.
- The person confirmed says which email the account will use from then on. It takes effect, and the account opens, only after a code sent to it is entered. Unlocking removes the account's passkeys, and the person can add new ones.
- When an email changes, the earlier one is held until 30 days have passed with no further change, so after several changes all of them are held. While an account is locked, none is deleted. They are used only for the rules in this file.
- Every lock and unlock is recorded with who, what, when and why.

**Platform admins** (changes ADR-002 and ADR-003)
- These actions need a passkey check made for that one action, every time, however recent the last check:
  - adding or removing an admin;
  - approving a claim on a center that has an owner, or giving such a center back;
  - erasing;
  - removing a listing;
  - locking or unlocking an account.
- An admin's email is changed only by the superadmin; the superadmin's only by a command run on the server. The passkeys that open the platform admin pages are added and removed only there. The ordinary account page refuses all of these.

**One center owner** (changes ADR-004)
- A claimed listing has exactly one center owner, and the database refuses a second. Every other member is a center admin.
- The owner changes only through a claim or a handover, each decided as below. No other action gives anyone the owner role.
- Only the center owner can add, change or remove center admins, ask for a changed contact, or hand over or give up the center. The server enforces it.
- Adding or changing a center admin, and asking for a changed contact, join ADR-002's list of actions that need a code or passkey check in the last 15 minutes.

**Handing over a center** (changes ADR-002, ADR-003 and ADR-004)
- The center owner picks one of the listing's center admins, who must have signed in before, and changes their type to owner. Nothing changes yet. No platform admin approves it, and the new owner has no separate step to accept.
- The center owner is sent an email with a link. It opens the confirm page, only for that owner, signed in. Opening it confirms nothing. The link lasts 24 hours.
- The confirm page names the center, the present owner and the new one. The handover happens when the owner confirms with a passkey check made for that one action. A code or a sign-in link does not count.
- The passkey must have been on the account for at least 7 days. An owner who has none adds one, and can hand over 7 days later. Passkeys stay optional for everything else a center owner does.
- In one transaction the new person becomes the center owner and the earlier one a center admin, whom the new owner can remove. Both are told by email.
- A listing has at most one handover waiting. The owner can cancel it, and locking either account, or removing the new person from the listing, cancels it too.
- When a plan has no free seat, the owner can still add one person to receive the center. That extra place lasts 30 days from the day they are added, handed over or not. If there is still no free seat then, the center admin who holds it, who after a handover is the earlier owner, loses access.
- The page, draft, versions, records and plan stay with the listing.
- The confirm page asks whether the business behind the center is changing too. If it is, the new owner has 30 days to send the new registration and license and to make both declarations again; otherwise the page goes offline until that is done. A platform admin verifies them as a change to a reviewed field (ADR-004), and ADR-004's rule for the plan applies once they are approved.
- Whatever the answer, the new owner adds their own details to the business record (ADR-009), without seeing the earlier owner's, and cannot publish until they have.
- Every handover is recorded: who started it, who confirmed it, to whom, when, and the answer about the business.

**Claims** (changes ADR-003 and ADR-004)
- Every claim rests on two documents: the center's business registration, and its license from the authority for that kind of center.
- The person claiming must be named on the business registration, or bring a letter signed by someone who is.
- A platform admin verifies them first. If they are not in order, the claim is refused, and the present owner is not asked.
- If the center has no owner, the platform admin then approves the claim.
- If it has one, the present owner is asked to approve, by email, at their current address and at every earlier one still held. The email only opens a page for that owner, signed in.
  - The owner sees the name of the person claiming, the name of the business on the registration, and what approving will do: the page stays online, the plan ends with the paid period, earlier enquiries close, and their own access ends. They do not see the person's email, phone, documents or identity number. The person is told this before sending the claim.
  - The owner's approval needs a code or passkey check in the last 15 minutes. It completes the claim, with no further approval.
  - If the owner refuses, or answers but has not decided 3 days after the first email, nothing changes by itself. The superadmin decides on the documents, with a written reason.
  - If the owner cannot be reached, the superadmin may approve the claim 3 days after the first email. That needs no answer to the email, and none to calls on at least two different days to a published number that has been live for 30 days or more. Each attempt is recorded.
  - If the owner's account is locked, the superadmin decides, as after a refusal.
  - Once the owner has been asked, no handover of that center can be confirmed until the claim is settled.
- A claim the present owner approves keeps the center running:
  - The page stays online. The draft, versions, records and center admins stay with the listing, and the new owner can remove the center admins. The earlier owner's membership ends.
  - The company, registration and license on the page change to the verified ones, and the documents are not asked for again.
  - The plan runs to the end of the paid period and does not renew. The new owner starts their own.
  - The new owner has 30 days to make both declarations and add their own details to the business record; otherwise the page goes offline until that is done. They cannot publish until the details are in.
- Every other approved claim has the effects ADR-004 gives it. In every case the person claiming learns only the outcome, and nothing about the present owner.
- On approval, the earlier owner and the new one are both told by email. Every decision is recorded with its reason.
- When the superadmin approves a claim on a center that has an owner, the earlier owner's draft is kept for 30 days, open to platform admins only, and then deleted. If the decision turns out to be wrong in that time, the superadmin can give the listing back with that draft. A paid plan that has ended does not come back by itself. Giving up a center still deletes its draft at once.

**Opening enquiries**
- A center's enquiries, and any export of them, open only if the person has made a code or passkey check in that session in the last 7 days. If not, the page asks for one and then goes on to where they were going.
- Enquiries belong to the business that received them. When a claim is approved, a center is given up, or a handover changes the business, earlier enquiries close to the center at once and are deleted after 30 days.

**Contacts** (changes ADR-009)
- ADR-009's rule covers every contact on a page: phone numbers, the WhatsApp number, the email and the website link. A change goes live only once it is confirmed, and every member is told.
- Adding a contact where there was none is a change. So is bringing back an old one, or accepting a platform admin's suggestion. Removing one goes live at once; one added later is confirmed through the last one that was live.
- A changed email is confirmed by a code sent to the old one. A changed phone or WhatsApp number is confirmed by a platform admin's call to the old one. A website link, or a contact added where there was none, is confirmed through the page's published email, or by a call to its published number.
- The email of the person asking, current or earlier and still held, does not count as confirmation. A platform admin then calls the published number.
- If the old contact no longer works, another published one is used in the same way. If none can be reached, a platform admin decides on the same proof as a claim.
- Contacts sent with a first submission are approved with it, and need no confirmation of their own. A platform admin can bring back an earlier contact when unlocking an account.

## Consequences

+ Someone whose codes keep failing can still sign in, and someone who has lost their account has a way back.
+ Every change of who controls a center is confirmed by a person and recorded.
+ A center can be handed over without waiting for a platform admin.
− The link must be opened in the browser that asked. A mail app that opens links in its own window, or email read on another device, means copying the link across.
− A claim on a center that has an owner can wait 3 days or more for an answer.
− Platform admins make calls, check papers for unlocks, and touch their passkey more often.
− A changed phone number waits for a platform admin's call.
− Center staff who stay signed in are asked for a code once a week to read enquiries.
− A business with several partners must name one of them as center owner.
− An owner without a passkey waits 7 days to hand over, and a passkey needs a browser with scripts on.
− An earlier owner's draft and earlier emails are kept for a time, so an erasure must reach both.

## Revisit when

- More than 1 in 20 people who are sent a link do not sign in within 10 minutes.
- Platform admins make more than 10 confirmation calls in a week: consider confirming by a message sent automatically.
- More than 1 in 10 centers ask for a second owner.

Design-Opus5.6-agent
