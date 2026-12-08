# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /api/user, PUT /api/user, POST /api/users, POST /api/users/login.
  References: Article, Comment.

  # evidence: ev-d7535d8641 src/app/routes/auth/auth.controller.ts:45
  @query:ViewUserPage @confidence:strong
  Scenario: View the user page
    # evidence: ev-bacdf5adc5 src/app/routes/auth/auth.controller.ts:45
    Given a signed-in user
    # evidence: ev-d7535d8641 src/app/routes/auth/auth.controller.ts:45
    When the user views the user page
    # evidence: ev-d7535d8641 src/app/routes/auth/auth.controller.ts:45
    Then the user page is returned

  # evidence: ev-d7535d8641 src/app/routes/auth/auth.controller.ts:45
  @query:ViewUserPage @confidence:strong
  Scenario: An unauthenticated user cannot view the user page
    # evidence: ev-bacdf5adc5 src/app/routes/auth/auth.controller.ts:45
    Given a user who is not signed in
    # evidence: ev-d7535d8641 src/app/routes/auth/auth.controller.ts:45
    When the user views the user page
    # evidence: ev-bacdf5adc5 src/app/routes/auth/auth.controller.ts:45
    Then the request is denied as unauthorized

  # evidence: ev-9877d3ddb3 src/app/routes/auth/auth.controller.ts:61
  @command:UpdateUser @confidence:strong
  Scenario: An unauthenticated user cannot update a user
    # evidence: ev-a4007bee24 src/app/routes/auth/auth.controller.ts:61
    Given a user who is not signed in
    # evidence: ev-9877d3ddb3 src/app/routes/auth/auth.controller.ts:61
    When the user updates a user
    # evidence: ev-a4007bee24 src/app/routes/auth/auth.controller.ts:61
    Then the request is denied as unauthorized

  # evidence: ev-550fdafb14 src/app/routes/auth/auth.controller.ts:14
  @command:CreateUser @confidence:strong
  Scenario: Create a user
    # evidence: ev-550fdafb14 src/app/routes/auth/auth.controller.ts:14
    When the user creates a user
    # evidence: ev-1fda490a68 src/app/routes/auth/auth.controller.ts:17
    Then the user is created
