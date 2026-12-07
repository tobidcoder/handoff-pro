---
name: handoff-pro
description: Save the current session as a structured handoff file inside the project so a fresh session, another agent or a teammate can resume instantly, and resume from one later. Use when the context is getting long, before /clear or /compact, when switching agents or machines, or when someone says "handoff", "save progress", "pick up where we left off" or "resume".
---

# Handoff Pro

Long sessions drift and context runs out. This skill writes a compact, structured handoff **into the project** (not a temp folder) so work survives resets, agent switches and teammates.

## Mode A — Write a handoff

1. Create `.handoffs/` in the project root if missing. Add `.handoffs/` to `.gitignore` only if the user says handoffs are private; otherwise leave it trackable so teammates can use it.
2. Gather facts from the session — do not guess. Run `git status` and `git diff --stat` (if a git repo) and note the current branch and last commit.
3. Write `.handoffs/YYYY-MM-DD-HHMM-<short-slug>.md` using the template below, and overwrite `.handoffs/LATEST.md` with the same content.
4. Keep it under ~400 lines. Link to files instead of pasting them.
5. Reply with the path and the one-line "Resume with" command.

### Template

```markdown
# Handoff: <task in one line>
Created: <timestamp> · Branch: <branch> · Last commit: <hash msg>

## Goal
<what "done" looks like, in 1–3 sentences>

## Status
- ✅ Done: <bullets>
- 🔄 In progress: <bullet — exactly where it stopped>
- ⏭️ Next: <ordered list, first item is the very next action>

## Decisions made (and why)
- <decision> — <reason>. Rejected: <alternative> because <reason>.

## Key files
- `path/to/file` — <what it is / what changed>

## Gotchas & dead ends
- <thing that looked right but failed, so nobody retries it>

## Open questions for the human
- <question> (blocking? yes/no)

## How to verify
- <commands to run tests/build, expected result>

## Resume with
> Read .handoffs/LATEST.md, verify the status with git and tests, then continue from "Next" item 1.
```

## Mode B — Resume from a handoff

1. Read `.handoffs/LATEST.md` (or the file the user names).
2. **Verify before trusting:** compare the "Status" against `git log`, `git status` and the key files. Run the "How to verify" commands if cheap.
3. Report in 3–5 lines: what's done, any drift you found (e.g. "file X changed since the handoff"), and the next action.
4. Ask the open blocking questions, if any, then continue.

## Mode C — Hand off to another agent or person

Same as Mode A, plus a **"Brief for the next agent"** section at the top: role, constraints (stack, style, don't-touch files), and a definition of done. Keep it self-contained — the reader has no access to this conversation.

## No file system? (e.g. Claude.ai chat)

Output the same template in a single code block titled `HANDOFF.md` and tell the user to paste it into the next chat with: "Resume from this handoff." Skip the git steps and say so in the Status section.

## Rules

- Facts only. If unsure whether something was finished, mark it 🔄 and say what's uncertain.
- Never include secrets, tokens or `.env` values. Write `<redacted>` instead.
- Handoffs are append-only history: never delete old ones unless asked.
