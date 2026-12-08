# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Auth
Feature: Auth
  Operations found in the code: POST /v1/auth/forgot-password, POST /v1/auth/login, POST /v1/auth/logout, POST /v1/auth/register, POST /v1/auth/reset-password, POST /v1/auth/send-verification-email, POST /v1/auth/verify-email.

  # evidence: ev-c7d8030e74 src/routes/v1/auth.route.js:13
  @command:CreateAuth @confidence:confirmed
  Scenario: Create an auth
    # evidence: ev-95c5fc8140 src/routes/v1/auth.route.js:13, ev-c7d8030e74 src/routes/v1/auth.route.js:13
    When the user creates an auth with
      | field | rules                   |
      | email | string, email, required |
    # evidence: ev-813bef3f8b src/controllers/auth.controller.js:31
    Then the auth is created

  # evidence: ev-c7d8030e74 src/routes/v1/auth.route.js:13
  @command:CreateAuth @confidence:strong
  Scenario Outline: Creating an auth is rejected when a field is invalid
    # evidence: ev-c7d8030e74 src/routes/v1/auth.route.js:13
    When the user creates an auth
    # evidence: ev-839f654297 src/routes/v1/auth.route.js:13, ev-85cd50e933 src/routes/v1/auth.route.js:13, ev-8619fe5eb8 src/routes/v1/auth.route.js:13
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem           |
      # evidence: ev-839f654297 src/routes/v1/auth.route.js:13
      | email | missing           |
      # evidence: ev-8619fe5eb8 src/routes/v1/auth.route.js:13
      | email | not a text        |
      # evidence: ev-85cd50e933 src/routes/v1/auth.route.js:13
      | email | not a valid email |

  # evidence: ev-6b62a68d24 src/routes/v1/auth.route.js:10
  @command:Login @confidence:strong
  Scenario Outline: Logging in is rejected when a field is invalid
    # evidence: ev-6b62a68d24 src/routes/v1/auth.route.js:10
    When the user logs in
    # evidence: ev-5969ce1875 src/routes/v1/auth.route.js:10, ev-69236a9776 src/routes/v1/auth.route.js:10, ev-8bdf64f64a src/routes/v1/auth.route.js:10, ev-9eedeff192 src/routes/v1/auth.route.js:10
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem    |
      # evidence: ev-8bdf64f64a src/routes/v1/auth.route.js:10
      | email    | missing    |
      # evidence: ev-5969ce1875 src/routes/v1/auth.route.js:10
      | email    | not a text |
      # evidence: ev-9eedeff192 src/routes/v1/auth.route.js:10
      | password | missing    |
      # evidence: ev-69236a9776 src/routes/v1/auth.route.js:10
      | password | not a text |

  # evidence: ev-5226a16c0a src/routes/v1/auth.route.js:11
  @command:Logout @confidence:confirmed
  Scenario: Log out
    # evidence: ev-1603f2ef3f src/routes/v1/auth.route.js:11, ev-5226a16c0a src/routes/v1/auth.route.js:11
    When the user logs out with
      | field        | rules            |
      | refreshToken | string, required |
    # evidence: ev-069ad330d5 src/controllers/auth.controller.js:20
    Then the user is logged out

  # evidence: ev-5226a16c0a src/routes/v1/auth.route.js:11
  @command:Logout @confidence:strong
  Scenario Outline: Logging out is rejected when a field is invalid
    # evidence: ev-5226a16c0a src/routes/v1/auth.route.js:11
    When the user logs out
    # evidence: ev-47bf4d0421 src/routes/v1/auth.route.js:11, ev-8555b1d23f src/routes/v1/auth.route.js:11
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field         | problem    |
      # evidence: ev-47bf4d0421 src/routes/v1/auth.route.js:11
      | refresh token | missing    |
      # evidence: ev-8555b1d23f src/routes/v1/auth.route.js:11
      | refresh token | not a text |

  # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9
  @command:RegisterAuth @confidence:confirmed
  Scenario: Register an auth
    # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9, ev-b116d95136 src/routes/v1/auth.route.js:9
    When the user registers an auth with
      | field    | rules                   |
      | email    | string, required, email |
      | password | string, required        |
      | name     | string, required        |
    # evidence: ev-37608d2c57 src/controllers/auth.controller.js:8
    Then the auth is registered

  # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9
  @command:RegisterAuth @confidence:strong
  Scenario Outline: Registering an auth is rejected when a field is invalid
    # evidence: ev-973d9f6941 src/routes/v1/auth.route.js:9
    When the user registers an auth
    # evidence: ev-033ca006b3 src/routes/v1/auth.route.js:9, ev-1d19408b94 src/routes/v1/auth.route.js:9, ev-57c1e48fc6 src/routes/v1/auth.route.js:9, ev-6b131dcea6 src/routes/v1/auth.route.js:9, ev-9c75c90f85 src/routes/v1/auth.route.js:9, ev-a3b9231bfe src/routes/v1/auth.route.js:9, ev-d3cc6f0fe2 src/routes/v1/auth.route.js:9
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem           |
      # evidence: ev-6b131dcea6 src/routes/v1/auth.route.js:9
      | email    | missing           |
      # evidence: ev-d3cc6f0fe2 src/routes/v1/auth.route.js:9
      | email    | not a text        |
      # evidence: ev-57c1e48fc6 src/routes/v1/auth.route.js:9
      | email    | not a valid email |
      # evidence: ev-a3b9231bfe src/routes/v1/auth.route.js:9
      | name     | missing           |
      # evidence: ev-033ca006b3 src/routes/v1/auth.route.js:9
      | name     | not a text        |
      # evidence: ev-1d19408b94 src/routes/v1/auth.route.js:9
      | password | missing           |
      # evidence: ev-9c75c90f85 src/routes/v1/auth.route.js:9
      | password | not a text        |

  # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14
  @command:ResetPassword @confidence:confirmed
  Scenario: Reset a password
    # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14, ev-f226853205 src/routes/v1/auth.route.js:14
    When the user resets a password with
      | field    | rules            |
      | password | string, required |
    # evidence: ev-27d36f69b1 src/controllers/auth.controller.js:36
    Then the password is reset

  # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14
  @command:ResetPassword @confidence:strong
  Scenario Outline: Reseting a password is rejected when a field is invalid
    # evidence: ev-d2ba14806c src/routes/v1/auth.route.js:14
    When the user resets a password
    # evidence: ev-9841d55aaa src/routes/v1/auth.route.js:14, ev-c0609256ea src/routes/v1/auth.route.js:14
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem    |
      # evidence: ev-9841d55aaa src/routes/v1/auth.route.js:14
      | password | missing    |
      # evidence: ev-c0609256ea src/routes/v1/auth.route.js:14
      | password | not a text |

  # evidence: ev-9cb1063527 src/routes/v1/auth.route.js:15
  @command:SendVerificationEmail @confidence:confirmed
  Scenario: Send a verification email
    # evidence: ev-5fd9b72d9d src/routes/v1/auth.route.js:15
    Given a signed-in user
    # evidence: ev-9cb1063527 src/routes/v1/auth.route.js:15
    When the user sends a verification email
    # evidence: ev-654fc01526 src/controllers/auth.controller.js:42
    Then the verification email is sent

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
  @command:VerifyEmail @confidence:confirmed
  Scenario: Verify an email
    # evidence: ev-1630f31b39 src/routes/v1/auth.route.js:16
    When the user verifies an email
    # evidence: ev-dd15b24c9f src/controllers/auth.controller.js:47
    Then the email is verified
