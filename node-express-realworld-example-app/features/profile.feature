# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Profile
Feature: Profile
  Operations found in the code: GET /api/profiles/{username}, DELETE /api/profiles/{username}/follow, POST /api/profiles/{username}/follow.

  # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
  @query:GetProfile @confidence:strong
  Scenario: Retrieve the profile
    # evidence: ev-d94a2c5187 src/app/routes/profile/profile.controller.ts:16
    Given a signed-in user
    # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
    And an existing profile
    # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
    When the user retrieves the profile
    # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
    Then the profile is returned

  # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
  @query:GetProfile @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the profile
    # evidence: ev-d94a2c5187 src/app/routes/profile/profile.controller.ts:16
    Given a user who is not signed in
    # evidence: ev-0e79e2eb1b src/app/routes/profile/profile.controller.ts:14
    When the user retrieves the profile
    # evidence: ev-d94a2c5187 src/app/routes/profile/profile.controller.ts:16
    Then the request is denied as unauthorized

  # evidence: ev-8d748349fb src/app/routes/profile/profile.controller.ts:54
  @command:DeleteProfile @confidence:strong
  Scenario: An unauthenticated user cannot delete the profile
    # evidence: ev-bfa22ed414 src/app/routes/profile/profile.controller.ts:56
    Given a user who is not signed in
    # evidence: ev-8d748349fb src/app/routes/profile/profile.controller.ts:54
    When the user deletes the profile
    # evidence: ev-bfa22ed414 src/app/routes/profile/profile.controller.ts:56
    Then the request is denied as unauthorized

  # evidence: ev-ef3a81b7c2 src/app/routes/profile/profile.controller.ts:34
  @command:FollowProfile @confidence:strong
  Scenario: An unauthenticated user cannot follow the profile
    # evidence: ev-2d0319adbf src/app/routes/profile/profile.controller.ts:36
    Given a user who is not signed in
    # evidence: ev-ef3a81b7c2 src/app/routes/profile/profile.controller.ts:34
    When the user follows the profile
    # evidence: ev-2d0319adbf src/app/routes/profile/profile.controller.ts:36
    Then the request is denied as unauthorized
