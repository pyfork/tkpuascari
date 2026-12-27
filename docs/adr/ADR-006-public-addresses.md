# ADR-006: A school's address is its name, never its town, and is never reused

Status:   Proposed (Accepted when this file merges)
Door:     one-way (once search engines and printed material hold an address)
Deciders: the owner

## Context

Parents arrive from search engines, social media, messages and, later, printed codes. Each of those keeps an address for years. Schools get renamed, move and close. If addresses break or change hands, a parent lands on nothing, or on the wrong school.

## Options considered

1. **`/preschool/{school-name}`** (chosen).
   + Short, readable, and unchanged when a school moves.  − Two schools with the same name need something added.
2. `/preschool/selangor/{town}/{school-name}`.
   + Shows where the school is.  − Breaks when a school moves or a town boundary is corrected, and school names share a level with curriculum names.
3. `/preschool/{number}-{school-name}`.
   + Never clashes, and renaming is free.  − Longer and harder to read out. [Google advises readable words over long ID numbers](https://developers.google.com/search/docs/crawling-indexing/url-structure).

## Decision

**The addresses**

| Page | Address |
|---|---|
| A school | `/preschool/{school}` |
| The state | `/preschool/selangor` |
| A town | `/preschool/selangor/{town}` |
| A curriculum in a town | `/preschool/selangor/{town}/{curriculum}` |
| Search with filters | `/search?...` |

- The one true host is `puascari.com`. `www` redirects to it.
- Addresses are lower-case words joined by hyphens, with no slash at the end. Any other spelling redirects in one step.
- The school part is made from its name when an operator lists the school or approves its claim. Accents are dropped. If the name leaves no Latin letters, the operator types the address. If it is taken, the town is added, then a number. Every Malaysian state's name and the site's own words are reserved, so a school can never hold them.
- Every page states its own true address (canonical). The sitemap lists only published schools, towns that have schools, and town-and-curriculum pages an operator has reviewed. Search results with filters are marked `noindex` and are not listed.
- Malay pages, when they come, live under `/ms/`; English stays as it is. [Google recommends a separate address for each language](https://developers.google.com/search/docs/specialty/international/managing-multi-regional-sites).
- Signed-in pages live outside `/preschool/` and `/search`. The level below a school's address is kept free for its later campaign pages.

**When something changes**

| What happens | What the address does |
|---|---|
| The school is renamed | Nothing. Changing the address is a separate, deliberate step |
| The address is changed | The old one redirects for good (301), straight to the newest, never through a chain |
| The school moves | Its address stays; it appears under its new town |
| It is not published now, including after its owner gives it up | "Not found" (404) |
| It closes, or is removed | "No longer listed" (410), with a link to the town pages. The page does not say why or name the school. Gone from search and the sitemap at once |
| It opens again | The same address works again |
| Two listings are the same school | An operator points the spare address at the one kept |

- An address, current or old, belongs to one branch for good. No other school can ever take it, even after a closure. The database enforces this. The only exception is two listings of the same school, as above.
- Redirects carry a one-day cache life, so going back to an earlier address does not trap a browser in a loop.

## Consequences

+ Links, shares and printed codes keep working through renames and moves.
+ Search engines see one address per page. [Google asks for redirects to stay at least a year](https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes); these stay for good.
− A common name goes to the first school that is listed. Later ones carry their town.
− If a school with its town in the address moves, the address is out of date until someone changes it.
− Every old address is kept and checked for ever.
− A parent on a closed school's page is not told that it closed.

## Revisit when

- More than 1 in 5 new schools needs a number added to its address.
- The directory opens to a second state, or to places that are not preschools.
- The first school asks for its page on its own domain: decide then which address is the true one.

Design-Opus5.6-agent
