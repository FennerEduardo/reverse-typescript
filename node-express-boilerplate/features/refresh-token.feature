# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RefreshToken
Feature: RefreshToken
  Operations found in the code: POST /v1/auth/refresh-tokens.

  # evidence: ev-32d2d61593 src/routes/v1/auth.route.js:12
  @command:RefreshTokens @confidence:strong
  Scenario Outline: Refreshing a tokens is rejected when a field is invalid
    # evidence: ev-32d2d61593 src/routes/v1/auth.route.js:12
    When the user refreshes a tokens
    # evidence: ev-2545ef970f src/routes/v1/auth.route.js:12, ev-829ba75ad5 src/routes/v1/auth.route.js:12
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field         | problem    |
      # evidence: ev-829ba75ad5 src/routes/v1/auth.route.js:12
      | refresh token | missing    |
      # evidence: ev-2545ef970f src/routes/v1/auth.route.js:12
      | refresh token | not a text |
