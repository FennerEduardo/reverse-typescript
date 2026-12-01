# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Home
Feature: Home
  Operations found in the code: GET /.

  # evidence: ev-3014903459 src/home/home.controller.ts:11
  @query:ListHomes @confidence:inferred
  Scenario: List the homes
    # evidence: ev-3014903459 src/home/home.controller.ts:11
    When the user lists the homes
    # evidence: ev-527049464c src/home/home.controller.ts:11
    Then the homes are returned
