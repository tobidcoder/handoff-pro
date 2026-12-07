<p align="center">
  <img src="assets/banner.png" alt="handoff-pro: save your AI session to a file so any tool or teammate can pick it up" width="100%">
</p>

<h1 align="center">🔁 handoff-pro</h1>

<p align="center">
  <b>Never lose a long AI session again.</b><br>
  Save where you stopped, what you decided and what's next, then resume in any tool.<br>
  Free, open source, one line to install. Works with Claude, Codex, Cursor, OpenCode, Antigravity and more.
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#use-cases">Use cases</a> ·
  <a href="#modes">Modes</a> ·
  <a href="examples/LATEST.md">Example handoff</a> ·
  <a href="#faq">FAQ</a>
</p>

---

## Why this exists

Long AI sessions run out of context. When they do, you start a new chat and spend the first twenty minutes explaining the project again: what you were building, which approach you already tried, why you picked this library over that one. Some of it you forget to mention, and the new session repeats a mistake you already fixed.

handoff-pro writes all of that into a short Markdown file inside your project before you lose it. The next session, the next tool or the next person reads one file and carries on.

## See it work

<p align="center"><img src="assets/demo.png" alt="Example: a handoff is saved in Claude Code and resumed in Codex" width="100%"></p>

**You:** Handoff. I'm switching to Codex.

```
Saved .handoffs/2026-12-06-2240-password-reset.md  (and LATEST.md)
Brief for the next agent included.

Resume with:
Read .handoffs/LATEST.md, check it against git and the tests,
then continue from "Next" item 1.
```

**In Codex:** paste the resume line.

```
Resuming "Add password reset by email".
Done: token table, POST /forgot, reset email.
In progress: src/api/auth/reset.ts, stopped before marking the token used.
Drift: none. 14 tests pass.
Next: finish reset.ts. Starting now.
```

👉 See a [full example handoff](examples/LATEST.md) and [switching from Claude Code to Codex](examples/switching-tools.md).

## Install

**One line (Mac, Linux, WSL).** Installs into every AI tool it finds on your computer:

```bash
curl -fsSL https://raw.githubusercontent.com/tobidcoder/handoff-pro/main/install.sh | bash
```

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/tobidcoder/handoff-pro/main/install.ps1 | iex
```

**With the skills CLI** (works with 40+ AI coding tools):

```bash
npx skills add tobidcoder/handoff-pro
```

Restart your AI tool after installing.

<details>
<summary><b>Install by hand, tool by tool</b></summary>

Download the skill folder once:

```bash
git clone https://github.com/tobidcoder/handoff-pro /tmp/handoff-pro
```

Then copy `skills/handoff-pro` into your tool's skills folder:

| Tool | For all your projects | For one project |
|---|---|---|
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Codex | `~/.codex/skills/` or `~/.agents/skills/` | `.agents/skills/` |
| Cursor | `~/.cursor/skills/` | `.cursor/skills/` or `.agents/skills/` |
| OpenCode | `~/.config/opencode/skills/` | `.opencode/skills/` |
| Antigravity | `~/.gemini/config/skills/` | `.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/` | `.agents/skills/` |
| GitHub Copilot | `~/.copilot/skills/` | `.agents/skills/` |
| Windsurf | `~/.codeium/windsurf/skills/` | `.windsurf/skills/` |

Example for Claude Code:

```bash
mkdir -p ~/.claude/skills && cp -R /tmp/handoff-pro/skills/handoff-pro ~/.claude/skills/
```

**Claude.ai (web and desktop):** download [handoff-pro.zip](https://github.com/tobidcoder/handoff-pro/releases/latest/download/handoff-pro.zip) and upload it under **Settings → Capabilities → Skills**.

**ChatGPT, Gemini or any other chat AI:** open [`skills/handoff-pro/SKILL.md`](skills/handoff-pro/SKILL.md), copy all of it, and paste it into a Project's instructions (or the start of a chat). Then say "Handoff" when you want to save.

</details>

## How to use it

You don't need a command. Just say:

```
Handoff
```

and later, in a new session:

```
Resume
```

| Tool | You can also type |
|---|---|
| Claude Code | `/handoff-pro` |
| Codex | `$handoff-pro` |
| Cursor, OpenCode, Antigravity, Gemini CLI | "use handoff-pro" |

Other phrases that work: "save progress", "checkpoint", "context is full", "I'm switching to Codex", "pick up where we left off", "brief a teammate".

## Use cases

- 🧠 **Context window full:** save before the session gets slow and forgetful, start fresh, lose nothing.
- 🔀 **Switching tools:** start in Claude Code, finish in Codex or Cursor, or the other way round.
- 💻 **Switching laptops:** commit `.handoffs/` and resume on your other machine.
- 🌙 **End of the day:** write down where you stopped so tomorrow starts in two minutes, not twenty.
- 🤝 **Handing work to a teammate or freelancer:** "brief a teammate" writes a plain-English brief they can act on.
- 🧑‍💼 **Onboarding a contractor:** give them the decisions and dead ends, not a two-hour call.
- 🧹 **Before /compact or /clear:** keep the details a summary would drop.
- 🌃 **Overnight agent runs:** ask the agent to checkpoint as it goes, so you can see exactly where it got to in the morning.
- 🐛 **Debugging with many dead ends:** every failed fix is written down, so nobody tries it a third time.
- 💼 **Client projects:** one handoff per client task, so you can switch between clients without mixing them up.
- 📚 **Studying and learning projects:** save what you covered, what confused you and what to try next.
- ✍️ **Research and writing in Claude.ai:** no files needed. Ask for a handoff, keep the block, paste it into the next chat.

## Modes

| Say | You get |
|---|---|
| "Handoff" / "save progress" | Full handoff in `.handoffs/` plus `LATEST.md`, and a resume line |
| "Resume" / "pick up where we left off" | Reads the latest handoff, checks it against git and tests, reports drift, continues |
| "I'm switching to Codex" / "hand this to another agent" | Full handoff with a self-contained brief for an agent that never saw this chat |
| "Brief a teammate" | Full handoff with a plain-English brief for a person |
| "Checkpoint" | A quick save under 40 lines: goal, where it stopped, next 3 steps |
| "List handoffs" | Past handoffs, newest first, with their titles |
| Any of the above in a chat with no files | The handoff in one code block to copy and paste into the next chat |

## What gets saved

- **Goal:** what "done" looks like
- **Status:** what's done, exactly where it stopped, and the next steps in order
- **Decisions:** what you chose, why, and what you rejected
- **Key files:** which files matter and what changed in them
- **Gotchas and dead ends:** what failed, so nobody repeats it
- **Open questions:** what needs a human answer, and whether it blocks the work
- **How to verify:** the commands to run and what they should show
- **Resume line:** one sentence that works in any AI tool

Each handoff is saved as `.handoffs/YYYY-MM-DD-HHMM-<task>.md`, and `.handoffs/LATEST.md` always holds the newest one. The full template is in [`references/handoff-template.md`](skills/handoff-pro/references/handoff-template.md).

## FAQ

**Is it free?** Yes. MIT licensed. No account, no API key, no tracking.

**Where is it saved?** In a `.handoffs/` folder at the root of your project, as plain Markdown. Nothing is sent anywhere.

**Should I commit `.handoffs/` or ignore it?** Commit it if teammates or your other machines should be able to resume. Add it to `.gitignore` if the notes are private. The skill leaves it trackable unless you tell it otherwise.

**Does it save secrets?** No. It's told to replace API keys, tokens, passwords, `.env` values, private keys and links with tokens in them with `<redacted>`, and to name where the real value lives instead. Still read a handoff before you share it.

**Does it work in Claude.ai or ChatGPT without files?** Yes. It prints the handoff in one code block. Copy it, start a new chat, paste it and say "Resume from this handoff."

**What if the code changed after the handoff?** On resume it checks the handoff against git and the tests and tells you what drifted before it continues.

## More free founder skills

- 🔥 [grill-my-idea](https://github.com/tobidcoder/grill-my-idea): an investor, a customer and a CTO question your idea, then score it.
- ✍️ [sound-like-me](https://github.com/tobidcoder/sound-like-me): posts and emails in your own voice, none of the AI tone.
- 📡 [market-pulse](https://github.com/tobidcoder/market-pulse): what people said about any topic in the last 30 days. No API keys.
- ✂️ [lean-mode](https://github.com/tobidcoder/lean-mode): shorter answers that never cut code, numbers or warnings.

## Help it reach more founders

If it saved you from explaining your project all over again, a ⭐ helps other founders find it. Sharing it with one friend who lives in AI tools helps even more.

Found a bug or want a new mode? [Open an issue](https://github.com/tobidcoder/handoff-pro/issues).

## License

[MIT](LICENSE) · Made by [Tobiloba Odejinmi](https://tobilobaodejinmi.com)
