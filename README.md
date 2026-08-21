# zao-claude-kit

What three months of running a real organisation on Claude Code taught us,
as files you can drop into your own repo: the rules that stopped recurring
failures, a settings template with the irreversible operations denied, a
verify tool that answers "what is actually true on disk" faster than a guess,
and four patterns written up as one page each.

Extracted from The ZAO (a music and technology community run largely by
agents), generalised, and stripped of anything specific to us.

## What is here

```
.claude/
  rules/                    12 rules, each born from a failure we hit and do not want again
    stack/                  4 short Next.js / TypeScript conventions (optional)
  settings.template.json    permissions allow/deny + notification + commit guard hook
tools/
  verify.py                 dep / wired / flag / exists / env - the authoritative answer
  secret-guard.sh           PreToolUse hook: blocks a commit whose staged diff holds a credential
patterns/                   monorepo-as-lab, PR-only discipline, self-paced loops, doc numbering
```

## Quick Start

```bash
git clone https://github.com/bettercallzaal/zao-claude-kit.git
cd zao-claude-kit
./setup.sh /path/to/your/repo
```

See [CLAUDE.md](CLAUDE.md) for detailed commands, or read on for the manual approach.

## Install (five minutes)

1. Copy `.claude/rules/` into your repo's `.claude/rules/`. Delete any rule
   you disagree with - a rule you do not believe is a rule the agent will
   learn to ignore.
2. Copy `.claude/settings.template.json` to `.claude/settings.json`, read
   the deny list, extend the allow list for your stack.
3. Copy `tools/` and make the two files executable. Wire `secret-guard.sh`
   as the PreToolUse hook (the template already does).
4. Read `patterns/` once. They are short on purpose.

## The rules, in one line each

| Rule | The failure it prevents |
|---|---|
| secret-hygiene | credentials reaching a commit, a prompt, or a pasted log |
| pii-hygiene | third-party personal data leaving the machine it was given to |
| no-rm-rf | an agent deleting anything; deletion is a human action |
| confirm-before-claiming-absence | "X does not exist" said after a cheap search instead of a real one |
| vanishing-dependencies | a tool or artifact the work depends on that git does not hold |
| noisy-signal-guard | alerts and counts that cannot reach zero and so get ignored |
| anti-fabrication | numbers, quotes and states reported without a source |
| code-restraint | building what should not exist: the YAGNI ladder |
| workflow-discipline | many threads half-done instead of one thread finished |
| silent-failure-guard | swallowed errors and fallbacks that hide that nothing happened |
| state-claims | claims about the repo's own state made from a proxy instead of the truth |
| credit-attribution | reusing an idea without naming where it came from |

## What is deliberately not here

Our skills (research pipeline, meeting capture, newsletter, socials) - they
are wired to our private infrastructure and would not run for you. The
patterns in `patterns/` describe what they do so you can build your own.

## Licence

MIT. Credit appreciated, not required.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Each rule PR must name the failure it prevents.
