# Contributing to zao-claude-kit

## Workflow

- **PR only**: all changes via pull request. No pushing to main.
- **One thread to finish**: avoid many half-done branches. Complete one thing before starting another.

## Adding or Updating a Rule

Each rule PR must name the failure it prevents. Include in the PR description:

```markdown
## Failure this prevents
[Describe the incident or recurring problem this rule solves]

## The rule
[Link to the new or updated rule file]
```

Example:
```markdown
## Failure this prevents
Agent was deleting directories because rm -r seemed fine.
After deletion, git could not recover - only human intervention works.

## The rule
.claude/rules/no-rm-rf.md
```

## No Secrets or PII

Before every commit, mentally run this checklist (also wired as `PreToolUse` hook):

1. **secret-hygiene**: Does the staged diff hold credentials?
   - API keys, tokens, passwords, private keys, JWT tokens
   - Anything in .env that should stay on disk only
   - If yes: unstage, stub with a placeholder, re-commit

2. **pii-hygiene**: Does the diff hold third-party personal data?
   - Names, emails, phone numbers of users, customers, or staff
   - Account handles or identifiers tied to real people
   - If yes: remove or anonymize it

The hook `tools/secret-guard.sh` runs automatically before git commits and catches credential patterns. But commit messages, docstrings, and comments are not scanned - review those yourself.

See:
- `.claude/rules/secret-hygiene.md` - full patterns and guards
- `.claude/rules/pii-hygiene.md` - data handling rules

## Style

- Rules are one page each (follow the pattern in `.claude/rules/`)
- Patterns are short on purpose (2-4 paragraphs)
- Code examples in tools/ must be copy-pasteable
- No internal names or paths in docs

## Testing Your Changes

After updating a rule or tool:

```bash
# Verify the rule reads correctly
cat .claude/rules/your-rule.md

# Test verify.py if you modify it
python3 tools/verify.py env

# Test secret-guard.sh if you modify it
# (it runs automatically before git commit)
git add .
git commit -m "test"
```

## Questions?

Open an issue describing:
- What you wanted to do
- What happened instead
- Which rule (if any) was unclear

Feature requests for new rules must include the incident that motivated them.
