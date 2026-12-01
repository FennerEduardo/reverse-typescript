# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Auth
Feature: Auth
  Operations found in the code: POST /v1/auth/forgot-password, POST /v1/auth/login, POST /v1/auth/logout, POST /v1/auth/register, POST /v1/auth/reset-password, POST /v1/auth/send-verification-email, POST /v1/auth/verify-email.

  # evidence: ev-c7d8030e74 src/routes/v1/auth.route.js:13
  @command:CreateAuth @confidence:strong
  Scenario: An unauthenticated user cannot create an auth
    # evidence: ev-1dc2afc424 src/routes/v1/auth.route.js:13
    Given a user who is not signed in
    # evidence: ev-c7d8030e74 src/routes/v1/auth.route.js:13
    When the user creates an auth
    # evidence: ev-1dc2afc424 src/routes/v1/auth.route.js:13
    Then the request is denied as unauthorized

  # evidence: ev-6b62a68d24 src/routes/v1/auth.route.js:10
  @command:LoginAuth @confidence:strong
  Scenario: An unauthenticated user cannot login an auth
    # evidence: ev-13446bf204 src/routes/v1/auth.route.js:10
    Given a user who is not signed in
    # evidence: ev-6b62a68d24 src/routes/v1/auth.route.js:10
    When the user logins an auth
    # evidence: ev-13446bf204 src/routes/v1/auth.route.js:10
    Then the request is denied as unauthorized

  # evidence: ev-5226a16c0a src/routes/v1/auth.route.js:11
  @command:LogoutAuth @confidence:strong
  Scenario: An unauthenticated user cannot logout an auth
    # evidence: ev-9647e532c7 src/routes/v1/auth.route.js:11
    Given a user who is not signed in
    # evidence: ev-5226a16c0a src/routes/v1/auth.route.js:11
    When the user logouts an auth
    # evidence: ev-9647e532c7 src/routes/v1/auth.route.js:11
    Then the request is denied as unauthorized

  # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9
  @command:RegisterAuth @confidence:strong
  Scenario: An unauthenticated user cannot register an auth
    # evidence: ev-d6fc4bc949 src/routes/v1/auth.route.js:9
    Given a user who is not signed in
    # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9
    When the user registers an auth
    # evidence: ev-d6fc4bc949 src/routes/v1/auth.route.js:9
    Then the request is denied as unauthorized

  # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14
  @command:ResetPassword @confidence:strong
  Scenario: An unauthenticated user cannot reset a password
    # evidence: ev-211e1d0828 src/routes/v1/auth.route.js:14
    Given a user who is not signed in
    # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14
    When the user resets a password
    # evidence: ev-211e1d0828 src/routes/v1/auth.route.js:14
    Then the request is denied as unauthorized

  # evidence: ev-9cb1063527 src/routes/v1/auth.route.js:15
  @command:SendVerificationEmail @confidence:strong
  Scenario: An unauthenticated user cannot send a verification email
    # evidence: ev-5fd9b72d9d src/routes/v1/auth.route.js:15
    Given a user who is not signed in
    # evidence: ev-9cb1063527 src/routes/v1/auth.route.js:15
    When the user sends a verification email
    # evidence: ev-5fd9b72d9d src/routes/v1/auth.route.js:15
    Then the request is denied as unauthorized

  # evidence: ev-1630f31b39 src/routes/v1/auth.route.js:16
  @command:VerifyEmail @confidence:strong
  Scenario: An unauthenticated user cannot verify an email
    # evidence: ev-6145131e84 src/routes/v1/auth.route.js:16
    Given a user who is not signed in
    # evidence: ev-1630f31b39 src/routes/v1/auth.route.js:16
    When the user verifies an email
    # evidence: ev-6145131e84 src/routes/v1/auth.route.js:16
    Then the request is denied as unauthorized
