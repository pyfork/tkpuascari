# ADR-003: Passkeys: required for operators, offered to schools and parents

Status:   Proposed (Accepted when this file merges)
Door:     two-way (it can be tightened or replaced without touching other accounts)
Deciders: the owner

## Context

Two operator roles run the platform. One superadmin alone manages admin users; admins manage everything else. Both can see school staff's contact details and decide who controls a school's page. Everyone signs in with an emailed code (ADR-002). For operators, control of a mailbox should not be enough by itself. The owner also wants passkeys for parents, and for school owners once an operator has approved their school.

A passkey is a sign-in key held by a phone, a computer or a password manager, and unlocked with a fingerprint, face or PIN. It answers only the real site.

## Options considered

For operators:

1. The emailed code alone.
   + Nothing to build.  − Operator access is only as strong as each operator's mailbox.
2. The emailed code, then a 6-digit code from an authenticator app.
   + Works with scripts off.  − Nothing ties the code to the real site, and the server must store a readable secret for each operator.
3. **The emailed code, then a passkey** (chosen).
   + [Resists phishing](https://cheatsheetseries.owasp.org/cheatsheets/Multifactor_Authentication_Cheat_Sheet.html#passkeys), takes one touch, and the server stores only a public key.  − One new library, and a lost device needs a recovery path.
4. A passkey in place of the code.
   + One step fewer.  − One thing to lose, and one check in place of two.

For school owners and parents:

5. The emailed code only.
   + Nothing to build.  − Every sign-in waits for an email.
6. A passkey required.
   + Strongest.  − Someone who cannot set one up cannot use the site.
7. **A passkey offered, with the emailed code always there** (chosen).
   + Signs in with one touch, and works while email is down.  − The account is still only as safe as the mailbox, because the code still opens it.

## Decision

**Operators: required**
- Every operator page and action needs a normal session (ADR-002) **and** a passkey check in that session. The check must be less than 12 hours old, and the last operator action less than 1 hour ago. After that the operator confirms with the passkey again, without a new code.
- The server requires the passkey to verify the person (fingerprint, face or PIN), not only that a device was touched.
- An operator's first passkey needs a one-time setup code, valid for 24 hours, that the superadmin hands over by some way other than email. The superadmin's own setup code comes from a command run on the server.
- The page asks each operator to add a second passkey on another device. An operator who loses all of them gets a new setup code the same way, which removes the old passkeys. There are no backup codes and no recovery by email.
- There is exactly one superadmin. The database refuses a second, and the app refuses to remove the last. Handing the role over is a command run on the server.
- Only the superadmin can list, add, change or remove admins, or approve a claim on a school that already has an owner. An admin can ask for that approval. The server enforces it. A removed admin loses access at the next request.
- Every sign-in to operator pages, passkey change and role change is recorded with who, what and when.
- Library: [`go-webauthn/webauthn`](https://github.com/go-webauthn/webauthn) (BSD-3-Clause), used only inside the sign-in module. Only the passkey step needs scripts. Signing in by code works without them.

**School owners and parents: offered**
- The first sign-in is always by emailed code. After that, a parent may add a passkey at any time. A school owner may add one once an operator has approved their school.
- A passkey then signs them in without a code. The emailed code keeps working, and is the way back in after losing a device.
- Adding or removing a passkey needs a code or passkey check in the last 15 minutes, and the person is told by email.
- A passkey added this way never counts as the operator check, even for the same person.

## Consequences

+ An operator's email account alone does not open the operator pages.
+ An operator with a live session can keep working while email is down.
− The library is still version 0, so an update may break its API. Keeping it inside one module limits the work.
− Passkeys belong to the site's domain name. Changing the domain means everyone sets theirs up again.
− If the superadmin loses every passkey, someone with server access must run the recovery command.

## Revisit when

- There are more than 10 operators: consider roles beyond these two.
- The library has had no release for 12 months, or has an unfixed security advisory for more than 30 days.
- A school asks in writing for passkeys to be required for its own staff.

Design-Opus5.6-agent
