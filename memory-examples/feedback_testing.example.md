---
name: feedback-testing-real-db
description: Integration tests must hit a real database, not mocks
metadata:
  type: feedback
---

Integration tests in this repo must run against a real Postgres
instance (the `docker-compose.test.yml` brings one up). Do not suggest
mocking the database layer for integration tests.

**Why:** Q3 2025 we shipped a migration that passed in mocked tests
but broke in prod because the mock didn't enforce foreign-key
constraints. Mocks drifted from real Postgres semantics over time.

**How to apply:** when adding or modifying tests under
`tests/integration/`, always wire to the test DB. Unit tests under
`tests/unit/` can mock — the rule only applies to the integration
suite. If a test feels expensive enough that mocking is tempting,
that's usually a sign it belongs in unit tests instead.

Related: [[feedback-no-shared-test-state]]
