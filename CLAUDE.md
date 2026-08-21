# zao-claude-kit

**Version:** 1.0.0 | **Type:** Rules + Templates + Tools Kit | **No port** (not an app)

## What

Three months of operating a real organisation (The ZAO) on Claude Code extracted as drop-in files. Twelve rules born from failures we hit and do not want again, a settings template with irreversible operations denied, a verify tool that answers "what is actually true on disk", and four workflow patterns.

## Quick Start

```bash
./setup.sh                       # Copy .claude/, tools/, patterns into your repo
python3 tools/verify.py env      # Check toolchain state before trusting tool output
```

## Commands

```bash
# Run verification tools (ask the authoritative source, not a proxy)
python3 tools/verify.py dep express      # what version is actually installed
python3 tools/verify.py wired auth       # what actually imports this module
python3 tools/verify.py flag FEATURE_X   # what value does the code accept
python3 tools/verify.py exists dashboard # what already covers this before building
python3 tools/verify.py env              # is the toolchain even installed

# Before each commit, this hook runs automatically
tools/secret-guard.sh                    # (wired as PreToolUse hook in settings)
```

## Architecture

This kit is pure documentation and tools - no application code.

```
.claude/
  rules/              12 rules born from real failures
    stack/            (optional) 4 Next.js / TypeScript conventions
  settings.template.json  permissions: allow/deny lists + PreToolUse hook
tools/
  verify.py           answer state questions from the filesystem (5 subcommands)
  secret-guard.sh     PreToolUse hook: blocks commits with credentials
patterns/
  monorepo-as-lab.md
  pr-only-discipline.md
  self-paced-loops.md
  collision-safe-doc-numbering.md
```

## Key Files

```
tools/verify.py                  Answers "what is actually true on disk" (not a guess)
tools/secret-guard.sh            Blocks commits when staged diff has credentials
.claude/settings.template.json   Copy to .claude/settings.json - permission matrix
.claude/rules/*.md               12 rules: one copy into your repo's .claude/rules/
patterns/*.md                    Workflow patterns: read once, reference later
```

## Installation Steps

1. Run `./setup.sh` from your target repo (copies .claude/, tools/, patterns/).
2. Edit `.claude/settings.json` - extend the allow list for your stack.
3. Delete any rule you disagree with - a rule you don't believe, the agent will learn to ignore.
4. Read `patterns/` once - they are short on purpose.

## The Four Patterns

- **monorepo-as-lab**: structure a repo as a learning spiral, not a build artifact
- **pr-only-discipline**: one thread to finish, not many threads half-done
- **self-paced-loops**: workflows that run at human speed without blocking
- **collision-safe-doc-numbering**: numbering scheme that never causes merge conflicts

## The Twelve Rules

Each rule is one page. They prevent: secret leaks, PII loss, accidental deletion, false absence claims, vanishing dependencies, useless alerts, fabricated numbers, overbuilding, context switching, silent failures, proxy claims, and uncredited reuse.

## Configuration

No environment variables. Settings live in `.claude/settings.json`:
- `permissions.allow`: the read/verify/PR path - extend per stack
- `permissions.deny`: irreversible operations - never shorten this list
- `hooks.PreToolUse`: wires secret-guard.sh to block risky commits

## Using with Claude Code

Drop this kit into your repo:

```bash
./setup.sh
claude   # Claude Code reads .claude/rules automatically
```

Then: read patterns/, use verify.py before claiming repo state, wire secret-guard.sh into your workflow. Every rule is optional (delete ones you disagree with), but every rule exists because something broke.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Each rule PR must name the failure it prevents.
