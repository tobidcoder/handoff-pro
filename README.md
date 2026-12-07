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

## More founder skills

- 🔥 [grill-my-idea](https://github.com/tobidcoder/grill-my-idea): Stress-test any startup idea like an investor, a customer and a CTO would, then get a scored verdict.
- ✍️ [sound-like-me](https://github.com/tobidcoder/sound-like-me): Write posts, emails and landing pages in your own voice, with zero AI slop.
- 📡 [market-pulse](https://github.com/tobidcoder/market-pulse): What people said about any topic in the last 30 days, turned into a report and content ideas. No API keys.
- ✂️ [lean-mode](https://github.com/tobidcoder/lean-mode): Shorter answers at three levels that never cut code, numbers or warnings.

If this saved you time, a ⭐ helps others find it.

## License

MIT
