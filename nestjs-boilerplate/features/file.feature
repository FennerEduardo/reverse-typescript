# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:File
Feature: File
  Operations found in the code: GET /files/{path}, POST /files/upload.

  # evidence: ev-d402f33f3f src/files/infrastructure/uploader/local/files.controller.ts:58
  @query:DownloadFile @confidence:inferred
  Scenario: Download the file
    # evidence: ev-d402f33f3f src/files/infrastructure/uploader/local/files.controller.ts:58
    Given an existing file
    # evidence: ev-d402f33f3f src/files/infrastructure/uploader/local/files.controller.ts:58
    When the user downloads the file
    # evidence: ev-7768478e0a src/files/infrastructure/uploader/local/files.controller.ts:58
    Then the file is returned

  # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
  @command:UploadFile @confidence:strong
  Scenario: Upload a file
    # evidence: ev-381a065b38 src/files/infrastructure/uploader/local/files.controller.ts:37, ev-d031ff8edf src/files/infrastructure/uploader/s3-presigned/files.controller.ts:20, ev-eabed45b36 src/files/infrastructure/uploader/s3/files.controller.ts:32
    Given a signed-in user
    # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-8d3f6d36cd src/files/infrastructure/uploader/s3-presigned/dto/file.dto.ts:4, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
    When the user uploads a file with
      | field    | rules |
      | fileName | -     |
      | fileSize | -     |
    # evidence: ev-4534738f85 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16, ev-a727c94512 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-aeeb7d2881 src/files/infrastructure/uploader/local/files.controller.ts:33
    Then the file is uploaded

  # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
  @command:UploadFile @confidence:strong
  Scenario: An unauthenticated user cannot upload a file
    # evidence: ev-381a065b38 src/files/infrastructure/uploader/local/files.controller.ts:37, ev-d031ff8edf src/files/infrastructure/uploader/s3-presigned/files.controller.ts:20, ev-eabed45b36 src/files/infrastructure/uploader/s3/files.controller.ts:32
    Given a user who is not signed in
    # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
    When the user uploads a file
    # evidence: ev-381a065b38 src/files/infrastructure/uploader/local/files.controller.ts:37, ev-d031ff8edf src/files/infrastructure/uploader/s3-presigned/files.controller.ts:20, ev-eabed45b36 src/files/infrastructure/uploader/s3/files.controller.ts:32
    Then the request is denied as unauthorized

  # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
  @command:UploadFile @confidence:strong
  Scenario: Uploading a file fails when the result is an error
    # evidence: ev-381a065b38 src/files/infrastructure/uploader/local/files.controller.ts:37, ev-d031ff8edf src/files/infrastructure/uploader/s3-presigned/files.controller.ts:20, ev-eabed45b36 src/files/infrastructure/uploader/s3/files.controller.ts:32
    Given a signed-in user
    # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
    When the user uploads a file
    # evidence: ev-411854f61e src/files/infrastructure/uploader/s3-presigned/files.service.ts:59
    Then the request fails as an error

  # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
  @command:UploadFile @confidence:strong
  Scenario: Uploading a file is rejected when the input is invalid
    # evidence: ev-381a065b38 src/files/infrastructure/uploader/local/files.controller.ts:37, ev-d031ff8edf src/files/infrastructure/uploader/s3-presigned/files.controller.ts:20, ev-eabed45b36 src/files/infrastructure/uploader/s3/files.controller.ts:32
    Given a signed-in user
    # evidence: ev-5eab4c12a6 src/files/infrastructure/uploader/s3/files.controller.ts:28, ev-a78745e357 src/files/infrastructure/uploader/local/files.controller.ts:33, ev-d8a5da7734 src/files/infrastructure/uploader/s3-presigned/files.controller.ts:16
    When the user uploads a file
    # evidence: ev-6c51356a5a src/files/infrastructure/uploader/s3-presigned/files.service.ts:41, ev-72262f27f0 src/files/infrastructure/uploader/s3-presigned/files.service.ts:50, ev-8178f58ed3 src/files/infrastructure/uploader/local/files.service.ts:20, ev-a84d32871c src/files/infrastructure/uploader/s3/files.service.ts:14
    Then the request is rejected as invalid
