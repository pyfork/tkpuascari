# ADR-002: Sign in with an emailed 6-digit code and a session kept on the server

Status:   Proposed (Accepted when this file merges)
Door:     one-way (no passwords, accounts keyed by an id, sessions in the database); two-way (the figures)
Deciders: the owner

## Context

The owner has decided that nobody has a password. School owners, parents and operators share one sign-in: type an email, get a 6-digit code, type the code. Signing up and signing in are the same two steps. ADR-003 adds passkeys. ADR-008 says when sign-up opens to the public. This ADR settles how codes and sessions work. If it is wrong, people are locked out, or an account opens for the wrong person.

[NIST's current guidance](https://pages.nist.gov/800-63-4/sp800-63b/authenticators/#ooba) does not accept email as a way to authenticate. The owner chose it for ease of use, so this ADR does not claim to meet that standard. It borrows the standard's figures where they fit. ADR-003 adds a second check for operators.

## Options considered

1. **A code tied to the browser that asked for it, then a session row in PostgreSQL** (chosen).
   + A session can be ended at once. No new service.  − One database read for each signed-in request.
2. The same code, then a signed token in the cookie, with nothing stored.
   + No database read.  − A removed person stays signed in until the token runs out.
3. A sign-in link in the email in place of a code.
   + Nothing to type.  − It signs in the device that opens the email, which may not be the one in use. The owner's decision rules it out.
4. A hosted sign-in service.
   + Less to build.  − Another company holds every person's email, and sign-in stops when it does.

## Decision

**Codes**
- Asking for a code creates a sign-in attempt and puts its random id in a short-lived cookie. The code works only in that browser. The email itself can be read on any device.
- The code comes from a cryptographic random source. The background worker makes it just before sending, so the queued job holds the attempt's id and never the code. A retry makes a new code.
- The database keeps only a keyed hash (HMAC-SHA-256) of the attempt id and the code. The key is kept outside the database. Codes never appear in logs.
- A code lasts 10 minutes, works once, and ends when a newer one is made. Five wrong tries end it.
- The answer to "send me a code" is the same whether or not the email has an account. The account is made only when the first code is accepted.

**Limits on sending**
- One email address can be sent 5 codes an hour and 10 a day, counting requests from every browser that is not remembered. Every code handed to the email provider counts, retries included. Asking again never resets a count.
- A browser that has signed in to an account is remembered for it, and has its own allowance: also 5 an hour and 10 a day. Requests made elsewhere never use it up.
- It is recognised by a random value in its own `__Host-` cookie, set only after a correct code. The database keeps the value's hash with the account's id. The cookie holds no email or name, and never signs anyone in.
- The page's wording and its limits are the same for an address with an account, one without, and a browser that is not remembered. Only a browser that has already signed in to the account is treated differently, and it is not told so.
- All remembered browsers of one account together can cause at most 20 codes a day. So one address never gets more than 30 code emails a day in total.
- A browser is remembered for 180 days after its last sign-in there. "Sign out everywhere" and deleting the account forget them all.
- There are also limits for each network address and for the whole site; the slice plan sets those figures. A remembered browser is not held back by them. All counts live in PostgreSQL, so a restart does not clear them.

**The code box**
- It is plain HTML that works with scripts off, marked [`autocomplete="one-time-code"`](https://html.spec.whatwg.org/multipage/form-control-infrastructure.html#attr-fe-autocomplete-one-time-code) so a phone can offer to fill it in.

**When email is slow or down**
- Sign-in mail goes ahead of all other jobs. A job that has not been sent 10 minutes after the request is dropped, so an old code never arrives late.
- After 60 seconds the page offers a new code. If sending is failing, the page says so.
- A retry can leave two emails for one request, and only the newest code works. Each email shows the time its code was made, to the second, and both the email and the page say to use the latest one.
- There is no second way to receive a code. Someone who has added a passkey (ADR-003) can sign in with it. People already signed in stay signed in, and public pages never need sign-in.

**Accounts and sessions**
- An account is keyed by an id, never by the email. Emails are trimmed, lower-cased and unique.
- A session is a random value of at least 128 bits in a [`__Host-` cookie](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html) that is Secure, HttpOnly and SameSite=Lax. The database keeps only its SHA-256 hash. Each sign-in makes a new one.
- A session lasts 30 days from sign-in, [the longest NIST advises at its lowest level](https://pages.nist.gov/800-63-4/sp800-63b.html#aal1reauth). "Sign out" ends this one; "sign out everywhere" ends all of them.
- The session says who the person is. What they may do is read from the database on every request, so removing access works at the next click.
- Changing the email, handing over or giving up a school, or deleting the account needs a code or a passkey check in the last 15 minutes. A new email takes effect only after a code sent to it is entered, and the old address is told.
- Sign-in attempts are deleted after two days, ended sessions after 30.

## Consequences

+ There are no passwords to store, reset or leak, and nothing to remember.
+ Access can be taken away at once.
− Sign-in is only as strong as the person's own email account. Operators get a second check; school owners and parents do not.
− Sign-in depends on one email provider. While it is down, only people with a passkey can sign in.
− Someone who asks for a code in one browser and types it in another is refused, and must ask again.
− The limits can still make a real person wait when they sign in on a new device, or after 180 days away.
− Remembered browsers are one more cookie and table to explain in the privacy notice and to clean up.
− The hashing key is one more secret to keep. Changing it only cancels codes in flight.

## Revisit when

- In any week, fewer than 90% of people who ask for a code sign in within 10 minutes.
- Sign-in mail fails, or takes longer than 60 seconds to hand over, for more than 1% of codes in a month: consider a second sending provider.
- A school account is confirmed to have been opened by someone who should not have it: consider requiring a passkey for schools.

Design-Opus5.6-agent
