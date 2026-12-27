# ADR-006: A center's address is its name, never its town, and is never reused

Status:   Proposed (Accepted when this file merges)
Door:     one-way (once search engines and printed material hold an address)
Deciders: the owner

## Context

Parents arrive from search engines, social media, messages and, later, printed codes. Each of those keeps an address for years. Centers get renamed, move, change brand or operator, and close. If addresses break or change hands, a parent lands on nothing, or on the wrong center.

## Options considered

1. **`/{type}/{center-name}`, such as `/preschool/{center-name}`** (chosen).
   + Short, readable, and unchanged when a center moves.  − Two centers of one type with the same name need something added.
2. `/preschool/selangor/{town}/{center-name}`.
   + Shows where the center is.  − Breaks when a center moves or a town boundary is corrected, and center names share a level with curriculum names.
3. `/center/{center-name}`, the same for every type.
   + Would survive a change of type.  − Says less to a parent, and a preschool and a tuition center run under one name would clash. A type never changes (ADR-004).
4. `/preschool/{number}-{center-name}`.
   + Never clashes, and renaming is free.  − Longer and harder to read out. [Google advises readable words over long ID numbers](https://developers.google.com/search/docs/crawling-indexing/url-structure).

## Decision

**The addresses**

| Page | Address |
|---|---|
| A preschool | `/preschool/{center}` |
| A tuition center | `/tuition/{center}` |
| A child development center | `/child-development/{center}` |
| The state, for one type | `/{type}/selangor` |
| A town, for one type | `/{type}/selangor/{town}` |
| A topic in a town: a curriculum, subject or service | `/{type}/selangor/{town}/{topic}` |
| A brand | `/brand/{brand}` |
| Search with filters | `/search?...` |

- The one true host is `puascari.com`. `www` redirects to it.
- Addresses are lower-case words joined by hyphens, with no slash at the end. Any other spelling redirects in one step.
- The center part is made from its name when an operator first approves it. Accents are dropped. If the name leaves no Latin letters, the operator types the address. If it is taken by another center of its type, the town is added, then a number. Every Malaysian state's name and the site's own words are reserved, so a center can never hold them.
- Every page states its own true address (canonical). The sitemap lists only published centers, brands and towns that have them, and town-and-topic pages an operator has reviewed. Search results with filters are marked `noindex` and are not listed.
- Malay pages, when they come, live under `/ms/`; English stays as it is. [Google recommends a separate address for each language](https://developers.google.com/search/docs/specialty/international/managing-multi-regional-sites).
- A search keeps its type, text, area, brand and filters in its address. It never holds a parent's position: "Near me" finds the nearest area and searches that, and the position is not stored.
- Signed-in pages live outside the type prefixes, `/brand/` and `/search`. The level below a center's address is kept free for its later campaign pages.

**When something changes**

| What happens | What the address does |
|---|---|
| The center is renamed | Nothing. Changing the address is a separate, deliberate step |
| The address is changed | The old one redirects for good (301), straight to the newest, never through a chain |
| The center moves | Its address stays; it appears under its new town |
| Its brand or company changes | Nothing |
| Its brand is merged into another | The brand's old address redirects to the one kept. The center's stays |
| It is not published now, or is suspended, including after its owner gives it up | "Not found" (404) |
| It closes, or is removed | "No longer listed" (410), with a link to the town pages. The page does not say why or name the center. Gone from search and the sitemap at once |
| It opens again | The same address works again |
| Two listings are the same center, or one was made with the wrong type | An operator points the spare address at the one kept |

- An address, current or old, belongs to one listing for good. No other center can ever take it, even after a closure. The database enforces this. The only exception is the last row above.
- Redirects carry a one-day cache life, so going back to an earlier address does not trap a browser in a loop.

## Consequences

+ Links, shares and printed codes keep working through renames and moves.
+ Search engines see one address per page. [Google asks for redirects to stay at least a year](https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes); these stay for good.
− A common name goes to the first center that is listed. Later ones carry their town.
− If a center with its town in the address moves, the address is out of date until someone changes it.
− Every old address is kept and checked for ever.
− A parent on a closed center's page is not told that it closed.

## Revisit when

- More than 1 in 5 new centers needs a number added to its address.
- The directory opens to a second state, or to a fourth type of center.
- The first center asks for its page on its own domain: decide then which address is the true one.

Design-Opus5.6-agent
