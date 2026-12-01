# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Auth
Feature: Auth
  Operations found in the code: POST /auth/email/confirm, POST /auth/email/confirm/new, POST /auth/email/login, POST /auth/email/register, POST /auth/forgot/password, POST /auth/logout, DELETE /auth/me, GET /auth/me, PATCH /auth/me, POST /auth/refresh, POST /auth/reset/password.

  # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
  @command:ConfirmEmail @confidence:strong
  Scenario: Confirm an email
    # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57, ev-8248d1f669 src/auth/dto/auth-confirm-email.dto.ts:4
    When the user confirms an email with
      | field | rules    |
      | hash  | required |
    # evidence: ev-663e2039bc src/auth/auth.controller.ts:57
    Then the email is confirmed

  # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
  @command:ConfirmEmail @confidence:strong
  Scenario: Confirming an email is rejected when hash is missing
    # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
    When the user confirms an email
    # evidence: ev-0b3a062f67 src/auth/dto/auth-confirm-email.dto.ts:6
    Then the request is rejected because the hash is missing

  # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
  @command:ConfirmEmail @confidence:strong
  Scenario: Confirming an email fails when the email does not exist
    # evidence: ev-80e7445fc8 src/auth/auth.service.ts:259
    Given an email that does not exist
    # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
    When the user confirms an email
    # evidence: ev-80e7445fc8 src/auth/auth.service.ts:259
    Then the request fails as not found

  # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
  @command:ConfirmEmail @confidence:strong
  Scenario: Confirming an email is rejected when the input is invalid
    # evidence: ev-2fe23a757a src/auth/auth.controller.ts:57
    When the user confirms an email
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-89f0408d77 src/users/users.service.ts:217, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid

  # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
  @command:ConfirmNewEmail @confidence:strong
  Scenario: Confirm a new email
    # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65, ev-8248d1f669 src/auth/dto/auth-confirm-email.dto.ts:4
    When the user confirms a new email with
      | field | rules    |
      | hash  | required |
    # evidence: ev-f114972288 src/auth/auth.controller.ts:65
    Then the new email is confirmed

  # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
  @command:ConfirmNewEmail @confidence:strong
  Scenario: Confirming a new email is rejected when hash is missing
    # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
    When the user confirms a new email
    # evidence: ev-0b3a062f67 src/auth/dto/auth-confirm-email.dto.ts:6
    Then the request is rejected because the hash is missing

  # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
  @command:ConfirmNewEmail @confidence:strong
  Scenario: Confirming a new email fails when the new email does not exist
    # evidence: ev-6e2fcf9361 src/auth/auth.service.ts:304
    Given a new email that does not exist
    # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
    When the user confirms a new email
    # evidence: ev-6e2fcf9361 src/auth/auth.service.ts:304
    Then the request fails as not found

  # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
  @command:ConfirmNewEmail @confidence:strong
  Scenario: Confirming a new email is rejected when the input is invalid
    # evidence: ev-7e8e324565 src/auth/auth.controller.ts:65
    When the user confirms a new email
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-89f0408d77 src/users/users.service.ts:217, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid

  # evidence: ev-8c9ba9e69a src/auth/auth.controller.ts:39
  @command:LoginAuth @confidence:strong
  Scenario: Login an auth
    # evidence: ev-6208ecea75 src/auth/dto/auth-email-login.dto.ts:6, ev-8c9ba9e69a src/auth/auth.controller.ts:39
    When the user logins an auth with
      | field    | rules           |
      | email    | email, required |
      | password | required        |
    # evidence: ev-2d1d2707cd src/auth/auth.controller.ts:39
    Then the auth is logged in

  # evidence: ev-8c9ba9e69a src/auth/auth.controller.ts:39
  @command:LoginAuth @confidence:strong
  Scenario Outline: Logining an auth is rejected when a field is invalid
    # evidence: ev-8c9ba9e69a src/auth/auth.controller.ts:39
    When the user logins an auth
    # evidence: ev-29e87eaeb1 src/auth/dto/auth-email-login.dto.ts:10, ev-8dc4d0133a src/auth/dto/auth-email-login.dto.ts:9, ev-bb0f0b41c6 src/auth/dto/auth-email-login.dto.ts:14
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem           |
      # evidence: ev-29e87eaeb1 src/auth/dto/auth-email-login.dto.ts:10
      | email    | missing           |
      # evidence: ev-8dc4d0133a src/auth/dto/auth-email-login.dto.ts:9
      | email    | not a valid email |
      # evidence: ev-bb0f0b41c6 src/auth/dto/auth-email-login.dto.ts:14
      | password | missing           |

  # evidence: ev-16a42be91f src/auth/auth.controller.ts:51
  @command:RegisterAuth @confidence:strong
  Scenario: Register an auth
    # evidence: ev-16a42be91f src/auth/auth.controller.ts:51, ev-93e8a98092 src/auth/dto/auth-register-login.dto.ts:6
    When the user registers an auth with
      | field     | rules     |
      | email     | email     |
      | password  | minLength |
      | firstName | required  |
      | lastName  | required  |
    # evidence: ev-e8753cecc8 src/auth/auth.controller.ts:51
    Then the auth is registered

  # evidence: ev-16a42be91f src/auth/auth.controller.ts:51
  @command:RegisterAuth @confidence:strong
  Scenario Outline: Registering an auth is rejected when a field is invalid
    # evidence: ev-16a42be91f src/auth/auth.controller.ts:51
    When the user registers an auth
    # evidence: ev-1f8b16a47f src/auth/dto/auth-register-login.dto.ts:17, ev-59c6d5ba89 src/auth/dto/auth-register-login.dto.ts:13, ev-71bf69e396 src/auth/dto/auth-register-login.dto.ts:9, ev-b121b620e3 src/auth/dto/auth-register-login.dto.ts:21
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field      | problem                      |
      # evidence: ev-71bf69e396 src/auth/dto/auth-register-login.dto.ts:9
      | email      | not a valid email            |
      # evidence: ev-1f8b16a47f src/auth/dto/auth-register-login.dto.ts:17
      | first name | missing                      |
      # evidence: ev-b121b620e3 src/auth/dto/auth-register-login.dto.ts:21
      | last name  | missing                      |
      # evidence: ev-59c6d5ba89 src/auth/dto/auth-register-login.dto.ts:13
      | password   | not long enough (at least 6) |

  # evidence: ev-16a42be91f src/auth/auth.controller.ts:51
  @command:RegisterAuth @confidence:strong
  Scenario: Registering an auth is rejected when the input is invalid
    # evidence: ev-16a42be91f src/auth/auth.controller.ts:51
    When the user registers an auth
    # evidence: ev-1520c98ded src/users/users.service.ts:102, ev-1ef68d7b91 src/users/users.service.ts:78, ev-2bd2e2b976 src/users/users.service.ts:46, ev-66047b586e src/users/users.service.ts:63, ev-6bbe347b77 src/users/users.service.ts:82, ev-92b71c4425 src/users/users.service.ts:42, ev-e1c195963d src/users/users.service.ts:98, ev-f36454f84d src/users/users.service.ts:59
    Then the request is rejected as invalid

  # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73
  @command:CreateAuth @confidence:strong
  Scenario: Create an auth
    # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73, ev-f6d37634d4 src/auth/dto/auth-forgot-password.dto.ts:6
    When the user creates an auth with
      | field | rules |
      | email | email |
    # evidence: ev-76ae1a0d8e src/auth/auth.controller.ts:73
    Then the auth is created

  # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73
  @command:CreateAuth @confidence:strong
  Scenario: Creating an auth is rejected when email is not a valid email
    # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73
    When the user creates an auth
    # evidence: ev-48a7c2f87a src/auth/dto/auth-forgot-password.dto.ts:9
    Then the request is rejected because the email is not a valid email

  # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73
  @command:CreateAuth @confidence:strong
  Scenario: Creating an auth is rejected when the input is invalid
    # evidence: ev-1d14f01ec1 src/auth/auth.controller.ts:73
    When the user creates an auth
    # evidence: ev-5cdaa9d6d2 src/auth/auth.service.ts:322
    Then the request is rejected as invalid

  # evidence: ev-2d8bf7c4ce src/auth/auth.controller.ts:125
  @command:LogoutAuth @confidence:strong
  Scenario: Logout an auth
    # evidence: ev-39691450ca src/auth/auth.controller.ts:127
    Given a signed-in user
    # evidence: ev-2d8bf7c4ce src/auth/auth.controller.ts:125
    When the user logouts an auth
    # evidence: ev-c8a81d84a9 src/auth/auth.controller.ts:125
    Then the auth is logged out

  # evidence: ev-2d8bf7c4ce src/auth/auth.controller.ts:125
  @command:LogoutAuth @confidence:strong
  Scenario: An unauthenticated user cannot logout an auth
    # evidence: ev-39691450ca src/auth/auth.controller.ts:127
    Given a user who is not signed in
    # evidence: ev-2d8bf7c4ce src/auth/auth.controller.ts:125
    When the user logouts an auth
    # evidence: ev-39691450ca src/auth/auth.controller.ts:127
    Then the request is denied as unauthorized

  # evidence: ev-e82b8b54d0 src/auth/auth.controller.ts:154
  @command:DeleteAuth @confidence:strong
  Scenario: Delete an auth
    # evidence: ev-94f1d80b59 src/auth/auth.controller.ts:156
    Given a signed-in user
    # evidence: ev-e82b8b54d0 src/auth/auth.controller.ts:154
    When the user deletes an auth
    # evidence: ev-27ec7b9ca3 src/auth/auth.controller.ts:154
    Then the auth is deleted

  # evidence: ev-e82b8b54d0 src/auth/auth.controller.ts:154
  @command:DeleteAuth @confidence:strong
  Scenario: An unauthenticated user cannot delete an auth
    # evidence: ev-94f1d80b59 src/auth/auth.controller.ts:156
    Given a user who is not signed in
    # evidence: ev-e82b8b54d0 src/auth/auth.controller.ts:154
    When the user deletes an auth
    # evidence: ev-94f1d80b59 src/auth/auth.controller.ts:156
    Then the request is denied as unauthorized

  # evidence: ev-d6ab5b0982 src/auth/auth.controller.ts:90
  @query:ListAuths @confidence:strong
  Scenario: List the auths
    # evidence: ev-7b0a58d2af src/auth/auth.controller.ts:95
    Given a signed-in user
    # evidence: ev-d6ab5b0982 src/auth/auth.controller.ts:90
    When the user lists the auths
    # evidence: ev-8a82c83f19 src/auth/auth.controller.ts:90
    Then the auths are returned

  # evidence: ev-d6ab5b0982 src/auth/auth.controller.ts:90
  @query:ListAuths @confidence:strong
  Scenario: An unauthenticated user cannot list the auths
    # evidence: ev-7b0a58d2af src/auth/auth.controller.ts:95
    Given a user who is not signed in
    # evidence: ev-d6ab5b0982 src/auth/auth.controller.ts:90
    When the user lists the auths
    # evidence: ev-7b0a58d2af src/auth/auth.controller.ts:95
    Then the request is denied as unauthorized

  # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
  @command:UpdateAuth @confidence:strong
  Scenario: Update an auth
    # evidence: ev-6a64649ae4 src/auth/auth.controller.ts:142
    Given a signed-in user
    # evidence: ev-4be2ee2131 src/auth/dto/auth-update.dto.ts:7, ev-6b91017075 src/auth/auth.controller.ts:137
    When the user updates an auth with
      | field       | rules               |
      | photo       | -                   |
      | firstName   | required            |
      | lastName    | required            |
      | email       | required, email     |
      | password    | required, minLength |
      | oldPassword | required            |
    # evidence: ev-24dea948c1 src/auth/auth.controller.ts:137
    Then the auth is updated

  # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
  @command:UpdateAuth @confidence:strong
  Scenario Outline: Updating an auth is rejected when a field is invalid
    # evidence: ev-6a64649ae4 src/auth/auth.controller.ts:142
    Given a signed-in user
    # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
    When the user updates an auth
    # evidence: ev-21dcfa1535 src/auth/dto/auth-update.dto.ts:24, ev-2b91affa1a src/auth/dto/auth-update.dto.ts:19, ev-3a39ec9657 src/auth/dto/auth-update.dto.ts:14, ev-3f1cc691a0 src/auth/dto/auth-update.dto.ts:37, ev-441e6fcaf8 src/auth/dto/auth-update.dto.ts:25, ev-9b1dba2545 src/auth/dto/auth-update.dto.ts:31, ev-e177ee283d src/auth/dto/auth-update.dto.ts:32
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field        | problem                      |
      # evidence: ev-21dcfa1535 src/auth/dto/auth-update.dto.ts:24
      | email        | missing                      |
      # evidence: ev-441e6fcaf8 src/auth/dto/auth-update.dto.ts:25
      | email        | not a valid email            |
      # evidence: ev-3a39ec9657 src/auth/dto/auth-update.dto.ts:14
      | first name   | missing                      |
      # evidence: ev-2b91affa1a src/auth/dto/auth-update.dto.ts:19
      | last name    | missing                      |
      # evidence: ev-3f1cc691a0 src/auth/dto/auth-update.dto.ts:37
      | old password | missing                      |
      # evidence: ev-9b1dba2545 src/auth/dto/auth-update.dto.ts:31
      | password     | missing                      |
      # evidence: ev-e177ee283d src/auth/dto/auth-update.dto.ts:32
      | password     | not long enough (at least 6) |

  # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
  @command:UpdateAuth @confidence:strong
  Scenario: An unauthenticated user cannot update an auth
    # evidence: ev-6a64649ae4 src/auth/auth.controller.ts:142
    Given a user who is not signed in
    # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
    When the user updates an auth
    # evidence: ev-6a64649ae4 src/auth/auth.controller.ts:142
    Then the request is denied as unauthorized

  # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
  @command:UpdateAuth @confidence:strong
  Scenario: Updating an auth is rejected when the input is invalid
    # evidence: ev-6a64649ae4 src/auth/auth.controller.ts:142
    Given a signed-in user
    # evidence: ev-6b91017075 src/auth/auth.controller.ts:137
    When the user updates an auth
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-04b2a373a8 src/auth/auth.service.ts:483, ev-0c274b5670 src/users/users.service.ts:232, ev-179189de10 src/auth/auth.service.ts:432, ev-31be67bc51 src/auth/auth.service.ts:441, ev-89f0408d77 src/users/users.service.ts:217, ev-a7344c8dd8 src/users/users.service.ts:197, ev-a8da4eeb78 src/auth/auth.service.ts:451, ev-bddc3239be src/auth/auth.service.ts:465, ev-c74d3cb2a1 src/auth/auth.service.ts:442, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-dc7c45e73e src/auth/auth.service.ts:480, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid

  # evidence: ev-e4a2fc96d3 src/auth/auth.controller.ts:106
  @command:RefreshAuth @confidence:strong
  Scenario: Refresh an auth
    # evidence: ev-07494de54f src/auth/auth.service.ts:536, ev-799587ea67 src/auth/auth.service.ts:542, ev-98f4adb03a src/auth/auth.controller.ts:114
    Given a signed-in user
    # evidence: ev-e4a2fc96d3 src/auth/auth.controller.ts:106
    When the user refreshes an auth
    # evidence: ev-1ccba98fdf src/auth/auth.controller.ts:106
    Then the auth is refreshed

  # evidence: ev-e4a2fc96d3 src/auth/auth.controller.ts:106
  @command:RefreshAuth @confidence:strong
  Scenario: An unauthenticated user cannot refresh an auth
    # evidence: ev-07494de54f src/auth/auth.service.ts:536, ev-799587ea67 src/auth/auth.service.ts:542, ev-98f4adb03a src/auth/auth.controller.ts:114
    Given a user who is not signed in
    # evidence: ev-e4a2fc96d3 src/auth/auth.controller.ts:106
    When the user refreshes an auth
    # evidence: ev-07494de54f src/auth/auth.service.ts:536, ev-799587ea67 src/auth/auth.service.ts:542, ev-98f4adb03a src/auth/auth.controller.ts:114
    Then the request is denied as unauthorized

  # evidence: ev-ef70b80976 src/auth/auth.controller.ts:81
  @command:ResetPassword @confidence:strong
  Scenario: Reset a password
    # evidence: ev-c3d3fe26a6 src/auth/dto/auth-reset-password.dto.ts:4, ev-ef70b80976 src/auth/auth.controller.ts:81
    When the user resets a password with
      | field    | rules    |
      | password | required |
      | hash     | required |
    # evidence: ev-78cb65ed5f src/auth/auth.controller.ts:81
    Then the password is reseted

  # evidence: ev-ef70b80976 src/auth/auth.controller.ts:81
  @command:ResetPassword @confidence:strong
  Scenario Outline: Reseting a password is rejected when a field is invalid
    # evidence: ev-ef70b80976 src/auth/auth.controller.ts:81
    When the user resets a password
    # evidence: ev-06cac55692 src/auth/dto/auth-reset-password.dto.ts:10, ev-cfadb1ed9d src/auth/dto/auth-reset-password.dto.ts:6
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem |
      # evidence: ev-06cac55692 src/auth/dto/auth-reset-password.dto.ts:10
      | hash     | missing |
      # evidence: ev-cfadb1ed9d src/auth/dto/auth-reset-password.dto.ts:6
      | password | missing |

  # evidence: ev-ef70b80976 src/auth/auth.controller.ts:81
  @command:ResetPassword @confidence:strong
  Scenario: Reseting a password is rejected when the input is invalid
    # evidence: ev-ef70b80976 src/auth/auth.controller.ts:81
    When the user resets a password
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-3f5297cf3b src/auth/auth.service.ts:390, ev-89f0408d77 src/users/users.service.ts:217, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid
