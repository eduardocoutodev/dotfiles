---
name: ponytail
description: Apply the smallest complete solution when asked for Ponytail, simplifying task changes or reviewing them for unnecessary complexity.
---

# Ponytail

Inspired by [Dietrich Gebert's Ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail/SKILL.md).
Stay within the current role's permissions. In review, suggest changes only.

1. Trace the requested behavior through callers, tests, fixtures, configuration and exports.
   Keep everything necessary for the agreed cases, including failures and edge cases.
2. Look for a nearby solution first. Prefer an established project pattern, then platform
   features, then installed dependencies. Avoid a new dependency for a small helper.
3. Remove speculative options, redundant conversions and layers that add no behavior.
   Prefer readable code over clever compression. Leave unrelated cleanup alone.
4. Preserve contracts, validation, accessibility, error handling and test coverage.
   Flag any missing checks the current role cannot perform.

End with what you skipped or could not verify and any remaining risk.
