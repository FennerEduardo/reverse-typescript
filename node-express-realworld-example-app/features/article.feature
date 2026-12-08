# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Article
Feature: Article
  Operations found in the code: GET /api/articles, POST /api/articles, DELETE /api/articles/{slug}, GET /api/articles/{slug}, PUT /api/articles/{slug}, DELETE /api/articles/{slug}/favorite, POST /api/articles/{slug}/favorite, GET /api/articles/feed.
  References: Comment, Tag, User.

  # evidence: ev-0682f8fba9 src/app/routes/article/article.controller.ts:30
  @query:ListArticles @confidence:strong
  Scenario: List the articles
    # evidence: ev-884e98559b src/app/routes/article/article.controller.ts:30
    Given a signed-in user
    # evidence: ev-0682f8fba9 src/app/routes/article/article.controller.ts:30
    When the user lists the articles
    # evidence: ev-0682f8fba9 src/app/routes/article/article.controller.ts:30
    Then the articles are returned

  # evidence: ev-0682f8fba9 src/app/routes/article/article.controller.ts:30
  @query:ListArticles @confidence:strong
  Scenario: An unauthenticated user cannot list the articles
    # evidence: ev-884e98559b src/app/routes/article/article.controller.ts:30
    Given a user who is not signed in
    # evidence: ev-0682f8fba9 src/app/routes/article/article.controller.ts:30
    When the user lists the articles
    # evidence: ev-884e98559b src/app/routes/article/article.controller.ts:30
    Then the request is denied as unauthorized

  # evidence: ev-fa0bcd879c src/app/routes/article/article.controller.ts:71
  @command:CreateArticle @confidence:strong
  Scenario: Create an article
    # evidence: ev-66d36e0754 src/app/routes/article/article.controller.ts:71
    Given a signed-in user
    # evidence: ev-fa0bcd879c src/app/routes/article/article.controller.ts:71
    When the user creates an article
    # evidence: ev-6607fbea18 src/app/routes/article/article.controller.ts:74
    Then the article is created

  # evidence: ev-fa0bcd879c src/app/routes/article/article.controller.ts:71
  @command:CreateArticle @confidence:strong
  Scenario: An unauthenticated user cannot create an article
    # evidence: ev-66d36e0754 src/app/routes/article/article.controller.ts:71
    Given a user who is not signed in
    # evidence: ev-fa0bcd879c src/app/routes/article/article.controller.ts:71
    When the user creates an article
    # evidence: ev-66d36e0754 src/app/routes/article/article.controller.ts:71
    Then the request is denied as unauthorized

  # evidence: ev-790199bcab src/app/routes/article/article.controller.ts:129
  @command:DeleteArticle @confidence:strong
  Scenario: Delete the article
    # evidence: ev-307955337a src/app/routes/article/article.controller.ts:131
    Given a signed-in user
    # evidence: ev-790199bcab src/app/routes/article/article.controller.ts:129
    And an existing article
    # evidence: ev-790199bcab src/app/routes/article/article.controller.ts:129
    When the user deletes the article
    # evidence: ev-96a881dd6d src/app/routes/article/article.controller.ts:135
    Then the article is deleted

  # evidence: ev-790199bcab src/app/routes/article/article.controller.ts:129
  @command:DeleteArticle @confidence:strong
  Scenario: An unauthenticated user cannot delete the article
    # evidence: ev-307955337a src/app/routes/article/article.controller.ts:131
    Given a user who is not signed in
    # evidence: ev-790199bcab src/app/routes/article/article.controller.ts:129
    When the user deletes the article
    # evidence: ev-307955337a src/app/routes/article/article.controller.ts:131
    Then the request is denied as unauthorized

  # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
  @query:GetArticle @confidence:strong
  Scenario: Retrieve the article
    # evidence: ev-508045f5aa src/app/routes/article/article.controller.ts:89
    Given a signed-in user
    # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
    And an existing article
    # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
    When the user retrieves the article
    # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
    Then the article is returned

  # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
  @query:GetArticle @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the article
    # evidence: ev-508045f5aa src/app/routes/article/article.controller.ts:89
    Given a user who is not signed in
    # evidence: ev-e60cf78f53 src/app/routes/article/article.controller.ts:87
    When the user retrieves the article
    # evidence: ev-508045f5aa src/app/routes/article/article.controller.ts:89
    Then the request is denied as unauthorized

  # evidence: ev-78832810f0 src/app/routes/article/article.controller.ts:110
  @command:UpdateArticle @confidence:strong
  Scenario: An unauthenticated user cannot update the article
    # evidence: ev-c8b6e227e9 src/app/routes/article/article.controller.ts:112
    Given a user who is not signed in
    # evidence: ev-78832810f0 src/app/routes/article/article.controller.ts:110
    When the user updates the article
    # evidence: ev-c8b6e227e9 src/app/routes/article/article.controller.ts:112
    Then the request is denied as unauthorized

  # evidence: ev-7b22d3f359 src/app/routes/article/article.controller.ts:230
  @command:DeleteArticleFavorite @confidence:strong
  Scenario: An unauthenticated user cannot delete the article favorite
    # evidence: ev-3ec87d2a50 src/app/routes/article/article.controller.ts:232
    Given a user who is not signed in
    # evidence: ev-7b22d3f359 src/app/routes/article/article.controller.ts:230
    When the user deletes the article favorite
    # evidence: ev-3ec87d2a50 src/app/routes/article/article.controller.ts:232
    Then the request is denied as unauthorized

  # evidence: ev-3d2dd17ee5 src/app/routes/article/article.controller.ts:210
  @command:FavoriteArticle @confidence:strong
  Scenario: An unauthenticated user cannot favorite the article
    # evidence: ev-c0e44b2e33 src/app/routes/article/article.controller.ts:212
    Given a user who is not signed in
    # evidence: ev-3d2dd17ee5 src/app/routes/article/article.controller.ts:210
    When the user favorites the article
    # evidence: ev-c0e44b2e33 src/app/routes/article/article.controller.ts:212
    Then the request is denied as unauthorized

  # evidence: ev-9f188e6071 src/app/routes/article/article.controller.ts:45
  @query:ListFeedArticles @confidence:strong
  Scenario: List the feed articles
    # evidence: ev-98b39d5406 src/app/routes/article/article.controller.ts:47
    Given a signed-in user
    # evidence: ev-9f188e6071 src/app/routes/article/article.controller.ts:45
    When the user lists the feed articles
    # evidence: ev-9f188e6071 src/app/routes/article/article.controller.ts:45
    Then the feed articles are returned

  # evidence: ev-9f188e6071 src/app/routes/article/article.controller.ts:45
  @query:ListFeedArticles @confidence:strong
  Scenario: An unauthenticated user cannot list the feed articles
    # evidence: ev-98b39d5406 src/app/routes/article/article.controller.ts:47
    Given a user who is not signed in
    # evidence: ev-9f188e6071 src/app/routes/article/article.controller.ts:45
    When the user lists the feed articles
    # evidence: ev-98b39d5406 src/app/routes/article/article.controller.ts:47
    Then the request is denied as unauthorized
