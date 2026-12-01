# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /user, PUT /user, POST /users, DELETE /users/{slug}, POST /users/login.

  # evidence: ev-521a2f4b9f src/user/user.controller.ts:21
  @query:FindMe @confidence:inferred
  Scenario: Find a me
    # evidence: ev-521a2f4b9f src/user/user.controller.ts:21
    When the user finds a me
    # evidence: ev-de8929080e src/user/user.controller.ts:21
    Then the me is returned

  # evidence: ev-538759d2c2 src/user/user.controller.ts:26
  @command:UpdateUser @confidence:inferred
  Scenario: Update a user
    # evidence: ev-538759d2c2 src/user/user.controller.ts:26, ev-984ecce488 src/user/dto/update-user.dto.ts:1
    When the user updates a user with
      | field    | rules |
      | username | -     |
      | email    | -     |
      | bio      | -     |
      | image    | -     |
    # evidence: ev-b064c6aea3 src/user/user.controller.ts:26
    Then the user is updated

  # evidence: ev-56aa95587a src/user/user.controller.ts:31
  @command:CreateUser @confidence:inferred
  Scenario: Create a user
    # evidence: ev-4a1f76772f src/user/dto/create-user.dto.ts:3, ev-56aa95587a src/user/user.controller.ts:31
    When the user creates a user with
      | field    | rules    |
      | username | required |
      | email    | required |
      | password | required |
    # evidence: ev-6d2c752d19 src/user/user.controller.ts:31
    Then the user is created

  # evidence: ev-56aa95587a src/user/user.controller.ts:31
  @command:CreateUser @confidence:strong
  Scenario Outline: Creating a user is rejected when a field is invalid
    # evidence: ev-56aa95587a src/user/user.controller.ts:31
    When the user creates a user
    # evidence: ev-c7cfaa965a src/user/dto/create-user.dto.ts:8, ev-c97c311950 src/user/dto/create-user.dto.ts:11, ev-da253e99c3 src/user/dto/create-user.dto.ts:5
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem |
      # evidence: ev-c7cfaa965a src/user/dto/create-user.dto.ts:8
      | email    | missing |
      # evidence: ev-c97c311950 src/user/dto/create-user.dto.ts:11
      | password | missing |
      # evidence: ev-da253e99c3 src/user/dto/create-user.dto.ts:5
      | username | missing |

  # evidence: ev-56aa95587a src/user/user.controller.ts:31
  @command:CreateUser @confidence:inferred
  Scenario: Creating a user fails when the result is an error
    # evidence: ev-56aa95587a src/user/user.controller.ts:31
    When the user creates a user
    # evidence: ev-cf526e30f2 src/user/user.service.ts:49, ev-d003104129 src/user/user.service.ts:63
    Then the request fails as an error

  # evidence: ev-802b6345e8 src/user/user.controller.ts:37
  @command:DeleteUser @confidence:inferred
  Scenario: Delete the user
    # evidence: ev-802b6345e8 src/user/user.controller.ts:37
    Given an existing user
    # evidence: ev-802b6345e8 src/user/user.controller.ts:37
    When the user deletes the user
    # evidence: ev-2c8e378304 src/user/user.controller.ts:37
    Then the user is deleted

  # evidence: ev-420200f0f7 src/user/user.controller.ts:42
  @command:LoginUser @confidence:inferred
  Scenario: Login a user
    # evidence: ev-0ce186adcb src/user/dto/login-user.dto.ts:3, ev-420200f0f7 src/user/user.controller.ts:42
    When the user logins a user with
      | field    | rules    |
      | email    | required |
      | password | required |
    # evidence: ev-b06de52976 src/user/user.controller.ts:42
    Then the user is logged in

  # evidence: ev-420200f0f7 src/user/user.controller.ts:42
  @command:LoginUser @confidence:strong
  Scenario Outline: Logining a user is rejected when a field is invalid
    # evidence: ev-420200f0f7 src/user/user.controller.ts:42
    When the user logins a user
    # evidence: ev-3755cb1728 src/user/dto/login-user.dto.ts:8, ev-b2c4f155f7 src/user/dto/login-user.dto.ts:5
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem |
      # evidence: ev-b2c4f155f7 src/user/dto/login-user.dto.ts:5
      | email    | missing |
      # evidence: ev-3755cb1728 src/user/dto/login-user.dto.ts:8
      | password | missing |

  # evidence: ev-420200f0f7 src/user/user.controller.ts:42
  @command:LoginUser @confidence:inferred
  Scenario: Logining a user fails when the result is an error
    # evidence: ev-420200f0f7 src/user/user.controller.ts:42
    When the user logins a user
    # evidence: ev-28e4b0f1a4 src/user/user.controller.ts:48
    Then the request fails as an error
