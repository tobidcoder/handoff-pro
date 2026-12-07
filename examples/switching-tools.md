# Example: save in Claude Code, resume in Codex

This is an illustrative session. The project, files and replies are invented to show how a handoff moves between tools. Your session will follow your own work.

The same steps work between any two tools that can read files: Claude Code, Codex, Cursor, OpenCode, Antigravity, Gemini CLI and others.

---

## Part 1: in Claude Code, late in a long session

**You:** I'm out of context here and switching to Codex. Hand this off.

**Claude Code:** *(runs `git status`, `git diff --stat`, `git log -1`)*

```
Saved .handoffs/2026-12-06-2240-password-reset.md (and LATEST.md)

Brief for the next agent included: finish POST /api/auth/reset,
don't touch src/lib/auth.ts, done = 3 new tests passing.

Resume with:
Read .handoffs/LATEST.md, check it against git and the tests,
then continue from "Next" item 1.
```

The file it wrote looks like [`LATEST.md`](LATEST.md) in this folder, with an extra "Brief for the next agent" section at the top.

---

## Part 2: in Codex, same project folder

**You:** Read .handoffs/LATEST.md, check it against git and the tests, then continue from "Next" item 1.

*(Or, with the skill installed: `$handoff-pro resume`.)*

**Codex:** *(reads the handoff, runs `git status`, `git log -3`, `npm run test -- auth`)*

```
Resuming "Add password reset by email".

Done: token table, POST /forgot, reset email.
In progress: src/api/auth/reset.ts, stopped before marking the token used.
Drift: none. Branch and 3 uncommitted files match the handoff. 14 tests pass.
Next: finish reset.ts (set used_at, hash password, sign in).

One open question, not blocking: should a reset sign out other devices?
I'll use the default (yes) unless you say otherwise. Starting now.
```

---

## What made this work

- The handoff is plain Markdown in the project, so Codex could read it without any setup.
- The resume line has no tool-specific commands. It works pasted into any agent.
- Codex checked the handoff against git and the tests before trusting it, and said there was no drift.
- Decisions and dead ends were written down, so Codex did not retry the slow in-request email send.

## Going the other way

Codex to Claude Code, or Cursor to anything, is the same: say "handoff" in the old tool, open the same folder in the new one, and paste the resume line (or type `/handoff-pro resume` in Claude Code).

If the two tools are on different computers, commit `.handoffs/` or copy the file across. If you use a chat app with no files, ask for a handoff there and paste the code block into the next chat.
