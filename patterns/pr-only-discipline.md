# PR-only, never main - and verify before "done"

Agents do not push to main. Ever. Every change is a branch and a PR, even a
one-line fix, even at 3am, even when the agent is sure. The deny list in
`.claude/settings.template.json` makes `git push origin main` and every
force/reset variant a permission error, not a judgement call.

Why: an agent that can push to main will eventually push to main the one time
it was wrong, and nobody was watching. A PR is a pause a human can use.

"Done" means verified, not finished:
- Tests run and their output is in the PR, including failures.
- Anything the agent claims exists, it checked on disk or with a tool, not in
  its own earlier message (`confirm-before-claiming-absence.md`,
  `state-claims.md`).
- The PR body says what was NOT done. A partial PR that says so is fine; a
  partial PR that reads as complete is how confident-wrong state spreads.
- Branch names carry the ticket or doc number, so the next agent's collision
  scan can see work in flight.
