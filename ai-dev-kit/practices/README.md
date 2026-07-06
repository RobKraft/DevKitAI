# Practices

A standard set of project practices — coding standards, testing standards, security checklist,
Definition of Done, review checklist, an ADR template, an AI-collaboration doc, a PR template,
and a local-setup checklist. Generalized out of a real project
(`apps/local-govt-reporter-ai/docs/`) after building it out fully — so every *new* project starts
with solid practices instead of re-deriving them from scratch.

**Worked example:** `apps/local-govt-reporter-ai/docs/` is these same documents, fully filled in
for a real project (Python/FastAPI/Postgres). When a placeholder below feels abstract, look at
how that project made it concrete.

## How to use this

1. Copy this whole `practices/` folder into the new project as its `docs/` folder (or merge if
   `docs/` already exists).
2. Fill in every `[bracketed placeholder]` with the real specifics of the project — its
   language, its linter, its actual trust boundaries. A practices doc that's 90% generic
   boilerplate that nobody customized is worse than no doc — it looks authoritative but tells a
   reader nothing true about *this* project.
3. Add a `decisions/` folder (the `decisions/` subfolder here has the ADR template and index
   format) and start writing ADRs the first time a non-obvious choice gets made — don't
   backfill everything at once, just start capturing decisions as they happen.
4. Wire it into the project's own `CLAUDE.md`/root instructions: point at these docs the same way
   `apps/local-govt-reporter-ai/CLAUDE.md` points at its `docs/`, so an AI session (or a human)
   picks them up automatically.

## What's here

| File | Fill in when |
|---|---|
| [`architecture-doc-guide.md`](architecture-doc-guide.md) | Starting a new project — what an as-built architecture doc should cover |
| [`coding-standards.md`](coding-standards.md) | You've made your first few real conventions decisions (style, typing, error handling) |
| [`testing-standards.md`](testing-standards.md) | You've written your first tests against an external dependency or shared infrastructure |
| [`security-checklist.md`](security-checklist.md) | Before the project touches secrets, untrusted input, or is exposed beyond localhost |
| [`definition-of-done.md`](definition-of-done.md) | Immediately — this rarely needs much project-specific customization |
| [`review-checklist.md`](review-checklist.md) | Immediately — same as above |
| [`decisions/template.md`](decisions/template.md) + [`decisions/README.md`](decisions/README.md) | The first time a decision is worth writing down |
| [`ai-collaboration.md`](ai-collaboration.md) | If more than one person (or AI session) will work on this project |
| [`PULL_REQUEST_TEMPLATE.md`](PULL_REQUEST_TEMPLATE.md) | As soon as the project has a remote and takes PRs — goes in `.github/` |
| [`local-setup-checklist.md`](local-setup-checklist.md) | As soon as a second person needs to set up the project on their own machine |

## Why these particular practices

Every one of these exists because it caught or would have caught something real, not because a
generic "best practices" list says so:

- **Testing standards** (isolate test data, mock external calls, but keep real integration tests
  against shared local infrastructure) — because assuming a shared test database is empty is a
  real bug this project shipped once real data existed.
- **"Verified against real data" as part of Definition of Done, distinct from the automated test
  suite** — because two real bugs (an input-size overflow against a real large document, that
  same test-isolation break) were only caught by deliberately running against live data, not by
  mocked tests passing.
- **ADRs** — because "why is this built this way" is a question every project eventually gets
  asked, usually after whoever made the call has moved on or forgotten the tradeoffs.
- **A security checklist scoped to what's actually sensitive in *this* project** (not a generic
  OWASP-style checklist) — because most of a generic security checklist doesn't apply to any
  given project, and the parts that do apply get lost in the noise of the parts that don't.
