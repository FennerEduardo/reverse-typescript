# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:AuthGoogle
Feature: AuthGoogle
  Operations found in the code: POST /auth/google/login.

  # evidence: ev-868c64c32f src/auth-google/auth-google.controller.ts:26
  @command:LoginAuthGoogle @confidence:strong
  Scenario: Log in an auth google
    # evidence: ev-3f63ef819d src/auth-google/dto/auth-google-login.dto.ts:4, ev-868c64c32f src/auth-google/auth-google.controller.ts:26
    When the user logs in an auth google with
      | field   | rules    |
      | idToken | required |
    # evidence: ev-beabd4d3c1 src/auth-google/auth-google.controller.ts:26
    Then the auth google is logged in

  # evidence: ev-868c64c32f src/auth-google/auth-google.controller.ts:26
  @command:LoginAuthGoogle @confidence:strong
  Scenario: Logging in an auth google is rejected when id token is missing
    # evidence: ev-868c64c32f src/auth-google/auth-google.controller.ts:26
    When the user logs in an auth google
    # evidence: ev-c7b6b00906 src/auth-google/dto/auth-google-login.dto.ts:6
    Then the request is rejected because the id token is missing

  # evidence: ev-868c64c32f src/auth-google/auth-google.controller.ts:26
  @command:LoginAuthGoogle @confidence:strong
  Scenario: Logging in an auth google is rejected when the input is invalid
    # evidence: ev-868c64c32f src/auth-google/auth-google.controller.ts:26
    When the user logs in an auth google
    # evidence: ev-01f98b6082 src/users/users.service.ts:192, ev-04209ffc5e src/users/users.service.ts:236, ev-0c274b5670 src/users/users.service.ts:232, ev-1520c98ded src/users/users.service.ts:102, ev-1ef68d7b91 src/users/users.service.ts:78, ev-2bd2e2b976 src/users/users.service.ts:46, ev-4a1e032209 src/auth-google/auth-google.service.ts:46, ev-534f170d2a src/auth-google/auth-google.service.ts:35, ev-5b52ccf09d src/auth/auth.service.ts:162, ev-66047b586e src/users/users.service.ts:63, ev-6bbe347b77 src/users/users.service.ts:82, ev-89f0408d77 src/users/users.service.ts:217, ev-92b71c4425 src/users/users.service.ts:42, ev-a7344c8dd8 src/users/users.service.ts:197, ev-d1236a117e src/users/users.service.ts:252, ev-d50ef323c6 src/users/users.service.ts:256, ev-e1c195963d src/users/users.service.ts:98, ev-f36454f84d src/users/users.service.ts:59, ev-fbc909710c src/auth/auth.service.ts:107, ev-fd1c28231f src/users/users.service.ts:213
    Then the request is rejected as invalid
