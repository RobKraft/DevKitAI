# Local machine setup checklist

The goal: someone on a fresh machine should be able to follow this doc, in order, and end up with
a working local environment — without knowing anything about the project beforehand. See
`apps/local-govt-reporter-ai/CONTRIBUTING.md` for a fully filled-in real example.

## 1. List every real prerequisite — don't assume it's already there

Go through what this project actually needs and write down, for each: what it is, how to check if
you have it, and how to install it if you don't.

- **Version control**: `[Git — check: git --version]`
- **Language runtime**: `[e.g. Python 3.11+, Node 20+ — check command, install link]`
- **Containerization**, if any part of local dev runs in a container: `[e.g. Docker Desktop —
  check: docker --version, and note explicitly that Docker Desktop itself must be running in the
  background, not just installed]`
- **Package/dependency manager**: `[the primary tool, plus a fallback if one exists — see this
  project's decision on that in decisions/, if it's ADR-worthy]`
- **Any project-specific optional tooling** (e.g. OCR binaries, a specific database client, a
  cloud CLI): list these separately from the required set, and say clearly what breaks (or
  degrades gracefully) without them.

## 2. Step-by-step project setup

`[The actual commands, in order: install dependencies, start any local infrastructure (database,
queue, etc.), configure environment/secrets (copy an example file, never commit the real one —
see security-checklist.md), initialize any schema/state, run the test suite, run the app.]`

## 3. How to verify the setup actually worked

`[A concrete, checkable signal — "tests pass," "this URL returns this response," not just "it
should work now." If part of the test suite legitimately requires optional local infrastructure
(a database, etc.), say what a skip there means and how to fix it, so it doesn't read as a
mysterious failure.]`

## 4. Repository conventions

`[Branch naming, commit message style, one-coherent-change-per-PR expectations — whatever this
project has actually settled on. Point to the rest of the practices docs rather than repeating
them here.]`
