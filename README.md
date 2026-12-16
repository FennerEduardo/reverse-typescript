# reverse-typescript

Reverse-engineering evidence for [gherkin-ai](https://github.com/FennerEduardo/gherkin-ai) (`3.8.0`) on **TypeScript (Express & NestJS)**.

- **Analyzers:** `typescript/express` (stable), `typescript/nestjs` (stable)
- **Availability:** Core analyzers included in `gherkin-ai` (Apache-2.0).
- **Intellectual property notice:** Only generated Gherkin proposals (`features/*.feature`), open questions (`open-questions.md`) and scan metadata (`scan-summary.json`) are stored here. **No source code of the analyzed open-source applications is included.** Each application is pinned by commit and linked to its upstream public repository.

## Applications

| Application | Upstream repository | Pinned commit | Operations |
|---|---|---|---|
| [nestjs-realworld-example-app](nestjs-realworld-example-app/) | https://github.com/lujakob/nestjs-realworld-example-app | `c1c2cc4e44` | 21 |
| [node-express-realworld-example-app](node-express-realworld-example-app/) | https://github.com/gothinkster/node-express-realworld-example-app | `30b68e1e88` | 20 |
| [nestjs-boilerplate](nestjs-boilerplate/) | https://github.com/brocoders/nestjs-boilerplate | `9620f159ee` | 24 |
| [node-express-boilerplate](node-express-boilerplate/) | https://github.com/hagopj13/node-express-boilerplate | `179ae84efe` | 14 |

## Reproduce

```bash
npm install -g gherkin-ai@3.8.0
git clone <upstream-repository> && cd <repo> && git checkout <pinned-commit>
ghk reverse scan && ghk reverse propose
```
