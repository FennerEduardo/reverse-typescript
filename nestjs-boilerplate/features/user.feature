# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /users, POST /users, DELETE /users/{id}, GET /users/{id}, PATCH /users/{id}.

  # evidence: ev-b4ca550744 src/users/users.controller.ts:62
  @query:ListUsers @confidence:strong
  Scenario: List the users
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-b4ca550744 src/users/users.controller.ts:62
    When the user lists the users
    # evidence: ev-fcddf0f91b src/users/users.controller.ts:62
    Then the users are returned

  # evidence: ev-b4ca550744 src/users/users.controller.ts:62
  @query:ListUsers @confidence:strong
  Scenario: An unauthenticated user cannot list the users
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Given a user who is not signed in
    # evidence: ev-b4ca550744 src/users/users.controller.ts:62
    When the user lists the users
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Then the request is denied as unauthorized

  # evidence: ev-b4ca550744 src/users/users.controller.ts:62
  @query:ListUsers @confidence:strong
  Scenario: A user without the RoleEnum.admin role cannot list the users
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Given a user without the "RoleEnum.admin" role
    # evidence: ev-b4ca550744 src/users/users.controller.ts:62
    When the user lists the users
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Then the request is denied as forbidden

  # evidence: ev-14bed71199 src/users/users.controller.ts:50
  @command:CreateUser @confidence:strong
  Scenario: Create a user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-0939b77030 src/users/dto/create-user.dto.ts:19, ev-14bed71199 src/users/users.controller.ts:50
    When the user creates a user with
      | field     | rules           |
      | email     | required, email |
      | password  | minLength       |
      | provider  | -               |
      | socialId  | -               |
      | firstName | required        |
      | lastName  | required        |
      | photo     | -               |
      | role      | -               |
      | status    | -               |
    # evidence: ev-a077026480 src/users/users.controller.ts:50
    Then the user is created

  # evidence: ev-14bed71199 src/users/users.controller.ts:50
  @command:CreateUser @confidence:strong
  Scenario Outline: Creating a user is rejected when a field is invalid
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-14bed71199 src/users/users.controller.ts:50
    When the user creates a user
    # evidence: ev-3ab3bef06c src/users/dto/create-user.dto.ts:23, ev-7d89efa0b5 src/users/dto/create-user.dto.ts:39, ev-98e411ebfe src/users/dto/create-user.dto.ts:27, ev-d3e37a4c0e src/users/dto/create-user.dto.ts:35, ev-dcfd34da6b src/users/dto/create-user.dto.ts:22
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field      | problem                      |
      # evidence: ev-dcfd34da6b src/users/dto/create-user.dto.ts:22
      | email      | missing                      |
      # evidence: ev-3ab3bef06c src/users/dto/create-user.dto.ts:23
      | email      | not a valid email            |
      # evidence: ev-d3e37a4c0e src/users/dto/create-user.dto.ts:35
      | first name | missing                      |
      # evidence: ev-7d89efa0b5 src/users/dto/create-user.dto.ts:39
      | last name  | missing                      |
      # evidence: ev-98e411ebfe src/users/dto/create-user.dto.ts:27
      | password   | not long enough (at least 6) |

  # evidence: ev-14bed71199 src/users/users.controller.ts:50
  @command:CreateUser @confidence:strong
  Scenario: An unauthenticated user cannot create a user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Given a user who is not signed in
    # evidence: ev-14bed71199 src/users/users.controller.ts:50
    When the user creates a user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Then the request is denied as unauthorized

  # evidence: ev-14bed71199 src/users/users.controller.ts:50
  @command:CreateUser @confidence:strong
  Scenario: A user without the RoleEnum.admin role cannot create a user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Given a user without the "RoleEnum.admin" role
    # evidence: ev-14bed71199 src/users/users.controller.ts:50
    When the user creates a user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Then the request is denied as forbidden

  # evidence: ev-14bed71199 src/users/users.controller.ts:50
  @command:CreateUser @confidence:strong
  Scenario: Creating a user is rejected when the input is invalid
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-14bed71199 src/users/users.controller.ts:50
    When the user creates a user
    # evidence: ev-1520c98ded src/users/users.service.ts:102, ev-1ef68d7b91 src/users/users.service.ts:78, ev-2bd2e2b976 src/users/users.service.ts:46, ev-66047b586e src/users/users.service.ts:63, ev-6bbe347b77 src/users/users.service.ts:82, ev-92b71c4425 src/users/users.service.ts:42, ev-e1c195963d src/users/users.service.ts:98, ev-f36454f84d src/users/users.service.ts:59
    Then the request is rejected as invalid

  # evidence: ev-45798ce100 src/users/users.controller.ts:129
  @command:DeleteUser @confidence:strong
  Scenario: Delete the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-45798ce100 src/users/users.controller.ts:129
    And an existing user
    # evidence: ev-45798ce100 src/users/users.controller.ts:129
    When the user deletes the user
    # evidence: ev-7412b3778a src/users/users.controller.ts:129
    Then the user is deleted

  # evidence: ev-45798ce100 src/users/users.controller.ts:129
  @command:DeleteUser @confidence:strong
  Scenario: An unauthenticated user cannot delete the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Given a user who is not signed in
    # evidence: ev-45798ce100 src/users/users.controller.ts:129
    When the user deletes the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Then the request is denied as unauthorized

  # evidence: ev-45798ce100 src/users/users.controller.ts:129
  @command:DeleteUser @confidence:strong
  Scenario: A user without the RoleEnum.admin role cannot delete the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Given a user without the "RoleEnum.admin" role
    # evidence: ev-45798ce100 src/users/users.controller.ts:129
    When the user deletes the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Then the request is denied as forbidden

  # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
  @query:GetUser @confidence:strong
  Scenario: Retrieve the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
    And an existing user
    # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
    When the user retrieves the user
    # evidence: ev-78cdd5e172 src/users/users.controller.ts:92
    Then the user is returned

  # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
  @query:GetUser @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Given a user who is not signed in
    # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
    When the user retrieves the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Then the request is denied as unauthorized

  # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
  @query:GetUser @confidence:strong
  Scenario: A user without the RoleEnum.admin role cannot retrieve the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Given a user without the "RoleEnum.admin" role
    # evidence: ev-6599ce15e5 src/users/users.controller.ts:92
    When the user retrieves the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Then the request is denied as forbidden

  # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
  @command:UpdateUser @confidence:strong
  Scenario: Update the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
    And an existing user
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109, ev-e1ea42f002 src/users/dto/update-user.dto.ts:11
    When the user updates the user with
      | field     | rules     |
      | email     | email     |
      | password  | minLength |
      | provider  | -         |
      | socialId  | -         |
      | firstName | -         |
      | lastName  | -         |
      | photo     | -         |
      | role      | -         |
      | status    | -         |
    # evidence: ev-dbe38be075 src/users/users.controller.ts:109
    Then the user is updated

  # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
  @command:UpdateUser @confidence:strong
  Scenario Outline: Updating the user is rejected when a field is invalid
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
    When the user updates the user
    # evidence: ev-1b49436bf2 src/users/dto/update-user.dto.ts:20, ev-bdb5fe3784 src/users/dto/update-user.dto.ts:15
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                      |
      # evidence: ev-bdb5fe3784 src/users/dto/update-user.dto.ts:15
      | email    | not a valid email            |
      # evidence: ev-1b49436bf2 src/users/dto/update-user.dto.ts:20
      | password | not long enough (at least 6) |

  # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
  @command:UpdateUser @confidence:strong
  Scenario: An unauthenticated user cannot update the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Given a user who is not signed in
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
    When the user updates the user
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41
    Then the request is denied as unauthorized

  # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
  @command:UpdateUser @confidence:strong
  Scenario: A user without the RoleEnum.admin role cannot update the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Given a user without the "RoleEnum.admin" role
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
    When the user updates the user
    # evidence: ev-f235500cb0 src/users/users.controller.ts:40
    Then the request is denied as forbidden

  # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
  @command:UpdateUser @confidence:strong
  Scenario: Updating the user is rejected when the input is invalid
    # evidence: ev-4723a2cc27 src/users/users.controller.ts:41, ev-f235500cb0 src/users/users.controller.ts:40
    Given a signed-in user
    # evidence: ev-3c41d788d4 src/users/users.controller.ts:109
    When the user updates the user
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-89f0408d77 src/users/users.service.ts:217, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid
