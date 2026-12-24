# Problem Tracker and Selection Record

This file records the selected set, a provisional tier assessment, and a retrospective candidate pool. The tier labels are a reasoned classification for this repository, not an externally validated ranking.

## Tier definitions used here

- **Tier 1:** short, direct arguments using elementary algebra, identities, or standard inequalities.
- **Tier 2:** arguments with multiple steps, divisibility, modular arithmetic, induction, or nontrivial constructions.
- **Tier 3:** a substantial analysis or harder combinatorial argument with several connected lemmas.

These descriptions follow the project plan's qualitative distinction. The plan does not prescribe a numerical scoring rubric.

## Selected problems

| ID | Problem | Area | Tier (proposed) | Paper proof | Lean theorem | Compilation / axioms | Short proof sketch |
|---:|---|---|---:|---|---|---|---|---|
| 1 | Putnam 1988 B1 | Algebra / number theory | 1 | Markdown present; ownership and understanding confirmed | `putnam_1988_b1` | Compilation verified; standard axioms inspected| Factor `ab` after writing each factor as one less than a positive integer plus one. |
| 2 | Putnam 2001 A1 | Abstract algebra | 1 | Markdown present; ownership and understanding confirmed | `putnam_2001_a1` | Compilation verified; no axiom dependencies | Apply the universal identity with two carefully chosen substitutions. |
| 3 | Hermite's Identity | Real analysis / number theory | 1 | Markdown present; ownership and understanding confirmed | `hermite_identity` | Compilation verified; standard axioms inspected | Write x as its floor plus a fractional part and split at one-half. |
| 4 | Putnam 2018 A1 | Number theory | 2 | Markdown present; ownership and understanding confirmed | `putnam_2018_a1` | Compilation verified; standard axioms inspected | Clear denominators, factor, classify divisors using a congruence, and reconstruct the pairs. |
| 5 | Nesbitt's Inequality | Inequalities | 1 | Markdown present; ownership and understanding confirmed | `nesbitt_inequality`, `nesbitt_equality_iff` | Compilation verified; standard axioms inspected | Combine Cauchy-Schwarz in Engel form with the three-variable square inequality. |
| 6 | Putnam 2019 A1 | Number theory / algebra | 2 | Markdown present; ownership and understanding confirmed | `putnam_2019_a1_final` | Compilation verified; standard axioms inspected | Factor the cubic expression, prove the divisibility restriction, and construct every permitted value. |
| 7 | Putnam 2005 A1 | Number theory / combinatorics | 2 | Markdown present; ownership and understanding confirmed | `putnam_2005_a1_exists_representation` | Compilation verified; standard axioms inspected | Use strong induction, doubling in the even case and adjoining a power of three in the odd case. |
| 8 | Putnam 2016 B1 | Real analysis / series | 3 | Markdown present; ownership and understanding confirmed | `putnam_2016_b1_final` | Compilation verified; standard axioms inspected | Prove the recurrence sequence tends to zero, then telescope its partial sums. |

**Proposed final-set mix:** four Tier 1, three Tier 2, and one Tier 3. Problem 8 is placed provisionally in Tier 3 because the formalization develops convergence, a sequence limit and a series sum through several connected analysis lemmas; this is a project-scope classification, not a claim that the competition problem is officially difficult. The classification should be confirmed by the project author after comparing the arguments with the original tier definitions used during planning.

## Why these eight problems were selected

This section records a **retrospective rationale** for the final set, based on the mathematical content and formalization scope visible in the completed problem files. It explains why the set is coherent; it does not claim that these exact written reasons were recorded before the work began.

| Problem | Reason for inclusion | What it contributes to the set | Formalization value |
|---|---|---|---|
| Putnam 1988 B1 | A compact construction problem with a direct algebraic witness. | Introduces elementary factor manipulation and existential witnesses. | A clean first example of translating a constructive paper proof into an existential Lean theorem with positivity constraints. |
| Putnam 2001 A1 | A short abstract-algebra problem whose core is a carefully chosen substitution. | Adds an abstract setting rather than relying only on integers or real numbers. | Demonstrates how a universally quantified identity over an arbitrary type and binary operation can be formalized. |
| Hermite's Identity | A classical identity that connects integer floors with fractional parts. | Adds a bridge between elementary number theory and real analysis. | Exercises floor functions, integer casts and a case split on a real fractional part. |
| Putnam 2018 A1 | A finite classification problem with a transparent factorization route. | Adds divisibility, prime-power structure and exhaustive solution classification. | Requires proving both directions of an iff statement and handling natural, integer and rational arithmetic. |
| Nesbitt's Inequality | A standard inequality with a meaningful equality characterization. | Ensures the set includes inequalities and not only equations or constructions. | Combines a general inequality lemma with a separate equality-condition theorem over positive reals. |
| Putnam 2019 A1 | A characterization problem where necessity and sufficiency use different ideas. | Adds modular/divisibility reasoning and explicit constructions for permitted cases. | Provides practice formalizing an iff theorem, integer divisibility and parameterized witnesses. |
| Putnam 2005 A1 | A representation-existence problem naturally suited to induction. | Adds combinatorial structure to the number-theory content. | Uses a recursive/list-based representation and requires maintaining pairwise divisibility constraints. |
| Putnam 2016 B1 | An infinite-series problem whose proof depends on a sequence recurrence and telescoping. | Extends the collection into real analysis and infinite sums. | Provides the most substantial analysis formalization in this set: sequence properties, convergence and `HasSum`. |

Taken together, the eight problems were retained in this retrospective assessment because they provide a range of proof patterns: direct construction, substitution, floor-function case analysis, finite classification, inequalities with equality, divisibility characterization, strong induction and convergence of a series. They also cover algebra, abstract algebra, number theory, inequalities, combinatorics and real analysis. The selection is not claimed to be an objectively optimal set; it is a defensible set for demonstrating varied formalization techniques within the project's eight-problem scope.

## Candidate pool (retrospective reconstruction)

The archive supplied for this audit did not contain the original 14–16-problem shortlist or dated selection notes. The following 16-entry pool is therefore a **new retrospective screening record**, not a claim about which problems were historically considered before the eight were selected. The eight selected projects are marked Selected; the other eight are alternative candidates that were screened at repository-audit time.

| # | Candidate | Area | Indicative tier | Decision | One-line investigation sketch / selection reason | Source |
|---:|---|---|---:|---|---|---|
| 1 | Putnam 1988 B1 | Algebra / number theory | 1 | Selected | A short factorization gives explicit positive witnesses. | [1988 problem archive](https://www.math.toronto.edu/ilia/Putnam/NumberTheory2012.pdf) |
| 2 | Putnam 2001 A1 | Abstract algebra | 1 | Selected | The universal binary-operation law reduces the target to substitution. | [Putnam archive](https://mathweb.ucsd.edu/~pfitz/downloads/putnam/putnam2001.pdf) |
| 3 | Hermite's Identity | Real analysis / number theory | 1 | Selected | A fractional-part split at one-half proves the floor identity. | Classical identity; cite a textbook or reference used by the author before publication. |
| 4 | Putnam 2018 A1 | Number theory | 2 | Selected | A factorization and modular divisor filter reduce the solutions to six pairs. | [A1 problem archive](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 5 | Nesbitt's Inequality | Inequalities | 1 | Selected | Engel-form Cauchy-Schwarz and a square identity give the bound and equality case. | Classical inequality; cite a textbook or reference used by the author before publication. |
| 6 | Putnam 2019 A1 | Number theory / algebra | 2 | Selected | A cubic factorization gives the obstruction; residue-class constructions give sufficiency. | [A1 problem archive](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 7 | Putnam 2005 A1 | Number theory / combinatorics | 2 | Selected | Strong induction preserves the antichain condition under doubling and adjoining a power of three. | [2005 problem statement](https://www.math.toronto.edu/ilia/Putnam/NumberTheory2012.pdf) |
| 8 | Putnam 2016 B1 | Analysis / infinite series | 3 | Selected | Monotone convergence and a telescoping recurrence evaluate the infinite sum. | [2016 B1 problem collection](https://www.math.northwestern.edu/documents/undergraduate/math-clubs-competitions-prizes/putnam/easy_putnam_problems.pdf) |
| 9 | Putnam 1989 A1 | Number theory | 1 | Alternative | Express the decimal pattern as a geometric sum and factor it to isolate the only prime case. | [1989 problem statement](https://mathweb.ucsd.edu/~pfitz/downloads/putnam/putnam1989.pdf) |
| 10 | Putnam 1995 A1 | Abstract algebra | 2 | Alternative | Model the partition as a two-colouring of a multiplicatively closed set and test closure under products. | [1995 problem statement](https://www2.math.upenn.edu/~donagi/putnam/1995A.pdf) |
| 11 | Putnam 2000 A2 | Number theory | 2 | Alternative | Seek a parametric construction of three consecutive integers, each representable as a sum of two squares. | [2000 problem statement](https://math.stanford.edu/~vakil/putnam03/03putnam7.pdf) |
| 12 | Putnam 2013 A1 | Combinatorics / geometry | 3 | Alternative | Use the icosahedron's face-adjacency structure and the fixed total label sum. | [1985–2024 A1 collection](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 13 | Putnam 2017 A1 | Number theory / set construction | 2 | Alternative | Characterize the recursively generated set by tracking the closure operations and their inverses. | [1985–2024 A1 collection](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 14 | Putnam 2020 A1 | Number theory / counting | 1 | Alternative | Parameterize the decimal pattern and impose divisibility by 2020 before counting. | [1985–2024 A1 collection](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 15 | Putnam 2021 A1 | Discrete geometry / number theory | 2 | Alternative | Treat each allowed hop as an integer displacement vector and combine coordinate and congruence constraints. | [1985–2024 A1 collection](https://www.math.uh.edu/~torok/Putnam/problems_A1.pdf) |
| 16 | Putnam 2022 A1 | Real analysis / algebra | 2 | Alternative | Analyze intersections by studying the difference between a line and the logarithmic curve. | [1985–2024 A1 collection](https://www.math.northwestern.edu/documents/undergraduate/math-clubs-competitions-prizes/putnam/easy_putnam_problems.pdf) |

The alternative entries are screening candidates only. Their indicative tiers and investigation sketches are not completed solutions and should be revised if the author actually investigates or solves them. The retrospective pool must not be described as a contemporaneous historical shortlist.

## Completion tracker

Lean compilation and theorem-by-theorem axiom verification are complete. The complete project build succeeded with 18,501 jobs and exit code 0. All eight main theorem axiom outputs were captured and inspected. The author confirms ownership and understanding of all eight mathematical proofs and Lean formalizations.

| Requirement | Current evidence | Status |
|---|---|---|
| Eight selected problems | Eight paired Markdown and Lean files | Present |
| Informal proofs and proof understanding | Eight written proofs are present; author confirms ownership and understanding | Confirmed |
| Formal statements and compilation | Main theorem declarations present; Lean compilation verified | Completed |
| No `sorry` / `admit` placeholders | Static search found none; Lean compilation verified | Completed |
| Main theorem axiom checks | All eight main theorem outputs captured and inspected; seven use the standard axioms and Problem 2 has no axiom dependencies. | Complete |
| Pinned Lean / Mathlib | Toolchain and manifest agree on `v4.38.0-rc2` | Configuration present; compilation verified |
| CI build | Latest GitHub Actions run successfully completed the full Lean build and axiom-verification steps. | Complete |
| Fresh-clone build | GitHub Actions successfully built the repository from a clean checkout using the pinned toolchain. | Complete |
| Proof ownership and understanding | Author confirms understanding of all eight proofs and formalizations | Confirmed |
| GitHub release | Final repository documentation completed. | completed |

## Selection criteria

The three criteria from the project plan should be applied to every selected item:

1. A complete paper proof exists and the author can explain it without relying on Lean.
2. The English statement can be translated faithfully into Lean without weakening or strengthening the hypotheses.
3. The final set provides breadth across algebra, number theory, inequalities, combinatorics and analysis.

The eight selected problems cover all five areas at least once. The selection criteria below are applied retrospectively to explain the final set. They should not be read as evidence that a contemporaneous shortlist or scoring exercise existed before the eight problems were selected.
