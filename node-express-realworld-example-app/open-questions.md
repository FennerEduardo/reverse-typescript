# Open questions: node-express-realworld-example-app

What `ghk reverse propose` could not answer from the code. Each one names the evidence it comes from (ids in `ghk reverse explain`).

- **DELETE /api/articles/{slug}/favorite**: What does DELETE /api/articles/{slug}/favorite return or change? No response, state or event was found in the code.
- **DELETE /api/profiles/{username}/follow**: What does DELETE /api/profiles/{username}/follow return or change? No response, state or event was found in the code.
- **POST /api/articles/{slug}/comments**: What does POST /api/articles/{slug}/comments return or change? No response, state or event was found in the code.
- **POST /api/articles/{slug}/favorite**: What does POST /api/articles/{slug}/favorite return or change? No response, state or event was found in the code.
- **POST /api/profiles/{username}/follow**: What does POST /api/profiles/{username}/follow return or change? No response, state or event was found in the code.
- **POST /api/users/login**: What does POST /api/users/login return or change? No response, state or event was found in the code.
- **PUT /api/articles/{slug}**: What does PUT /api/articles/{slug} return or change? No response, state or event was found in the code.
- **PUT /api/user**: What does PUT /api/user return or change? No response, state or event was found in the code.
- **POST /api/articles**: Article has a unique constraint on slug (src/prisma/schema.prisma:13). What does the user see when a duplicate is sent?
- **POST /api/users**: User has a unique constraint on email (src/prisma/schema.prisma:45). What does the user see when a duplicate is sent?
