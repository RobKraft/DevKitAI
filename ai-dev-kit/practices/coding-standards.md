# Coding standards

Fill in the `[bracketed]` parts with this project's real choices, then delete this note. A
standards doc nobody customized is worse than none — it looks authoritative but tells a reader
nothing true about *this* codebase. See `apps/local-govt-reporter-ai/docs/coding-standards.md`
for a fully filled-in real example (Python/FastAPI/Postgres).

## Language and tooling

- Language/runtime: `[e.g. Python 3.11+, Node 20+, Go 1.22+]`
- Linter/formatter: `[e.g. ruff, eslint+prettier, gofmt]` — run before considering anything done
  (see `definition-of-done.md`).
- Type checker, if the language supports one: `[e.g. mypy, TypeScript strict mode]` — note whether
  it's enforced automatically (CI) or only run by convention.
- Test runner: `[e.g. pytest, jest, go test]` — plain test functions/fixtures over heavyweight
  test-class hierarchies where the language allows it.

## Comments and docstrings

- **Module/file-level docs are the primary documentation.** Every source file should open with a
  short statement of its purpose, and — if the project has a design doc — which part of it this
  file implements.
- **Default to no inline comments.** Only write one when the *why* is genuinely non-obvious: a
  hidden constraint, a workaround for a specific bug, a fact a reader can't derive by reading the
  line itself. Never write a comment that just restates what the code already says.
- Function/method docs: one line when the name doesn't already say what it does; skip them
  entirely when they'd just restate the signature.

## Types and data modeling

- Use your language's strongest available validation/typing tool for data that crosses a
  boundary (API request/response, config, anything read from an external source) —
  `[e.g. pydantic, zod, protobuf, dataclasses + manual validation]`.
- Use closed-vocabulary types (enums, string literal unions, sum types) for closed sets of values
  instead of bare strings, even if the storage layer ends up persisting them as plain strings.
- Type-hint/annotate everything public, in whatever form your language supports.

## Testability: dependency injection over monkeypatching internals

Every piece of code that talks to an external system (HTTP API, database client, third-party SDK)
should accept that dependency as an optional constructor/function argument, defaulting to the
real thing:

```
class Thing:
    def __init__(self, ..., http_client=None):
        self._client = http_client or RealHttpClient()
```

This is what lets tests inject a fake/mock client instead of hitting the network, without
monkeypatching module internals. **Apply this to any new external dependency** — see
`testing-standards.md` for how the tests then use it.

## Lazy-load optional/heavy dependencies

If a dependency is only needed for one code path that not every user of the module will exercise
(an optional feature, a heavy library), import/load it inside the function that needs it, not at
module load time. Keeps the base install light and means code that never hits the optional path
never pays for a dependency that isn't installed.

## Errors: name the failure, don't swallow it

When something can fail in an anticipated way, raise/return an error that names what's wrong and
how to fix it. Don't return `null`/`None`/an empty result to silently mean "this failed" — that's
indistinguishable from "there was genuinely nothing to find."

Don't add error handling or fallback branches for scenarios that can't happen. Validate only at
real system boundaries (external APIs, file/network I/O, user input) — trust internal contracts.

## Configuration

All runtime config should flow through one place (`[e.g. a Settings/config module, env-driven]`)
— don't read environment variables or config files directly from scattered call sites. One
config module documents every setting the app actually uses.

## Repository layout

`[Describe this project's module boundaries and any layering rule worth enforcing — e.g. "the
ingestion layer never calls the storage layer directly." Link the ADR that justifies it if one
exists.]`
