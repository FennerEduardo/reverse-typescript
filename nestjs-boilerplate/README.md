# nestjs-boilerplate

What `ghk reverse` 3.8.0+c25e3d8 proposes for [brocoders/nestjs-boilerplate](https://github.com/brocoders/nestjs-boilerplate/tree/9620f159eefe38f47747d02ab162852367c5472c), an application gherkin-ai did not write. The code is not copied here (license: MIT); everything below is the output of `reverse scan` and `reverse propose` at commit `9620f159eefe`.

| | |
|---|---|
| Analyzer | `typescript/nestjs` |
| Corpus | Applications that are not RealWorld |
| What it exercises | @Controller({ path, version }) with URI versioning, a global prefix from configuration, three alternative upload controllers chosen by configuration |
| Expected endpoints |  |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 21 |
| Found by `typescript/nestjs` | 21 |
| Matched | 21 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

7 proposed feature(s) in [`features/`](features/), 68 scenarios, from 215 files. Lint score: lowest 94, median 99. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [auth.feature](features/auth.feature) | 10 | 1 | 31 | 99 |
| [auth-apple.feature](features/auth-apple.feature) | 1 | 0 | 3 | 99 |
| [auth-facebook.feature](features/auth-facebook.feature) | 1 | 0 | 6 | 99 |
| [auth-google.feature](features/auth-google.feature) | 1 | 0 | 3 | 99 |
| [file.feature](features/file.feature) | 1 | 1 | 5 | 99 |
| [home.feature](features/home.feature) | 0 | 1 | 1 | 94 |
| [user.feature](features/user.feature) | 3 | 2 | 19 | 99 |

[open-questions.md](open-questions.md) lists 1 question(s) the code could not answer.

## Reproduce

```bash
git clone https://github.com/brocoders/nestjs-boilerplate
git -C nestjs-boilerplate checkout 9620f159eefe38f47747d02ab162852367c5472c
cd nestjs-boilerplate
ghk reverse scan
ghk reverse propose        # writes .ghk/reverse/proposals/
```
