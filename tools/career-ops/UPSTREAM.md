# Upstream

Vendored subset of https://github.com/career-ops-hq/career-ops (MIT, see LICENSE).

- Commit: 7d8feb6d5fcf9f225eb2dd8839ae4b131b703bf3 (2026-11-03), v1.38.0
- Copied: `scan.mjs`, `check-liveness.mjs`, `verify-cv-facts.mjs`, their import closure, all of `providers/`.
- Changed: `package.json` (no postinstall, no Gemini dep). Source files are unmodified.
- Not copied: modes/, templates/, dashboard, plugins registry, PDF generation. Our workflow stays in `.claude/skills/apply`.
- Update: re-run the copy from a fresh clone in a throwaway dir, diff, then replace. Data lives outside this folder (`../scan/`).
