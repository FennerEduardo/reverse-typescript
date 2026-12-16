# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:AuthFacebook
Feature: AuthFacebook
  Operations found in the code: POST /auth/facebook/login.

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:strong
  Scenario: Log in an auth facebook
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26, ev-e810818329 src/auth-facebook/dto/auth-facebook-login.dto.ts:4
    When the user logs in an auth facebook with
      | field       | rules    |
      | accessToken | required |
    # evidence: ev-3da06eca98 src/auth-facebook/auth-facebook.controller.ts:26
    Then the auth facebook is logged in

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:inferred
  Scenario: Logging in an auth facebook fails when the result is an error
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
    When the user logs in an auth facebook
    # evidence: ev-9e7a4d5655 src/auth-facebook/auth-facebook.service.ts:43
    Then the request fails as an error

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:inferred
  Scenario: Logging in an auth facebook fails when invalid facebook profile data
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
    When the user logs in an auth facebook
    # evidence: ev-ed42eafde8 src/auth-facebook/auth-facebook.service.ts:54
    Then the request fails because "Invalid Facebook profile data"

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:inferred
  Scenario: Logging in an auth facebook fails when facebook api request timeout
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
    When the user logs in an auth facebook
    # evidence: ev-f52e5bf04c src/auth-facebook/auth-facebook.service.ts:74
    Then the request fails because "Facebook API request timeout"

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:strong
  Scenario: Logging in an auth facebook is rejected when access token is missing
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
    When the user logs in an auth facebook
    # evidence: ev-06703a7914 src/auth-facebook/dto/auth-facebook-login.dto.ts:6
    Then the request is rejected because the access token is missing

  # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
  @command:LoginAuthFacebook @confidence:strong
  Scenario: Logging in an auth facebook is rejected when the input is invalid
    # evidence: ev-838ff8463f src/auth-facebook/auth-facebook.controller.ts:26
    When the user logs in an auth facebook
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-1520c98ded src/users/users.service.ts:102, ev-1ef68d7b91 src/users/users.service.ts:78, ev-2bd2e2b976 src/users/users.service.ts:46, ev-5b52ccf09d src/auth/auth.service.ts:162, ev-66047b586e src/users/users.service.ts:63, ev-6bbe347b77 src/users/users.service.ts:82, ev-89f0408d77 src/users/users.service.ts:217, ev-92b71c4425 src/users/users.service.ts:42, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-e1c195963d src/users/users.service.ts:98, ev-f36454f84d src/users/users.service.ts:59, ev-fbc909710c src/auth/auth.service.ts:107, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid
