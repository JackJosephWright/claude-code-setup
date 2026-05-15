---
name: project-auth-rewrite
description: Auth middleware rewrite — compliance-driven, deadline 2026-06-30
metadata:
  type: project
---

We're replacing the legacy session-token middleware with a new
opaque-token + Redis-backed implementation. Owner: me. Reviewer: Sara.
Deadline: 2026-06-30 (compliance audit).

**Why:** legal flagged the current implementation for storing session
tokens in a way that doesn't meet the new SOC2 requirements. This is
NOT a tech-debt cleanup — scope decisions should favor compliance
posture over ergonomic improvements.

**How to apply:** when suggesting changes in `internal/auth/`, prefer
options that reduce audit surface even if they're slightly more
verbose. Don't bundle unrelated refactors. If a change touches
session-token storage shape, flag it explicitly — Sara needs to see
those in isolation.

Related: [[reference-soc2-checklist]]
