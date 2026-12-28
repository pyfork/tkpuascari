# PRD: Puascari

<!-- Design-Opus5.6-agent, 2026-12-27. Approved by the owner, 2026-12-27. Widened from preschools
     to three types of center, 2026-12-28. Narrowed for launch,
     2026-12-28 (ADR-009). Report time limit changed, 2026-12-28 (ADR-013). P-numbers (P1.01) are
     feature ids, see specs/glossary.md. -->

Puascari is a directory of preschools, tuition centers and child development centers in Selangor, starting in Petaling Jaya. All three types open together. At launch a child development center can list enrichment and early learning, not therapy. Every center can have a free page. A center can pay for a plan, one per listing, that brings it more parents and shows where they came from.

## The problem

Center owners pay for directory listings, search ads and social media ads, but cannot easily see which of these brings them parents. Apart from the biggest brands, few get much traffic from search without paying.

Parents research centers on Google and social media. Fees, ages, hours, subjects and services are hard to compare from one center to the next.

## Who has it

| Who | What they need |
|---|---|
| **Center owner** in Petaling Jaya (first; the one who pays) | A correct page they control, more parents, and proof of what brought them |
| **Parent** choosing a center, usually on a phone | Centers in their area, facts to compare, quick contact, and a shortlist |
| **Platform admin** (the people who run Puascari) | To approve every center, and later changes to its key facts, to see a log of every other change, to settle reports, and to read the targets. A superadmin manages the other platform admins, who manage the rest. Both see center staff contacts |

## Top three journeys

**1. An owner claims a free page.** The owner follows a social media post, signs up with a 6-digit code sent by email, picks a type, and fills in that type's form. They pick a brand, ask for a new one, or say they are independent. A development center picks its services, or suggests a missing one; a center that offers only therapy is turned away for now. A preschool says whether it is a kindergarten or a childcare center. Nobody lists centers for them. There are no passwords. Owners, platform admins and parents share one sign-in. Platform admins must also confirm with a passkey; parents, and owners once their center is approved, may add one for quicker sign-in. The owner confirms the center's data-protection declaration and submits. The platform admin cleans up, approves, rejects or asks for changes; the center is public only once approved, and only while the registration it needs is valid. A claim on a center that already has an owner needs the superadmin. After that, changes to the name, brand, address, company that runs it, licensing or qualifications wait for approval while the current page stays up. Other changes go live when the owner publishes, and are logged; the platform admin reads what they choose, and that never holds an update back. A new phone number or email is first confirmed through the old one. For 12 months, any version can be compared or brought back. Withdrawing the declaration takes the page down and keeps the draft. Photos show only while the center also confirms, every year, that it has photo consent; it keeps each parent's signed form and shows it when asked. We do not deal with parents about a center's photos.

**2. A parent finds and contacts a center.** The parent arrives from Google or social media on a town page, or picks a type and searches by area, center name, brand, or any mix. They narrow preschools by age, session, curriculum, facilities and fee; tuition centers by subject and level; development centers by service and age. If nothing matches, the site offers a wider area and never widens by itself. The center's page shows address, hours, what it offers and the full fee with any extra charges, and works with scripts turned off. A brand's page lists its centers by type. A tap shows the phone number, WhatsApp and email, and a second tap uses them; a center may choose to show its main phone line to everyone. Directions and the website take one tap. On a paid preschool's or tuition center's page the parent can also send a short enquiry, which never asks for a child's name or birth date. Interest in a development center can show a child's health, so for that type parents contact the center directly, with no enquiry form. Anyone can report a page. A reported photo of a child is hidden at once, and anything else after 72 hours unless a platform admin settles it. None of this needs an account. Parents can also save preschools and tuition centers into lists they name, rename and remove; they are first asked to sign in, by email and code, at the first Save. Saved development centers stay in the parent's own browser and never reach us. Other parents cannot see those lists, and a center cannot see who saved it. Views, taps and enquiries are counted as daily totals, not by person, and no ad company's code runs on the site.

**3. An owner pays and sees what works.** The owner picks a monthly or yearly plan and pays on the payment provider's page. Paid features switch on only when the provider confirms the payment. The center can appear in its town's "Featured" panel, which is marked as paid and never changes the order of the normal results. The owner sees totals of taps on each contact button, of enquiries, and of the sources that brought them; a single enquiry does not show its source. One center never sees another's figures. After cancelling, the plan runs to the end of the paid period. Then the free page stays, and anything above the free limits is kept privately, not deleted.

## How we'll know it works

| Measure | Target, in a time window | How it is read | When it is read |
|---|---|---|---|
| Owners signed up for a free page | Set, with its date, and kept privately by the owner | A query on the product's data: owner accounts with a **published** Petaling Jaya page, counted across all three types | On the target date |
| Owners on a paid plan | Set, with its date, and kept privately by the owner | A query: of a fixed, earlier group of sign-ups, the share with a plan in a paid state | On the target date |

## Not in the first version

- Native phone app: safe because every page works in a phone browser; revisit when 10 written requests are logged.
- Centers outside Selangor: safe because both targets are about Petaling Jaya, and each center's state is stored from the start; revisit when both targets are met.
- Parents' reviews, and a separate parent forum: safe because a center can add parents' words with their agreement; revisit when 10 written requests from parents are logged.

- Therapy, and centers that offer only therapy: safe because the other centers open without it, and the data already allows for it; revisit on a trigger that the owner keeps privately.

## Smallest working version

An owner in Petaling Jaya signs up, picks any of the three types, fills in the page, confirms the declaration and submits. Once the platform admin approves, it is public. A parent with the link can read the page on a phone and contact the center. The platform admin can approve centers and read the sign-up count. Nobody signs up, center owners included, until every item on the launch list is done. The owner keeps the list.

What follows, in order, is all planned; none of it is a cut.

1. **The rest of the free directory** (P1, plus saved lists): search and filters for each type, parents' saved lists straight after, town, topic and brand pages, comparing and undoing versions, photos, page views.
2. **Paid plans** (P2), as soon as possible, without waiting for all of step 1: cards first, online bank transfer (FPX) straight after. The Featured panel, a richer page, more photos, contact taps and their sources. The plan page lists only what is already built.
3. **Tracking** (P3.05 to P3.09), as soon as possible: enquiry forms, totals by source, and WhatsApp notifications. Links to a center's own Google and Meta ad accounts come later, and only where visitors can agree or refuse.
4. **Campaigns** (P3.01 to P3.04, P3.10): landing pages, offers, open days, short links, QR codes, Google search figures.
5. **Enquiry tools** (P4): the monthly report first, then the enquiry inbox, tour booking and Excel export.
6. **Larger groups** (P5): a center's own web address, center admins that the center owner manages, several centers, a higher plan, automatic follow-ups, enrolments by source.
7. **Malay site text.** The privacy notice, and the seller details on each center's page, are in Malay from launch.
8. **Running ads for centers**, once paid listings are established.

## Load

| What | At launch | In a year | Where the number came from |
|---|---|---|---|
| Users: center owners | Kept by the owner | Not known | The design load is the requests-per-second row |
| Users: parents a month | Not known | Not known | No forecast: no source. Counted from launch |
| Peak requests per second | 10 | Set later | A level to design and test for; later, the first month's traffic |
| Rows and storage per year | Not known | Not known | Depends on photos, and on centers listed (to be counted) |
| Monthly cost at this load | Not known | Not known | No source yet; stays under the cap below |

## Budgets

| Budget | Target | At what load | How it is checked |
|---|---|---|---|
| Speed (95% of requests faster than) | Page, at the server: 500 ms. Search query: 300 ms, where ADR-001 reconsiders search | 10/second | A load test before launch, then live timings |
| Uptime | 99.5% a month, about 3.6 hours down | 10/second | An outside check that opens a public page |
| Monthly cost cap | Set, and kept privately, by the owner | Launch | The providers' monthly bills |
| Accessibility | WCAG 2.2 AA across the whole site, including use by keyboard alone, visible focus and labelled fields | Any | An automated scan and a short manual check of each screen |
| Most work lost in a failure | One day, from nightly backups | Any | A practised restore from backup |
