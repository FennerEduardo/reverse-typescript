# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RefreshToken
Feature: RefreshToken
  Operations found in the code: POST /v1/auth/refresh-tokens.

  # evidence: ev-32d2d61593 src/routes/v1/auth.route.js:12
  @command:RefreshTokens @confidence:strong
  Scenario: An unauthenticated user cannot refresh a tokens
    # evidence: ev-65b862244c src/routes/v1/auth.route.js:12
    Given a user who is not signed in
    # evidence: ev-32d2d61593 src/routes/v1/auth.route.js:12
    When the user refreshes a tokens
    # evidence: ev-65b862244c src/routes/v1/auth.route.js:12
    Then the request is denied as unauthorized
