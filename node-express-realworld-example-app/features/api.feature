# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Api
Feature: Api
  Operations found in the code: GET /.

  # evidence: ev-bec2530387 src/main.ts:21
  @query:ListApis @confidence:confirmed
  Scenario: List the apis
    # evidence: ev-bec2530387 src/main.ts:21
    When the user lists the apis
    # evidence: ev-bec2530387 src/main.ts:21
    Then the apises are returned
