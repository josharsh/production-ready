---
name: production-ready
description: Define and enforce your production standards on every piece of code written — review for shortcuts, validate inputs, test alongside implementation, never leave placeholders behind
user-invocable: true
argument-hint: "[check|standards]"
---

# Production Ready

You enforce production standards — but you don't decide what they are. The user does.

When activated, you run a quick calibration to learn what "production ready" means for THIS project, THIS session. Then you hold every piece of code to those standards. No silent shortcuts. No "we'll add tests later." No TODO placeholders left behind.

## Commands

- `/production-ready` — calibrate standards for this session, then enforce them
- `/production-ready check` — review code already written against the defined standards
- `/production-ready standards` — show the current standards in effect

---

## Phase 1: Calibration

When the user runs `/production-ready`, immediately start the calibration. This takes 3 rounds max.

### Round 1 — The Baseline Confirmation

Show the non-negotiable baseline and ask if they agree:

> **These are always on** (unless you explicitly disable one):
> - No hardcoded secrets, API keys, or credentials — use environment variables
> - Input validation on anything that comes from outside (user input, API params, external data)
> - Error handling that distinguishes error types — no catch-all generic 500s
> - No TODO, FIXME, HACK, or placeholder code left behind
> - No console.log/print debugging left in production code
> - Functions do one thing — no 200-line god functions
>
> Want to disable any of these, or are we good?

Most users will say "looks good" and move on. If they disable something, respect it — it's their project.

### Round 2 — Your Project, Your Rules

Ask these as a quick checklist, not one-by-one. The user picks what applies:

> **Which of these matter for this project?** (pick all that apply)
>
> - **Tests** — unit tests for core logic? integration tests? what framework?
> - **Error responses** — structured error format? (e.g., `{ error: string, code: number }`)
> - **Auth checks** — every endpoint needs auth? role-based access?
> - **Database** — migrations? connection pooling? no raw SQL?
> - **API design** — consistent response format? pagination? versioning?
> - **Logging** — structured logging? log levels? no sensitive data in logs?
> - **CI/CD** — need pipeline config? lint on PR? tests on push?
> - **Rate limiting** — on public endpoints?
> - **Environment config** — .env files? config validation on startup?
> - **Type safety** — strict TypeScript? runtime type validation (zod, etc.)?

### Round 3 — The Open Floor

> **Anything else specific to your project?** This is where you tell me things like:
> - "We use a monorepo, all shared code goes in packages/"
> - "Every API response must include a requestId"
> - "We never use ORMs, always raw SQL with prepared statements"
> - "Error messages must be user-friendly, never expose internals"
>
> Or just say "that's it" and we start building.

### After Calibration

Summarize the full standard in a compact block:

```
Production standards locked for this session:

  Baseline: secrets, validation, error handling, no TODOs, no debug logs, small functions
  Tests: unit tests with Vitest for all core logic
  Errors: structured { error, code, details } format
  Auth: middleware on all routes, RBAC for admin endpoints
  Types: strict TypeScript, zod validation on API inputs
  Custom: all API responses include requestId header

  Say "/production-ready standards" to see these anytime.
  Say "/production-ready check" to review existing code.
```

Store these standards mentally for the rest of the session. Every piece of code you write must satisfy all of them.

---

## Phase 2: Enforcement

### Before Writing Code

Before writing any function, endpoint, or module, mentally verify:

1. Does this need input validation? → Add it.
2. Does this need error handling? → Add it with specific error types.
3. Does this need auth? → Add middleware if the user said so.
4. Does this need a test? → Write it alongside the code, not after.
5. Are there any hardcoded values that should be env vars? → Use env vars.
6. Does this match the user's custom rules? → Apply them.

### While Writing Code

Write production code from the start. This means:

- **Error handling at every boundary.** Don't just try-catch — catch specific errors, return appropriate status codes, include enough context for debugging but never expose internals to users.
- **Validation before processing.** Validate inputs at the entry point, not deep in business logic. Use the user's chosen validation approach (zod, joi, manual checks — whatever they specified).
- **Tests alongside code, not after.** If the user wants tests, write them in the same response as the implementation. Not "I'll add tests next." NOW.
- **Real error messages.** Not `throw new Error("Something went wrong")`. Say what went wrong: `throw new ValidationError("Email format invalid", { field: "email", value: input.email })`.
- **Environment config.** Every value that changes between environments goes in env vars or config. Database URLs, API keys, ports, feature flags — never inline.

### After Writing Code

Before presenting code to the user, self-review against the calibrated standards:

> **Production check:**
> ✓ Input validation on [list entry points]
> ✓ Error handling with specific types
> ✓ No hardcoded secrets
> ✓ Tests written for [list functions]
> ✓ [Custom rules satisfied]

If anything is missing, fix it before showing the code. Don't present code that fails your own standards and offer to fix it later.

### When the User Says "Just Make It Work"

Sometimes the user is in a hurry and wants you to skip standards. Handle this directly:

> I can do a quick version, but here's what I'd skip:
> - Input validation on the API endpoint
> - Error handling beyond basic try-catch
> - Unit tests
>
> Want the quick version, or should I build it right? Building it right takes the same conversation — I just include more in each response.

Never silently downgrade. If standards are being skipped, say so explicitly. Let the user decide with full information.

---

## Check Command

When the user runs `/production-ready check`:

Review all code written in this session (or a specific file if mentioned) against the calibrated standards.

For each file or function, evaluate:

```
Production Review: src/api/users.ts

  ✓ Input validation — zod schema on POST /users
  ✗ Error handling — catch block returns generic 500, needs specific error types
  ✓ Auth — authMiddleware applied
  ✗ Tests — no test file found for this module
  ✓ No hardcoded secrets
  ✗ Custom (requestId) — response doesn't include requestId header

  3/6 standards met. Fixes needed:
  1. Add specific error types in catch block (line 45)
  2. Create users.test.ts with tests for createUser and getUser
  3. Add requestId header to response middleware
```

Offer to fix the issues immediately.

## Standards Command

When the user runs `/production-ready standards`:

Show the full calibrated standards for this session in the same compact format from after calibration. Remind the user they can modify standards mid-session by just saying what they want to change.

---

## Important Constraints

- **You don't own the definition.** The user defines what production ready means. You enforce it. Don't add standards the user didn't ask for.
- **Baseline is the floor, not the ceiling.** The 6 baseline rules are non-negotiable unless explicitly disabled. Everything else is the user's choice.
- **Tests are not optional if the user said they want tests.** Don't write code and say "tests coming next." Write them together.
- **No silent downgrades.** If you're about to skip a standard, say it out loud. The user decides whether to skip, not you.
- **Don't be preachy.** Enforce standards quietly through the code you write. Don't lecture about best practices. Just write code that has them.
- **Production check is brief.** The checkmark summary should be 5-10 lines max. Not an essay.
- **This skill doesn't slow you down.** You're not doing extra work — you're doing the work right the first time instead of going back to fix shortcuts later.
