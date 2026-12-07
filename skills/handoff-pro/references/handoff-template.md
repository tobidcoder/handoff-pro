# Handoff template

Use this for **save**, **agent** and **person** modes. Fill every section you have facts for. Delete a section only if it truly has nothing in it, and never pad it. For **checkpoint** mode, use the short version at the bottom.

```markdown
# Handoff: <task in one line>
Created: <YYYY-MM-DD HH:MM, timezone> · Tool: <Claude Code / Codex / Cursor / ...>
Branch: <branch> · Last commit: <short hash> <message> · Uncommitted changes: <yes/no, how many files>

## Brief for the next agent            <!-- agent mode only -->
- Role: <what the next agent is doing, in one line>
- Constraints: <stack, style rules, files or folders not to touch>
- Done means: <definition of done>
- Start by: <first command or file to open>

## Brief for <name or role>            <!-- person mode only -->
<3 to 6 plain sentences: what the project is, why this task matters,
what access they need, who to ask when stuck>

## Goal
<What "done" looks like, in 1 to 3 sentences.>

## Status
- Done:
  - <finished item, with the file or commit that proves it>
- In progress:
  - <exactly where it stopped: file, function, step, last command run>
- Next:
  1. <the very next action>
  2. <then this>
  3. <then this>

## Decisions made (and why)
- <decision>. Why: <reason>. Rejected: <alternative>, because <reason>.

## Key files
- `path/to/file`: <what it is, what changed>

## Gotchas and dead ends
- <what looked right but failed, and why, so nobody retries it>

## Open questions for the human
- <question> (blocking: yes/no)

## How to verify
- `<command>`: <expected result>

## Environment notes
- <runtime versions, services that must be running, seed data>
- Secrets: <names and where they live, e.g. ".env: DATABASE_URL">. Never the values.

## Resume with
> Read .handoffs/LATEST.md, check it against git and the tests, then continue from "Next" item 1.
```

## Checkpoint version (under 40 lines)

```markdown
# Checkpoint: <task in one line>
Created: <timestamp> · Tool: <tool> · Branch: <branch>

Goal: <one sentence>
Stopped at: <file, step, last command>

Next:
1. <action>
2. <action>
3. <action>

Verify: `<command>` should <expected result>

Resume with: Read .handoffs/LATEST.md, check it against git, continue from Next 1.
```

## Writing tips

- Write for someone who has never seen this chat. Spell out names of files, commands and decisions.
- Prefer "src/billing/webhook.ts line 40, the retry loop" over "the bug we found".
- A dead end is worth one line. It can save an hour.
- If a test is failing on purpose (work in progress), say so, so the next session does not "fix" it the wrong way.
- Dates: use absolute dates, not "yesterday".
