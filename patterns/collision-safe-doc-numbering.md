# Collision-safe numbering for a research library

A numbered-doc library (`research/<topic>/NNNN-slug/README.md`) is the
cheapest durable memory a team running agents can have. The number is the
handle everyone uses in chat, commits and PRs - which is exactly why two
agents claiming the same number in the same hour is a real incident, not a
typo. It happened to us three times in one day.

The protocol that stopped it:

1. **Scan three places, take max+1**: merged directories on origin/main, open
   PR titles, and in-flight branch names. A number that lives only in a chat
   message or a status file reserves nothing.
2. **Put the number in the branch name** (`ws/research-NNNN-slug`) and push
   the branch in the same session as the claim. The branch IS the reservation;
   the next agent's scan sees it.
3. **Re-check at commit time.** Between claim and commit another lane may have
   merged. Renumber before the PR, not after - renaming a merged doc breaks
   every reference to it.
4. **Every doc carries frontmatter**: topic, type, status, last-validated,
   related-docs, and the verbatim `original-query` that spawned it, so anyone
   can re-run the research from the same seed.
5. **Sources are marked FULL / PARTIAL / FAILED** per source. A conclusion
   resting on a PARTIAL source says so next to the conclusion.
