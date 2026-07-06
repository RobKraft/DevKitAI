# Security checklist

Fill this in with what's actually sensitive in *this* project — a generic OWASP-style checklist
where most items don't apply is worse than a short, accurate one, because the parts that do apply
get lost in the noise. See `apps/local-govt-reporter-ai/docs/security.md` for a real example
(a project whose main asset is already-public data, which shapes its posture a lot).

## 1. Data sensitivity posture — establish this first

`[State plainly what this project handles: PII? Public data only? Payment info? Health data?
Internal business data? This single paragraph should determine almost everything below —
a project with no PII and no user accounts has a very different threat model than one that
stores payment details, and the checklist should read differently as a result.]`

## Secrets

- Where do credentials live? `[e.g. .env, gitignored, with a committed .env.example template]`.
  **Never commit real secrets. Never log or print a secret's value** — check presence
  (`bool(setting)`), never the value, when debugging config.
- Keep the example/template file in sync whenever a new setting is added.
- If a real secret is ever exposed (committed, logged, pasted somewhere): rotate it immediately.
  Deleting it from a later commit doesn't remove it from history.

## Third-party data exposure

`[List every place this project's data leaves your infrastructure to a third party — an LLM API,
an analytics service, an email provider — and state plainly whether that's acceptable given the
data sensitivity posture above. If everything sent is already public, say so explicitly; if
anything sensitive is sent, that's worth a second look before it ships.]`

## Injection / untrusted input

- Database queries: always parameterized/built through a query builder or ORM, never
  string-concatenated. If a query builder can't express something cleanly, use parameterized raw
  queries (bound parameters), never an f-string/template building a query string.
- Any place this project parses untrusted binary data (uploaded files, downloaded documents,
  third-party file formats): consider size limits, parsing timeouts, and whether the parser
  itself has a history of vulnerabilities against malformed input. `[Note what's actually done
  here today, and what isn't — an honest "not yet mitigated" is more useful than silence.]`

## Network exposure

- Auth: `[does anything besides you/your team reach this? If it's public-facing, what
  authenticates a caller?]`
- Rate limiting: `[in place? Not yet? Note the gap explicitly if not.]`
- CORS: `[configured with a real allow-list, or default/unconfigured?]`
- Default credentials: if local dev uses default/placeholder credentials (a default DB
  username/password in a compose file, etc.), **state explicitly that these must never be reused
  in any shared/deployed environment** — this is an easy, avoidable mistake to make in a hurry.

## Dependencies

`[Is there automated dependency vulnerability scanning (Dependabot, pip-audit, npm audit, etc.)?
If not, say so as a known gap rather than silently having none.]`

## Reporting a concern

`[A contact/process for reporting a security issue, once this project has external users. Fine
to say "no formal process yet — small project, no external users" until that's no longer true.]`
