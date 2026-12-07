# Changelog

## 1.1.0

- Skill now lives in `skills/handoff-pro/` so installers copy only the skill, not the README and images.
- New modes: checkpoint (a quick save under 40 lines), list (past handoffs), and separate briefs for another agent or a person.
- Suggests a handoff in one line when a session is very long or about to be cleared or compacted. Never forces it.
- Works across tools: plain Markdown in `.handoffs/` and a resume line that works in Claude Code, Codex, Cursor, OpenCode, Antigravity and others.
- Stronger secret check: keys, tokens, passwords, `.env` values, private keys and links with tokens are replaced with `<redacted>`.
- Full template moved to `references/handoff-template.md`.
- One-line installers for Mac, Linux and Windows that install into Claude Code, Codex, Cursor, OpenCode, Antigravity, Gemini CLI, GitHub Copilot and Windsurf.
- Example handoff and a Claude Code to Codex walkthrough in `examples/`.

## 1.0.0

- First release: write, resume and hand off modes, git check before resuming, chat mode with no file system.
