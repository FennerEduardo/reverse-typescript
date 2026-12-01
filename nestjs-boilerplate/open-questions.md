# Open questions: nestjs-boilerplate

What `ghk reverse propose` could not answer from the code. Each one names the evidence it comes from (ids in `ghk reverse explain`).

- **POST /auth/facebook/login**: LoginAuthFacebook calls another system: HTTP call (fetch) (src/auth-facebook/auth-facebook.service.ts:34). What does the user observe when that call fails or is slow?
