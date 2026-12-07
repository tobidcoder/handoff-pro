# 🔁 handoff-pro

**Save your AI session so the next session, agent or teammate can resume.**

A skill for Claude (Claude Code, Claude.ai and the API). One `SKILL.md`, no API keys.

## Install

**Claude Code**
```bash
npx skills add tobidcoder/handoff-pro
```

**Manual**
```bash
git clone https://github.com/tobidcoder/handoff-pro ~/.claude/skills/handoff-pro
```

**Claude.ai:** download this repo as a zip and upload it under Settings → Capabilities → Skills.

## Why this one

- Saves inside the project, not a temp folder
- Checks the saved state against git before resuming
- Redacts secrets, and also works in plain chat

## See it work

```
> handoff
Saved .handoffs/2026-12-06-2240-payment-webhooks.md  (+ LATEST.md)
Resume with: "Read .handoffs/LATEST.md, verify with git and tests, continue from Next #1"
```

## Try it

```
Handoff
Resume
Hand this off to another agent
Save progress before I clear the context
```

## License

MIT
