---
name: handoff-pro
description: Save the current AI session as a structured handoff file inside the project so a fresh session, another AI tool or a teammate can pick up exactly where it stopped, and resume from one later. Use when someone says "handoff", "save progress", "checkpoint", "I'm switching to Codex", "I'm moving to Cursor", "switching to Claude", "context is full", "before /compact", "before /clear", "pick up where we left off", "resume", "continue from the handoff" or "brief a teammate", or when the session is very long and about to be cleared or compacted.
---

# Handoff Pro

Long sessions drift and context runs out. This skill writes a short, factual handoff **into the project** (not a temp folder) so the work survives context resets, tool switches, new machines and new people.

## Modes

Pick the mode from the user's words. Default is **save**.

| Mode | Trigger words | What you do |
|---|---|---|
| **save** | "handoff", "save progress", "context is full", "before /compact" | Full handoff file plus `LATEST.md`, then the resume line |
| **resume** | "resume", "pick up where we left off", "continue from the handoff" | Read the latest handoff, check it against the project, report drift, continue |
| **agent** | "I'm switching to Codex / Cursor / Claude", "hand this to another agent" | Save, plus a self-contained brief at the top for an agent with no memory of this chat |
| **person** | "brief a teammate", "hand this to my freelancer", "onboard a contractor" | Save, plus a plain-English brief: context, why it matters, who to ask |
| **checkpoint** | "checkpoint", "quick save" | Short handoff, under 40 lines: goal, where it stopped, next 3 steps, how to verify |
| **list** | "list handoffs", "show past handoffs" | List files in `.handoffs/` with date and one-line title, newest first |
| **chat** | no file system (Claude.ai, ChatGPT, any chat) | Print the handoff in one code block for the user to keep and paste later |

## Suggest it when it would help

If the conversation is very long, the user mentions `/clear` or `/compact`, says they are stopping for the day, or says they are moving to another tool or machine, suggest a handoff in **one line**, for example: "Want me to save a handoff first so nothing gets lost?" Suggest once. Never force it, and never write the file without a yes unless the user already asked.

## Save (also used by agent, person and checkpoint)

1. Create `.handoffs/` in the project root if it is missing. Do not add it to `.gitignore` unless the user says handoffs are private. If they ask, explain both options (see Rules).
2. Gather facts, do not guess. If this is a git repo, run `git status`, `git diff --stat`, `git branch --show-current` and `git log -1 --oneline`. Note anything uncommitted.
3. Write `.handoffs/YYYY-MM-DD-HHMM-<short-slug>.md` using the full template in `references/handoff-template.md`. Overwrite `.handoffs/LATEST.md` with the same content.
4. Keep it under about 400 lines (checkpoint: under 40). Link to files with paths instead of pasting them.
5. Run the secret check below before saving.
6. Reply with the file path and the one-line resume instruction.

Short version of the template (the full one is in `references/handoff-template.md`):

```markdown
# Handoff: <task in one line>
Created: <timestamp> · Tool: <tool> · Branch: <branch> · Last commit: <hash msg>

## Goal
## Status (Done / In progress, exactly where it stopped / Next, numbered)
## Decisions made (and why, plus what was rejected)
## Key files
## Gotchas and dead ends
## Open questions for the human
## How to verify
## Resume with
```

**agent** mode: add a "Brief for the next agent" section at the top: role, constraints (stack, style, files not to touch), definition of done, and the first command to run. Write it so an agent with zero access to this conversation can start.

**person** mode: add a "Brief for <name or role>" section at the top in plain English: what this project is, why the task matters, what they need access to, and who to ask. Avoid shorthand that only makes sense inside this chat.

## Resume

1. Read `.handoffs/LATEST.md`, or the file the user names. If there are several and the user did not say which, use `LATEST.md` and mention the newest dated one if they differ.
2. **Check before you trust it.** Compare "Status" and "Key files" against `git log`, `git status` and the files themselves. Run the "How to verify" commands if they are cheap.
3. Report in 3 to 5 lines: what is done, any drift (for example "src/api.ts changed after the handoff"), and the next action.
4. Ask any blocking open questions. Then continue from "Next" item 1.

## List

Show each file in `.handoffs/` as `date · title · status line`, newest first. Offer to resume from any of them.

## Works in any tool

The handoff is plain Markdown in `.handoffs/` at the project root. Claude Code, Codex, Cursor, OpenCode, Antigravity, Gemini CLI, GitHub Copilot, Windsurf and any other tool that can read files can open it. Always write the resume line so it works in any of them, without tool-specific commands:

> Read .handoffs/LATEST.md, check it against git and the tests, then continue from "Next" item 1.

Record which tool wrote the handoff in the header. Do not depend on anything only one tool has (its memory, its task list, its chat history).

## Chat mode (no file system)

Output the full template in a single code block titled `HANDOFF.md`. Skip the git steps and say so in the Status section. Tell the user to save it and paste it into the next chat with "Resume from this handoff."

## Secret check (always, before saving or printing)

Never write secrets into a handoff. Replace them with `<redacted>` and, if useful, say where the real value lives ("in `.env`, key `STRIPE_SECRET_KEY`"). This covers:

- API keys, access tokens, bearer tokens, session cookies, JWTs, OAuth client secrets
- Passwords, PINs, one-time codes, recovery codes
- Any value from `.env`, `.env.*`, secret managers or CI secrets (name the key, never the value)
- Private keys, certificates, SSH keys, database connection strings with passwords
- URLs that carry a token or signature (signed links, webhook URLs with secrets, invite links)
- Customer personal data that is not needed to continue the work

If a secret was pasted into the conversation, say in "Open questions" that it may need rotating. Do not repeat it.

## Rules

- Facts only. If you are not sure something was finished, mark it In progress and say what is uncertain.
- Record dead ends so nobody repeats them.
- Handoffs are history. Never delete or rewrite old ones unless asked. Only `LATEST.md` is overwritten.
- Committing `.handoffs/` lets teammates and other machines resume. Ignoring it keeps it private. Ask once if it matters; do not decide for the user.
- Keep the user's language and project names. Do not rename things.
