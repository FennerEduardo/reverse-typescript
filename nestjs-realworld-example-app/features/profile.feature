# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Profile
Feature: Profile
  Operations found in the code: GET /profiles/{username}, DELETE /profiles/{username}/follow, POST /profiles/{username}/follow.

  # evidence: ev-ed2ca13700 src/profile/profile.controller.ts:18
  @query:GetProfile @confidence:inferred
  Scenario: Retrieve the profile
    # evidence: ev-ed2ca13700 src/profile/profile.controller.ts:18
    Given an existing profile
    # evidence: ev-ed2ca13700 src/profile/profile.controller.ts:18
    When the user retrieves the profile
    # evidence: ev-f32cac5d14 src/profile/profile.controller.ts:18
    Then the profile is returned

  # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
  @command:DeleteProfile @confidence:inferred
  Scenario: Delete the profile
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    Given an existing profile
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    When the user deletes the profile
    # evidence: ev-3fa955e169 src/profile/profile.controller.ts:28
    Then the profile is deleted

  # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
  @command:DeleteProfile @confidence:inferred
  Scenario: Deleting the profile fails when followerid and username not provided.
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    Given an existing profile
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    When the user deletes the profile
    # evidence: ev-fec1ea4980 src/profile/profile.service.ts:82
    Then the request fails because "FollowerId and username not provided."

  # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
  @command:DeleteProfile @confidence:inferred
  Scenario: Deleting the profile fails when followerid and followingid cannot be equal.
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    Given an existing profile
    # evidence: ev-4bb8ee9290 src/profile/profile.controller.ts:28
    When the user deletes the profile
    # evidence: ev-4f3707827e src/profile/profile.service.ts:88
    Then the request fails because "FollowerId and FollowingId cannot be equal."

  # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
  @command:FollowProfile @confidence:inferred
  Scenario: Follow the profile
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    Given an existing profile
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    When the user follows the profile
    # evidence: ev-7d1478b64c src/profile/profile.controller.ts:23
    Then the profile is followed

  # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
  @command:FollowProfile @confidence:inferred
  Scenario: Following the profile fails when follower email and username not provided.
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    Given an existing profile
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    When the user follows the profile
    # evidence: ev-6dc8de9580 src/profile/profile.service.ts:51
    Then the request fails because "Follower email and username not provided."

  # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
  @command:FollowProfile @confidence:inferred
  Scenario: Following the profile fails when followeremail and followingid cannot be equal.
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    Given an existing profile
    # evidence: ev-cc93c0fe81 src/profile/profile.controller.ts:23
    When the user follows the profile
    # evidence: ev-7adaf27c4d src/profile/profile.service.ts:58
    Then the request fails because "FollowerEmail and FollowingId cannot be equal."
