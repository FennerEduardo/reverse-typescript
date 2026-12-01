# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /v1/users, POST /v1/users, DELETE /v1/users/{userId}, GET /v1/users/{userId}, PATCH /v1/users/{userId}.

  # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
  @query:GetUsers @confidence:confirmed
  Scenario: Retrieve the users
    # evidence: ev-814990a850 src/routes/v1/user.route.js:12
    Given a signed-in user
    # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
    When the user retrieves the users
    # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
    Then the users is returned

  # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
  @query:GetUsers @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the users
    # evidence: ev-814990a850 src/routes/v1/user.route.js:12
    Given a user who is not signed in
    # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
    When the user retrieves the users
    # evidence: ev-814990a850 src/routes/v1/user.route.js:12
    Then the request is denied as unauthorized

  # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
  @command:CreateUser @confidence:strong
  Scenario: An unauthenticated user cannot create a user
    # evidence: ev-c08a64ad85 src/routes/v1/user.route.js:11
    Given a user who is not signed in
    # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
    When the user creates a user
    # evidence: ev-c08a64ad85 src/routes/v1/user.route.js:11
    Then the request is denied as unauthorized

  # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
  @command:DeleteUser @confidence:strong
  Scenario: An unauthenticated user cannot delete the user
    # evidence: ev-1b8e8a39cf src/routes/v1/user.route.js:18
    Given a user who is not signed in
    # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
    When the user deletes the user
    # evidence: ev-1b8e8a39cf src/routes/v1/user.route.js:18
    Then the request is denied as unauthorized

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:confirmed
  Scenario: Retrieve the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16
    Given a signed-in user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    And an existing user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    Then the user is returned

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16
    Given a user who is not signed in
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16
    Then the request is denied as unauthorized

  # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
  @command:UpdateUser @confidence:strong
  Scenario: An unauthenticated user cannot update the user
    # evidence: ev-f7855c69eb src/routes/v1/user.route.js:17
    Given a user who is not signed in
    # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
    When the user updates the user
    # evidence: ev-f7855c69eb src/routes/v1/user.route.js:17
    Then the request is denied as unauthorized
