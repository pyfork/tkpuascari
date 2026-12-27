# PRD: Puascari

<!-- Design-Opus5.6-agent, 2026-12-27. Approved by the owner, 2026-12-27. P-numbers (P1.01) are
     feature ids, see specs/glossary.md. -->

Puascari is a directory of preschools in Selangor, starting in Petaling Jaya. Every school can have a free page. A school can pay for a plan, one per branch, that brings it more parents and shows where they came from.

## The problem

Preschool owners pay for directory listings, search ads and social media ads, but cannot easily see which of these brings them parents. Apart from the biggest brands, few get much traffic from search without paying.

Parents research preschools on Google and social media. Fees, ages, hours and programmes are hard to compare from one school to the next.

## Who has it

| Who | What they need |
|---|---|
| **School owner** in Petaling Jaya (first; the one who pays) | A correct page they control, more parents, and proof of what brought them |
| **Parent** choosing a preschool, usually on a phone | Schools in their town, facts to compare, quick contact, and a shortlist |
| **Operator** (the people who run Puascari) | To approve every school and read the targets. A superadmin manages the admins; admins manage the rest. Both see school staff contacts |

## Top three journeys

**1. An owner claims a free page.** The owner follows a social media post, signs up with a 6-digit code sent by email, and adds their school. Nobody lists schools for them. There are no passwords. Owners, admins and parents share one sign-in. Admins must also confirm with a passkey; parents, and owners once their school is approved, may add one for quicker sign-in. The operator approves every school; until then its owner cannot publish. A claim on a school that already has an owner needs the superadmin. The owner fills in a draft, confirms the school's data-protection declaration and publishes. Withdrawing the declaration takes the school's version down and keeps the draft. Photos show only while the school also confirms it has photo consent.

**2. A parent finds and contacts a school.** The parent arrives from Google or social media on a town page, or searches by town, then narrows by age, session, curriculum, facilities and fee. The school's page shows address, hours, programmes and fees, and works with scripts turned off. One tap phones, opens WhatsApp, gives directions or opens the school's website. On a paid school's page the parent can also send a short enquiry, which never asks for a child's name or birth date. None of this needs an account. Parents can also save schools into lists they name, rename and remove; they are first asked to sign in, by email and code, at the first Save. Other parents cannot see those lists, and a school cannot see who saved it. Refusing tracking blocks nothing, and no parent's name, contact details or message goes to an ad company.

**3. An owner pays and sees what works.** The owner picks a monthly or yearly plan and pays on the payment provider's page. Paid features switch on only when the provider confirms the payment. The school can appear in its town's "Featured" panel, which is marked as paid and never changes the order of the normal results. The owner sees taps on each contact button, enquiries, and the source of each; one school never sees another's figures. After cancelling, the plan runs to the end of the paid period. Then the free page stays, and anything above the free limits is kept privately, not deleted.

## How we'll know it works

| Measure | Target, in a time window | How it is read | When it is read |
|---|---|---|---|
| Owners signed up for a free page | Set, with its date, and kept privately by the owner | A query on the product's data: owner accounts that have claimed **and published** a Petaling Jaya page | On the target date |
| Owners on a paid plan | Set, with its date, and kept privately by the owner | A query: of a fixed, earlier group of sign-ups, the share with a plan in a paid state | On the target date |

## Not in the first version

- Native phone app: safe because every page works in a phone browser; revisit when 10 written requests are logged.
- Schools outside Selangor: safe because both targets are about Petaling Jaya, and each school's state is stored from the start; revisit when both targets are met.
- Parents' reviews, and a separate parent forum: safe because a school can add parents' words with their agreement; revisit when 10 written requests from parents are logged.

## Smallest working version

An owner in Petaling Jaya signs up, adds their school, and once the operator approves, fills in the page, confirms the declaration and publishes. A parent with the link can read the page on a phone and contact the school. The operator can approve schools and read the sign-up count. Nobody signs up, school owners included, until a local reviewer has checked the data-protection side.

What follows, in order, is all planned; none of it is a cut.

1. **The rest of the free directory** (P1, plus saved lists): search and filters, parents' saved lists straight after, town and curriculum pages, photos, page views.
2. **Paid plans** (P2), as soon as possible, without waiting for all of step 1: cards first, online bank transfer (FPX) straight after. The Featured panel, a richer page, more photos, contact taps and their sources. The plan page lists only what is already built.
3. **Tracking** (P3.05 to P3.09), as soon as possible: enquiry forms, the source of each enquiry, links to a school's own Google and Meta ad accounts, and WhatsApp notifications.
4. **Campaigns** (P3.01 to P3.04, P3.10): landing pages, offers, open days, short links, QR codes, Google search figures.
5. **Enquiry tools** (P4): the monthly report first, then the enquiry inbox, tour booking and Excel export.
6. **Larger schools** (P5): a school's own web address, staff logins, several branches, a higher plan, automatic follow-ups, enrolments by source.
7. **Malay site text.** The privacy notice is in English and Malay from launch.
8. **Running ads for schools**, once paid listings are established.

## Load

| What | At launch | In a year | Where the number came from |
|---|---|---|---|
| Users: school owners | Kept by the owner | Not known | The design load is the requests-per-second row |
| Users: parents a month | Not known | Not known | No forecast: no source. Counted from launch |
| Peak requests per second | 10 | Set later | A level to design and test for; later, the first month's traffic |
| Rows and storage per year | Not known | Not known | Depends on photos, and on schools listed (to be counted) |
| Monthly cost at this load | Not known | Not known | No source yet; stays under the cap below |

## Budgets

| Budget | Target | At what load | How it is checked |
|---|---|---|---|
| Speed (95% of requests faster than) | Page, at the server: 500 ms. Search query: 300 ms, where ADR-001 reconsiders search | 10/second | A load test before launch, then live timings |
| Uptime | 99.5% a month, about 3.6 hours down | 10/second | An outside check that opens a public page |
| Monthly cost cap | Set, and kept privately, by the owner | Launch | The providers' monthly bills |
| Accessibility | WCAG 2.2 AA across the whole site, including use by keyboard alone, visible focus and labelled fields | Any | An automated scan and a short manual check of each screen |
| Most work lost in a failure | One day, from nightly backups | Any | A practised restore from backup |
