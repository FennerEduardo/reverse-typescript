# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Tag
Feature: Tag
  Operations found in the code: GET /api/tags.
  References: Article.

  # evidence: ev-598d0c42ba src/app/routes/tag/tag.controller.ts:13
  @query:ListTags @confidence:strong
  Scenario: List the tags
    # evidence: ev-c9ddf96de7 src/app/routes/tag/tag.controller.ts:13
    Given a signed-in user
    # evidence: ev-598d0c42ba src/app/routes/tag/tag.controller.ts:13
    When the user lists the tags
    # evidence: ev-598d0c42ba src/app/routes/tag/tag.controller.ts:13
    Then the tags are returned

  # evidence: ev-598d0c42ba src/app/routes/tag/tag.controller.ts:13
  @query:ListTags @confidence:strong
  Scenario: An unauthenticated user cannot list the tags
    # evidence: ev-c9ddf96de7 src/app/routes/tag/tag.controller.ts:13
    Given a user who is not signed in
    # evidence: ev-598d0c42ba src/app/routes/tag/tag.controller.ts:13
    When the user lists the tags
    # evidence: ev-c9ddf96de7 src/app/routes/tag/tag.controller.ts:13
    Then the request is denied as unauthorized
