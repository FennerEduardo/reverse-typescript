# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Tag
Feature: Tag
  Operations found in the code: GET /tags.

  # evidence: ev-7a1764937d src/tag/tag.controller.ts:17
  @query:ListTags @confidence:inferred
  Scenario: List the tags
    # evidence: ev-7a1764937d src/tag/tag.controller.ts:17
    When the user lists the tags
    # evidence: ev-0874daced6 src/tag/tag.controller.ts:17
    Then the tags are returned
