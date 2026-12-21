# ADR-001: Build on one Go server with PostgreSQL, behind Cloudflare, with files in Spaces

Status:   Proposed (decisions taken by the owner 2026-12-21; Accepted when this file merges)
Door:     one-way (language, database, hosting); two-way (email, file storage provider)
Deciders: the owner

## Context

The product is a preschool directory for Selangor that sells per-branch subscriptions, specified in five phases. Phases 1 and 2 need public school pages that search engines and parents on phones can read with scripts turned off (P1.03, P1.12), an owner dashboard with long forms, photo uploads, search with filters, and paid plans in Malaysian ringgit. The data is relational (organisation, branch, revision, subscription), and several writes must be race-safe (photo slots, founding offer). Malaysia's Personal Data Protection Act 2010 (PDPA) applies. The money model leaves little for infrastructure, so the product runs on the owner's existing shared server. The owner maintains a second product planned on Go and PostgreSQL. If this choice is wrong, public pages fail SEO or the shared server runs out of memory.

## Options considered

1. **Go server rendering HTML, PostgreSQL, one shared server** (chosen).
   + Pages work without scripts by default; one language across the owner's products; one data store.  − Dashboard interactions are server round trips.
2. Go JSON API with a React single-page app. − Public pages would need a second renderer to work without scripts.
3. Astro for public pages with a Go back end. − Two front-end toolchains; meets no need option 1 leaves open.
4. Python with Django. − A second back-end language for the owner to maintain.
5. Paddle for payments. − No FPX, no MYR, invoices only in USD, EUR or GBP.

## Decision

- **Server:** Go with chi; every page rendered by `html/template`; HTMX where it helps; no single-page app; one binary, built off the server, run as one service. Kit stack files: `go-chi.md` and `htmx.md`.
- **Data:** PostgreSQL with its own database and login (never the superuser); goose migrations in plain SQL; pgx and sqlc. A `jobs` table claimed with `FOR UPDATE SKIP LOCKED` runs background work and the outbox inside the same binary. Search is PostgreSQL only, with `pg_trgm`.
- **Hosting:** the owner's existing shared Lightsail server (measured 2026-12-21: 2 CPUs, 1.9 GB RAM of which 1.2 GB available, 49 GB disk free, PostgreSQL 18.7, Ubuntu 24.04). Memory is the first limit: the app sets `GOMEMLIMIT` and a small connection pool, and image work runs one job at a time.
- **Address and edge:** `puascari.com` and `www.puascari.com` from the start, no staging subdomain. Cloudflare in front, on the server's existing pattern: proxied DNS, a Cloudflare origin certificate on nginx, and nginx refusing any request that does not come through Cloudflare.
- **Search engines off until launch:** nginx sends `X-Robots-Tag: noindex, nofollow` on every response until launch day, when that one line is removed. No `robots.txt` block and no password wall. Sitemap, canonicals and page metadata are still built in their phases.
- **Site by host:** one middleware resolves the site from the `Host` header; templates never hard-code the host. Custom school domains are Phase 5.
- **Files and images:** DigitalOcean Spaces in **SGP1 (Singapore)**. Originals stay in a private bucket. Resized copies with metadata stripped go to a public bucket served through the Spaces CDN. The database stores object keys, not URLs. SGP1 is the nearest Spaces region to Selangor, and it keeps the files in the same country as the server. PDPA s.129 (transfers outside Malaysia) then has one destination to assess, not two.
- **Payments:** Stripe hosted Checkout. Cards in MYR on auto-renew first; FPX next, as subscriptions billed by invoice (`send_invoice`), because FPX cannot auto-renew on Stripe. Access is granted only from verified webhook events, deduplicated by event ID.
- **Email:** Amazon SES in ap-southeast-1 (Singapore) over SMTP, sent by the standard library through the outbox, for sign-in, claim and billing mail. WhatsApp is decided at Phase 3.
- **Interface text:** every template string lives in one YAML message file per language (`messages/en.yaml` first, `messages/ms.yaml` with the same keys later), each entry with a note on where it appears, read once at start-up by `go.yaml.in/yaml/v3`. That is the YAML organisation's maintained continuation of the archived `gopkg.in/yaml.v3`, with a frozen API and security fixes. The standard library has no YAML reader, so this is the one added dependency. School-typed content is not in these files. The privacy notice is in English and Malay at launch.
- **Law:** PDPA. What the build owes it is tracked outside this file and enters each feature's plan.
- **Shared with the owner's other Go product:** back-end tools and deploy shape only; no shared code until something is written twice.
- **CI parity:** `.github/guard-data/runtime.txt` records `OS=ubuntu 24.04` and `RUNTIME=go <version>`, with the version fixed at the walking skeleton. `GUARD_TEST_COMMAND` becomes `bash scripts/build.sh && bash scripts/check-lock.sh && go test -race ./...` once tests exist.

## Consequences

+ One program, one database and one restore test cover the whole product. Search, the job queue and the outbox need no extra service.
+ Pages work with scripts off, so P1.03's acceptance test is a plain HTTP test.
+ Stripe owns renewals, invoices and card updates. The app keeps only entitlements and a webhook handler.
− The server is shared and has 1.2 GB available. Memory has to be watched from the first deploy.
− Data sits in Singapore (server, files, email). Whether that is an allowed transfer under PDPA s.129 is **unverified**, and goes to a local reviewer before parent data is collected (Phase 3).
− FPX payers pay each renewal by invoice, so more of them lapse. Reminder mail is needed.
− Two caches sit in front of images (Cloudflare and the Spaces CDN). Purging after a photo changes uses new object keys, not cache purges.
− Unverified, to confirm before Phase 2: card subscriptions in MYR on a Stripe Malaysia account; that the server is in Singapore (its address suggests so, but nobody has checked).

## Revisit when

- The server's available memory falls below 300 MB at peak, or swap is used for more than a day: move PostgreSQL or the app to its own server.
- A search query's p95 time passes 300 ms at real data volume: consider a search index.
- The local reviewer finds Singapore hosting is not an allowed transfer: move the server, files and email to hosting in Malaysia (a new ADR; no Malaysian Spaces region is known, unverified).
- Phase 5 starts: decide TLS for custom school domains.

Design-Opus5.5-agent
