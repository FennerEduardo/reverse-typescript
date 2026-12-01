# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Comment
Feature: Comment
  Operations found in the code: GET /articles/{slug}/comments, POST /articles/{slug}/comments, DELETE /articles/{slug}/comments/{id}.

  # evidence: ev-c5bc29a357 src/article/article.controller.ts:43
  @query:FindComments @confidence:inferred
  Scenario: Find the comments
    # evidence: ev-c5bc29a357 src/article/article.controller.ts:43
    Given an existing comments
    # evidence: ev-c5bc29a357 src/article/article.controller.ts:43
    When the user finds the comments
    # evidence: ev-eea14dce11 src/article/article.controller.ts:43
    Then the comments is returned

  # evidence: ev-b35f8c2692 src/article/article.controller.ts:73
  @command:CreateComment @confidence:inferred
  Scenario: Create the comment
    # evidence: ev-72646abe7e src/article/dto/create-comment.ts:1, ev-b35f8c2692 src/article/article.controller.ts:73
    When the user creates the comment with
      | field | rules |
      | body  | -     |
    # evidence: ev-21aef38d87 src/article/article.controller.ts:73
    Then the comment is created

  # evidence: ev-4e79af475c src/article/article.controller.ts:81
  @command:DeleteComment @confidence:inferred
  Scenario: Delete the comment
    # evidence: ev-4e79af475c src/article/article.controller.ts:81
    Given an existing comment
    # evidence: ev-4e79af475c src/article/article.controller.ts:81
    When the user deletes the comment
    # evidence: ev-7fb16427c8 src/article/article.controller.ts:81
    Then the comment is deleted
