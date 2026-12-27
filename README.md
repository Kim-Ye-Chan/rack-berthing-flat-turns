# Rack berthing with flat turns

Paper, code, data and test plans for *Rack berthing with flat turns: complexity and heuristics for pipe rack layout* (Yechan Kim, 2026, manuscript).

| File | Contents |
|---|---|
| `rack_berthing_paper.pdf` | The paper |
| `rack_berthing_latex.zip` | LaTeX sources (`pdflatex main.tex` three times) |
| `rack_berthing_code.zip` | Generator, checker, solvers, 3D router and its checker, raw results, Lean 4 development, test plans (`PLAN_E2E.md`), checks on the benchmark of the companion study |
| `commit_log.txt` | Commits of the working repository, referred to in Appendix G |

Companion study and its public benchmark: https://github.com/Kim-Ye-Chan/pipe-rack-routing

All instances are synthetic; no plant or company data was used. Most of the code was written with an AI assistant (Claude, Anthropic) under the author's direction.

Licence: code MIT (`LICENSE`); instances, solutions and results CC BY 4.0 (`LICENSE-DATA.md`); the paper is not covered by these licences.
