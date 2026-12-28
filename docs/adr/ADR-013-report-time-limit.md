# ADR-013: A report has 72 hours to be settled before what it names is hidden

Status:   Proposed (Accepted when this file merges)
Door:     two-way
Deciders: the owner

Changes one point of ADR-009, listed in `README-adr.md`. Everything else in it stands.

## Context

Under ADR-009, a report that is not about a photo of a child starts a 12-hour timer. If no platform admin settles it in that time, what was reported is hidden. A report made in the evening can run out before anyone has started work, and a good page is then hidden with nobody having looked at it.

## Options considered

1. Keep 12 hours.
   + What is wrong is hidden soonest.  − A page can be hidden overnight without anyone reading the report.
2. The end of the next working day.
   + Someone has always had working hours to look.  − The limit changes with the day, so it is harder to state and to test.
3. **72 hours** (chosen).
   + One number, the same every day, that covers a weekend and gives the center time to answer.  − What is wrong can stay public for up to three days if nobody acts.

## Decision

- The timer in ADR-009 is 72 hours in place of 12. It counts every hour, weekends and holidays included, from the moment the report is received.
- A platform admin is still alerted at once, and can hide what was reported at any time before the timer ends.
- A report that a photo shows a child still hides that photo at once.

## Consequences

+ A center has time to explain before anything is hidden.
+ Fewer pages are hidden only because nobody was at work.
− What is wrong can stay public longer, so the alert has to be read every day, weekends included.

## Revisit when

- More than 1 in 10 reports in a month run the full 72 hours with no decision.
- Content that a platform admin later hides had been public for more than 24 hours after its report, 3 times in a month.

Design-Opus5.6-agent
