> **Example only.** This is an illustrative handoff for a made-up web app. The project, files and commits are invented to show the shape of a real handoff. Your handoff will describe your own work.

---

# Handoff: Add password reset by email to the web app
Created: 2026-12-06 22:40 WAT · Tool: Claude Code
Branch: feat/password-reset · Last commit: a1b2c3d add reset token table · Uncommitted changes: yes, 3 files

## Goal
A signed-out user can request a reset link by email, open it within 30 minutes, set a new password, and get signed in. Old links stop working after one use.

## Status
- Done:
  - Database table `password_reset_tokens` with hashed token, user id, expiry, used_at (commit a1b2c3d)
  - `POST /api/auth/forgot` creates a token and queues the email (`src/api/auth/forgot.ts`)
  - Email template `emails/reset-password.html`, checked in the local mail preview
- In progress:
  - `POST /api/auth/reset` in `src/api/auth/reset.ts`. Token lookup and expiry check work. Stopped before marking the token as used and before hashing the new password.
- Next:
  1. Finish `reset.ts`: set `used_at`, hash the new password with the existing `hashPassword()` in `src/lib/auth.ts`, sign the user in
  2. Build the "Set a new password" page at `src/pages/reset/[token].tsx`
  3. Add tests for expired, used and unknown tokens in `tests/auth/reset.test.ts`

## Decisions made (and why)
- Store only a SHA-256 hash of the token. Why: a database leak should not expose working links. Rejected: storing the raw token, because it is a live credential.
- `/forgot` always returns 200, even for unknown emails. Why: so nobody can check which emails have accounts. Rejected: a "no account found" message.
- 30-minute expiry. Why: matches the existing email-verification link. Rejected: 24 hours, too long for a password link.

## Key files
- `src/api/auth/forgot.ts`: new, creates token and queues email
- `src/api/auth/reset.ts`: new, half done (see In progress)
- `src/db/migrations/0042_password_reset_tokens.sql`: new table
- `emails/reset-password.html`: new template
- `src/lib/auth.ts`: unchanged, reuse `hashPassword()` and `createSession()`

## Gotchas and dead ends
- Tried sending the email inside the request. The local mail server is slow and the request timed out. Use the existing `queueEmail()` instead (already done in `forgot.ts`).
- The rate limiter in `src/middleware/rateLimit.ts` counts by IP only. Tests from one machine hit the limit after 5 calls. Reset it in test setup with `resetRateLimit()`.

## Open questions for the human
- Should a successful reset sign the user out of all other devices? (blocking: no, default is yes)
- Should the email come from "no-reply@" or from the support address? (blocking: no)

## How to verify
- `npm run test -- auth`: 14 passing now; the 3 new reset tests in Next 3 do not exist yet
- `npm run dev`, then open `/forgot`, enter a seeded user's email, open the link in the local mail preview at `http://localhost:8025`

## Environment notes
- Node 20, Postgres running via `docker compose up db`
- Run `npm run db:migrate` once to create the new table
- Secrets: `.env` keys `DATABASE_URL` and `MAIL_API_KEY` (values <redacted>)

## Resume with
> Read .handoffs/LATEST.md, check it against git and the tests, then continue from "Next" item 1.
