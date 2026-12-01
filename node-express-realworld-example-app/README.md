# node-express-realworld-example-app

What `ghk reverse` 3.3.1+d1d2196 proposes for [gothinkster/node-express-realworld-example-app](https://github.com/gothinkster/node-express-realworld-example-app/tree/30b68e1e881462b2f4164ea09ab4c4f5699c7b0b), an application gherkin-ai did not write. The code is not copied here (license: MIT (package.json)); everything below is the output of `reverse scan` and `reverse propose` at commit `30b68e1e8814`.

| | |
|---|---|
| Analyzer | `typescript/express` |
| Corpus | RealWorld (Conduit) implementations |
| What it exercises | The RealWorld API specification |
| Expected endpoints | The 19 endpoints of the RealWorld specification, less the ones this app does not implement, with the real ones it adds as optional (both verified in its code) |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 19 |
| Found by `typescript/express` | 19 |
| Matched | 19 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

6 proposed feature(s) in [`features/`](features/), 29 scenarios, from 56 files. Lint score: lowest 94, median 99. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [api.feature](features/api.feature) | 0 | 1 | 1 | 94 |
| [article.feature](features/article.feature) | 5 | 3 | 13 | 99 |
| [comment.feature](features/comment.feature) | 2 | 1 | 5 | 99 |
| [profile.feature](features/profile.feature) | 2 | 1 | 4 | 99 |
| [tag.feature](features/tag.feature) | 0 | 1 | 2 | 99 |
| [user.feature](features/user.feature) | 3 | 1 | 4 | 99 |

[open-questions.md](open-questions.md) lists 10 question(s) the code could not answer.

## Reproduce

```bash
git clone https://github.com/gothinkster/node-express-realworld-example-app
git -C node-express-realworld-example-app checkout 30b68e1e881462b2f4164ea09ab4c4f5699c7b0b
cd node-express-realworld-example-app
ghk reverse scan
ghk reverse propose        # writes .ghe/reverse/proposals/
```
