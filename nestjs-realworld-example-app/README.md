# nestjs-realworld-example-app

What `ghk reverse` 3.8.0+34e54b6 proposes for [lujakob/nestjs-realworld-example-app](https://github.com/lujakob/nestjs-realworld-example-app/tree/c1c2cc4e448b279ff083272df1ac50d20c3304fa), an application gherkin-ai did not write. The code is not copied here (license: ISC (package.json)); everything below is the output of `reverse scan` and `reverse propose` at commit `c1c2cc4e448b`.

| | |
|---|---|
| Analyzer | `typescript/nestjs` |
| Corpus | RealWorld (Conduit) implementations |
| What it exercises | The RealWorld API specification |
| Expected endpoints | The 19 endpoints of the RealWorld specification, less the ones this app does not implement, with the real ones it adds as optional (both verified in its code) |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 19 |
| Found by `typescript/nestjs` | 19 |
| Matched | 19 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

6 proposed feature(s) in [`features/`](features/), 29 scenarios, from 42 files. Lint score: lowest 94, median 94. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [app.feature](features/app.feature) | 0 | 1 | 1 | 94 |
| [article.feature](features/article.feature) | 5 | 3 | 8 | 94 |
| [comment.feature](features/comment.feature) | 2 | 1 | 3 | 94 |
| [profile.feature](features/profile.feature) | 2 | 1 | 7 | 94 |
| [tag.feature](features/tag.feature) | 0 | 1 | 1 | 94 |
| [user.feature](features/user.feature) | 4 | 1 | 9 | 99 |

The code answered every question reverse asks.

## Reproduce

```bash
git clone https://github.com/lujakob/nestjs-realworld-example-app
git -C nestjs-realworld-example-app checkout c1c2cc4e448b279ff083272df1ac50d20c3304fa
cd nestjs-realworld-example-app
ghk reverse scan
ghk reverse propose        # writes .ghk/reverse/proposals/
```
