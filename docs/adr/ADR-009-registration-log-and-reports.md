# ADR-009: A page needs a valid registration, its changes are logged, and a report can hide it

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Adds to ADR-004, settles the question it left open, and adds one public action to ADR-005. Everything else in both stands.

## Context

Under ADR-004 a platform admin approves a center before it is public, and again when its name, brand, address, company or licensing changes. Other edits go live at once. That leaves four gaps: platform admins have no list of what changed, there is no fast way to hide something wrong, a page can stay up after the center's registration has ended, and nothing says how long versions are kept.

## Options considered

1. Hold every change until a platform admin approves it.
   + Nothing is public that nobody has read.  − Fees and hours go out of date while they wait, and the work grows with every center.
2. **Keep ADR-004's split, log every change, and let reports hide content** (chosen).
   + Centers keep their pages current by themselves, and the facts that decide who controls a page are still approved.  − Harmful text can be public until someone notices it.
3. Keep ADR-004 with nothing added.
   + Nothing to build.  − Platform admins would have no list of what changed, and no fast way to hide it.

## Decision

**Approval and the log**
- ADR-004's rules stand. The first publish, and later changes to its reviewed fields, need approval. This also protects a center whose account is taken over. Everything else goes live at once.
- Platform admins see one log of every change that went live, on every listing: what changed, who changed it and when. It is read from the versions ADR-004 already keeps.
- Platform admins read what they choose. Reading, or not reading, never holds an update back.
- A scan marks words in the log that a platform admin may want to read. It only marks them.

**Contacts**
- A new phone number or email is confirmed through the old one before it goes live. Every member of the listing is told.

**Registration**
- No page is public without a check of the business registration and a check of the certificate from the authority for that kind of center. A preschool says whether it is a kindergarten or a childcare center, because their authorities differ.
- The page goes offline on the day a required registration ends. The center is warned 30 days before. It returns when a platform admin records the new one.

**The business record**
- For each listing, a private record holds the details of the person or business behind it. Only platform admins can open it. It is never part of a draft, a version, the published copy or search.
- It is kept while the listing is on the site and for three years after, even if the account is deleted. The uploaded certificate is still deleted once the application is decided.

**How long versions are kept** (ADR-004 left this open)
- A version can be compared and brought back for 12 months after it stops being live. After that only platform admins can open it. It is deleted three years after it stopped being live. Erasing a block still reaches every version.

**Reports and hiding**
- Anyone can report a page or a photo, with no account. "Report a page" joins the public actions in ADR-005: it may add one report, for a listing with a published page, and nothing else. A job then acts on it.
- A report that a photo shows a child hides that photo at once. A platform admin can bring it back in one step if no child can be recognized in it. If one can, the center must first show that it holds the parent's consent.
- Any other report starts a 12-hour timer and alerts a platform admin, who asks the center to explain. If no platform admin settles it in that time, with a written reason, the content is hidden until one does.
- Only the smallest part that was reported is hidden: a photo or a block before a whole page.
- Consent for photos is between the center and the parent. We ask the center, and do not deal with parents about a gallery.
- A hide is a mark kept beside the published copy. It makes no version, and publishing does not remove it. Only a platform admin can.
- A new report does not hide again what a platform admin has restored for the same issue. Limits on misuse are kept outside this repository.
- The center is never told who reported.
- Every approval, report, hide and return is recorded with who, what and when.

## Consequences

+ Fees, hours and descriptions are never held up by us.
+ Approval works as ADR-004 already describes, so nothing there is built twice.
+ A platform admin can see everything that changed, and hide any of it.
− Text that nobody has read can be public. The scan, the log and reports are what limit that.
− Someone has to watch for reports every day.

## Revisit when

- More than 1 in 20 changes that a platform admin reads in a month has to be hidden or corrected.
- More than 1 in 4 reports in a month turn out to be false.

Design-Opus5.6-agent
