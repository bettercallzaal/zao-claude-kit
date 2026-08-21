# Monorepo as lab: graduate, then delete from the lab

One repo is the lab. New ideas start there as a folder, with the whole team's
rules, hooks and agents already around them. When a folder earns its own life
(own deploy target, own contributors, own release cadence) it graduates to its
own repo - and is then DELETED from the lab in the same PR, so there is exactly
one copy of any living code.

Why: two copies drift within a week, and the agent will edit whichever one it
finds first. A lab that keeps graduated code is a lab full of stale forks.

Rules that make it work:
- The lab's README lists every graduated project with its new home and the
  PR that moved it. The history stays searchable; the code does not stay.
- Numbered research docs live in the lab forever - they are the memory, the
  code is not.
- A graduated repo takes the lab's `.claude/rules/` with it on day one.
