# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Comment
Feature: Comment
  Operations found in the code: GET /api/articles/{slug}/comments, POST /api/articles/{slug}/comments, DELETE /api/articles/{slug}/comments/{id}.
  References: Article, User.

  # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
  @query:ListComments @confidence:strong
  Scenario: List the comments
    # evidence: ev-5c9f1fb3c8 src/app/routes/article/article.controller.ts:151
    Given a signed-in user
    # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
    And an existing comment
    # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
    When the user lists the comments
    # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
    Then the comments are returned

  # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
  @query:ListComments @confidence:strong
  Scenario: An unauthenticated user cannot list the comments
    # evidence: ev-5c9f1fb3c8 src/app/routes/article/article.controller.ts:151
    Given a user who is not signed in
    # evidence: ev-6b1c2c68ce src/app/routes/article/article.controller.ts:149
    When the user lists the comments
    # evidence: ev-5c9f1fb3c8 src/app/routes/article/article.controller.ts:151
    Then the request is denied as unauthorized

  # evidence: ev-702a2e9816 src/app/routes/article/article.controller.ts:170
  @command:CreateComment @confidence:strong
  Scenario: An unauthenticated user cannot create the comment
    # evidence: ev-66097ed149 src/app/routes/article/article.controller.ts:172
    Given a user who is not signed in
    # evidence: ev-702a2e9816 src/app/routes/article/article.controller.ts:170
    When the user creates the comment
    # evidence: ev-66097ed149 src/app/routes/article/article.controller.ts:172
    Then the request is denied as unauthorized

  # evidence: ev-7f9202eac2 src/app/routes/article/article.controller.ts:190
  @command:DeleteComment @confidence:strong
  Scenario: Delete the comment
    # evidence: ev-05b1026152 src/app/routes/article/article.controller.ts:192
    Given a signed-in user
    # evidence: ev-7f9202eac2 src/app/routes/article/article.controller.ts:190
    And an existing comment
    # evidence: ev-7f9202eac2 src/app/routes/article/article.controller.ts:190
    When the user deletes the comment
    # evidence: ev-54e4a97a9e src/app/routes/article/article.controller.ts:196
    Then the comment is deleted

  # evidence: ev-7f9202eac2 src/app/routes/article/article.controller.ts:190
  @command:DeleteComment @confidence:strong
  Scenario: An unauthenticated user cannot delete the comment
    # evidence: ev-05b1026152 src/app/routes/article/article.controller.ts:192
    Given a user who is not signed in
    # evidence: ev-7f9202eac2 src/app/routes/article/article.controller.ts:190
    When the user deletes the comment
    # evidence: ev-05b1026152 src/app/routes/article/article.controller.ts:192
    Then the request is denied as unauthorized
