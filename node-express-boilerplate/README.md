# node-express-boilerplate

What `ghk reverse` 3.7.0+bf7e654 proposes for [hagopj13/node-express-boilerplate](https://github.com/hagopj13/node-express-boilerplate/tree/179ae84efec61b14206d0305d941daed6c6d07f9), an application gherkin-ai did not write. The code is not copied here (license: MIT); everything below is the output of `reverse scan` and `reverse propose` at commit `179ae84efec6`.

| | |
|---|---|
| Analyzer | `typescript/express` |
| Corpus | Applications that are not RealWorld |
| What it exercises | routers mounted from an array with forEach, router.route() chains, a versioned prefix (/v1) |
| Expected endpoints |  |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 13 |
| Found by `typescript/express` | 13 |
| Matched | 13 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

3 proposed feature(s) in [`features/`](features/), 30 scenarios, from 60 files. Lint score: lowest 99, median 99. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [auth.feature](features/auth.feature) | 7 | 0 | 12 | 99 |
| [refresh-token.feature](features/refresh-token.feature) | 1 | 0 | 1 | 100 |
| [user.feature](features/user.feature) | 3 | 2 | 17 | 99 |

[open-questions.md](open-questions.md) lists 3 question(s) the code could not answer.

## Reproduce

```bash
git clone https://github.com/hagopj13/node-express-boilerplate
git -C node-express-boilerplate checkout 179ae84efec61b14206d0305d941daed6c6d07f9
cd node-express-boilerplate
ghk reverse scan
ghk reverse propose        # writes .ghe/reverse/proposals/
```
