# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Article
Feature: Article
  Operations found in the code: GET /articles, POST /articles, DELETE /articles/{slug}, GET /articles/{slug}, PUT /articles/{slug}, DELETE /articles/{slug}/favorite, POST /articles/{slug}/favorite, GET /articles/feed.

  # evidence: ev-9286e79258 src/article/article.controller.ts:22
  @query:ListArticles @confidence:inferred
  Scenario: List the articles
    # evidence: ev-9286e79258 src/article/article.controller.ts:22
    When the user lists the articles
    # evidence: ev-8821f760d9 src/article/article.controller.ts:22
    Then the articles are returned

  # evidence: ev-f0dc25661c src/article/article.controller.ts:48
  @command:CreateArticle @confidence:inferred
  Scenario: Create an article
    # evidence: ev-5d587d8d89 src/article/dto/create-article.dto.ts:1, ev-f0dc25661c src/article/article.controller.ts:48
    When the user creates an article with
      | field       | rules |
      | title       | -     |
      | description | -     |
      | body        | -     |
      | tagList     | -     |
    # evidence: ev-df8b6d9962 src/article/article.controller.ts:48
    Then the article is created

  # evidence: ev-e50f0eda0c src/article/article.controller.ts:65
  @command:DeleteArticle @confidence:inferred
  Scenario: Delete the article
    # evidence: ev-e50f0eda0c src/article/article.controller.ts:65
    Given an existing article
    # evidence: ev-e50f0eda0c src/article/article.controller.ts:65
    When the user deletes the article
    # evidence: ev-17db3ea30d src/article/article.controller.ts:65
    Then the article is deleted

  # evidence: ev-175cdc6a60 src/article/article.controller.ts:38
  @query:GetArticle @confidence:inferred
  Scenario: Retrieve the article
    # evidence: ev-175cdc6a60 src/article/article.controller.ts:38
    Given an existing article
    # evidence: ev-175cdc6a60 src/article/article.controller.ts:38
    When the user retrieves the article
    # evidence: ev-ba90d64ef7 src/article/article.controller.ts:38
    Then the article is returned

  # evidence: ev-20c7f91fab src/article/article.controller.ts:56
  @command:UpdateArticle @confidence:inferred
  Scenario: Update the article
    # evidence: ev-20c7f91fab src/article/article.controller.ts:56
    Given an existing article
    # evidence: ev-20c7f91fab src/article/article.controller.ts:56, ev-5d587d8d89 src/article/dto/create-article.dto.ts:1
    When the user updates the article with
      | field       | rules |
      | title       | -     |
      | description | -     |
      | body        | -     |
      | tagList     | -     |
    # evidence: ev-315bf3308f src/article/article.controller.ts:56
    Then the article is updated

  # evidence: ev-31c546d2c6 src/article/article.controller.ts:98
  @command:DeleteArticleFavorite @confidence:inferred
  Scenario: Delete the article favorite
    # evidence: ev-31c546d2c6 src/article/article.controller.ts:98
    Given an existing article favorite
    # evidence: ev-31c546d2c6 src/article/article.controller.ts:98
    When the user deletes the article favorite
    # evidence: ev-175593cb9a src/article/article.controller.ts:98
    Then the article favorite is deleted

  # evidence: ev-ae6f88f0c7 src/article/article.controller.ts:90
  @command:FavoriteArticle @confidence:inferred
  Scenario: Favorite the article
    # evidence: ev-ae6f88f0c7 src/article/article.controller.ts:90
    Given an existing article
    # evidence: ev-ae6f88f0c7 src/article/article.controller.ts:90
    When the user favorites the article
    # evidence: ev-fed46313cf src/article/article.controller.ts:90
    Then the article is favorited

  # evidence: ev-19c086a9e7 src/article/article.controller.ts:30
  @query:GetFeed @confidence:inferred
  Scenario: Retrieve the feed
    # evidence: ev-19c086a9e7 src/article/article.controller.ts:30
    When the user retrieves the feed
    # evidence: ev-5981b8cadb src/article/article.controller.ts:30
    Then the feed is returned
