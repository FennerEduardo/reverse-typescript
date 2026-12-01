# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:App
Feature: App
  Operations found in the code: GET /.

  # evidence: ev-031164f27c src/app.controller.ts:5
  @query:ListApps @confidence:inferred
  Scenario: List the apps
    # evidence: ev-031164f27c src/app.controller.ts:5
    When the user lists the apps
    # evidence: ev-04e5f1a7ea src/app.controller.ts:5
    Then the apps are returned
