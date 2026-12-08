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
    # evidence: ev-814990a850 src/routes/v1/user.route.js:12, ev-e50a21c368 src/routes/v1/user.route.js:12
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

  # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
  @query:GetUsers @confidence:strong
  Scenario: A user without the getUsers permission cannot retrieve the users
    # evidence: ev-e50a21c368 src/routes/v1/user.route.js:12
    Given a user without the "getUsers" permission
    # evidence: ev-42698eab46 src/routes/v1/user.route.js:9
    When the user retrieves the users
    # evidence: ev-e50a21c368 src/routes/v1/user.route.js:12
    Then the request is denied as forbidden

  # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
  @command:CreateUser @confidence:confirmed
  Scenario: Create a user
    # evidence: ev-4a42e1e62b src/routes/v1/user.route.js:11, ev-c08a64ad85 src/routes/v1/user.route.js:11
    Given a signed-in user
    # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9, ev-c2f1a64ac6 src/routes/v1/user.route.js:11
    When the user creates a user with
      | field    | rules                             |
      | email    | string, required, email           |
      | password | string, required                  |
      | name     | string, required                  |
      | role     | enum user,admin, string, required |
    # evidence: ev-7808f8e215 src/controllers/user.controller.js:9
    Then the user is created

  # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
  @command:CreateUser @confidence:strong
  Scenario Outline: Creating a user is rejected when a field is invalid
    # evidence: ev-4a42e1e62b src/routes/v1/user.route.js:11, ev-c08a64ad85 src/routes/v1/user.route.js:11
    Given a signed-in user
    # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
    When the user creates a user
    # evidence: ev-2058c6e0ca src/routes/v1/user.route.js:11, ev-2e6707adce src/routes/v1/user.route.js:11, ev-4286e87698 src/routes/v1/user.route.js:11, ev-701c355fbb src/routes/v1/user.route.js:11, ev-7694169062 src/routes/v1/user.route.js:11, ev-872634de69 src/routes/v1/user.route.js:11, ev-a44d77605f src/routes/v1/user.route.js:11, ev-b8cb8c8fd6 src/routes/v1/user.route.js:11, ev-c200d818bc src/routes/v1/user.route.js:11, ev-ee1525525c src/routes/v1/user.route.js:11
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                       |
      # evidence: ev-4286e87698 src/routes/v1/user.route.js:11
      | email    | missing                       |
      # evidence: ev-701c355fbb src/routes/v1/user.route.js:11
      | email    | not a text                    |
      # evidence: ev-2058c6e0ca src/routes/v1/user.route.js:11
      | email    | not a valid email             |
      # evidence: ev-b8cb8c8fd6 src/routes/v1/user.route.js:11
      | name     | missing                       |
      # evidence: ev-7694169062 src/routes/v1/user.route.js:11
      | name     | not a text                    |
      # evidence: ev-2e6707adce src/routes/v1/user.route.js:11
      | password | missing                       |
      # evidence: ev-a44d77605f src/routes/v1/user.route.js:11
      | password | not a text                    |
      # evidence: ev-c200d818bc src/routes/v1/user.route.js:11
      | role     | missing                       |
      # evidence: ev-ee1525525c src/routes/v1/user.route.js:11
      | role     | not a text                    |
      # evidence: ev-872634de69 src/routes/v1/user.route.js:11
      | role     | not one of the allowed values |

  # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
  @command:CreateUser @confidence:strong
  Scenario: An unauthenticated user cannot create a user
    # evidence: ev-c08a64ad85 src/routes/v1/user.route.js:11
    Given a user who is not signed in
    # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
    When the user creates a user
    # evidence: ev-c08a64ad85 src/routes/v1/user.route.js:11
    Then the request is denied as unauthorized

  # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
  @command:CreateUser @confidence:strong
  Scenario: A user without the manageUsers permission cannot create a user
    # evidence: ev-4a42e1e62b src/routes/v1/user.route.js:11
    Given a user without the "manageUsers" permission
    # evidence: ev-4ed4bb123e src/routes/v1/user.route.js:9
    When the user creates a user
    # evidence: ev-4a42e1e62b src/routes/v1/user.route.js:11
    Then the request is denied as forbidden

  # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
  @command:DeleteUser @confidence:confirmed
  Scenario: Delete the user
    # evidence: ev-1b8e8a39cf src/routes/v1/user.route.js:18, ev-e68fc2c2ad src/routes/v1/user.route.js:18
    Given a signed-in user
    # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
    And an existing user
    # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
    When the user deletes the user
    # evidence: ev-8541f2204e src/controllers/user.controller.js:34
    Then the user is deleted

  # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
  @command:DeleteUser @confidence:strong
  Scenario: An unauthenticated user cannot delete the user
    # evidence: ev-1b8e8a39cf src/routes/v1/user.route.js:18
    Given a user who is not signed in
    # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
    When the user deletes the user
    # evidence: ev-1b8e8a39cf src/routes/v1/user.route.js:18
    Then the request is denied as unauthorized

  # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
  @command:DeleteUser @confidence:strong
  Scenario: A user without the manageUsers permission cannot delete the user
    # evidence: ev-e68fc2c2ad src/routes/v1/user.route.js:18
    Given a user without the "manageUsers" permission
    # evidence: ev-ebdadf0c46 src/routes/v1/user.route.js:14
    When the user deletes the user
    # evidence: ev-e68fc2c2ad src/routes/v1/user.route.js:18
    Then the request is denied as forbidden

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:confirmed
  Scenario: Retrieve the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16, ev-c90543f2aa src/routes/v1/user.route.js:16
    Given a signed-in user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    And an existing user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    Then the user is returned

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:inferred
  Scenario: Retrieving the user fails when the result is an error
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16, ev-c90543f2aa src/routes/v1/user.route.js:16
    Given a signed-in user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    And an existing user
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-5810b339d0 src/controllers/user.controller.js:21
    Then the request fails as an error

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16
    Given a user who is not signed in
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-1efff5776a src/routes/v1/user.route.js:16
    Then the request is denied as unauthorized

  # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
  @query:GetUser @confidence:strong
  Scenario: A user without the getUsers permission cannot retrieve the user
    # evidence: ev-c90543f2aa src/routes/v1/user.route.js:16
    Given a user without the "getUsers" permission
    # evidence: ev-7d0fb966b5 src/routes/v1/user.route.js:14
    When the user retrieves the user
    # evidence: ev-c90543f2aa src/routes/v1/user.route.js:16
    Then the request is denied as forbidden

  # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
  @command:UpdateUser @confidence:strong
  Scenario Outline: Updating the user is rejected when a field is invalid
    # evidence: ev-cc1a17dfab src/routes/v1/user.route.js:17, ev-f7855c69eb src/routes/v1/user.route.js:17
    Given a signed-in user
    # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
    When the user updates the user
    # evidence: ev-3a74a71121 src/routes/v1/user.route.js:17, ev-7d1829a570 src/routes/v1/user.route.js:17, ev-c21fe243f9 src/routes/v1/user.route.js:17, ev-dde5dcfe0b src/routes/v1/user.route.js:17
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem           |
      # evidence: ev-3a74a71121 src/routes/v1/user.route.js:17
      | email    | not a text        |
      # evidence: ev-dde5dcfe0b src/routes/v1/user.route.js:17
      | email    | not a valid email |
      # evidence: ev-c21fe243f9 src/routes/v1/user.route.js:17
      | name     | not a text        |
      # evidence: ev-7d1829a570 src/routes/v1/user.route.js:17
      | password | not a text        |

  # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
  @command:UpdateUser @confidence:strong
  Scenario: An unauthenticated user cannot update the user
    # evidence: ev-f7855c69eb src/routes/v1/user.route.js:17
    Given a user who is not signed in
    # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
    When the user updates the user
    # evidence: ev-f7855c69eb src/routes/v1/user.route.js:17
    Then the request is denied as unauthorized

  # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
  @command:UpdateUser @confidence:strong
  Scenario: A user without the manageUsers permission cannot update the user
    # evidence: ev-cc1a17dfab src/routes/v1/user.route.js:17
    Given a user without the "manageUsers" permission
    # evidence: ev-226b3f6e66 src/routes/v1/user.route.js:14
    When the user updates the user
    # evidence: ev-cc1a17dfab src/routes/v1/user.route.js:17
    Then the request is denied as forbidden
