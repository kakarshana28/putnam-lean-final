# Putnam-Style Proofs Formalized in Lean 4

This repository contains eight mathematical problems, each with an informal proof in Markdown and a corresponding Lean 4 formalization. Six problems come from the William Lowell Putnam Mathematical Competition; the other two are Hermite's identity and Nesbitt's inequality. The selected set spans algebra, number theory, inequalities, combinatorics and real analysis.

Each problem has its own folder containing the written argument and Lean source. The Markdown file explains the mathematics; the Lean file formalizes the statement, supporting lemmas and proof. The main theorem in each file is followed by a `#print axioms` command.

## Problems

| # | Problem | Main theorem | Written proof | Lean source |
|---:|---|---|---|---|
| 1 | Putnam 1988 B1 | `putnam_1988_b1` | [Markdown](Problems/01_Putnam_1988_B1/Problem_1_Solution.md) | [Lean](Problems/01_Putnam_1988_B1/Problem_1_Solution.lean) |
| 2 | Putnam 2001 A1 | `putnam_2001_a1` | [Markdown](Problems/02_Putnam_2001_A1/Problem_2_Solution.md) | [Lean](Problems/02_Putnam_2001_A1/Problem_2_Solution.lean) |
| 3 | Hermite's Identity | `hermite_identity` | [Markdown](Problems/03_Hermite_Identity/Problem_3_Solution.md) | [Lean](Problems/03_Hermite_Identity/Problem_3_Solution.lean) |
| 4 | Putnam 2018 A1 | `putnam_2018_a1` | [Markdown](Problems/04_Putnam_2018_A1/Problem_4_Solution.md) | [Lean](Problems/04_Putnam_2018_A1/Problem_4_Solution.lean) |
| 5 | Nesbitt's Inequality | `nesbitt_inequality`, `nesbitt_equality_iff` | [Markdown](Problems/05_Nesbitt_Inequality/Problem_5_Solution.md) | [Lean](Problems/05_Nesbitt_Inequality/Problem_5_Solution.lean) |
| 6 | Putnam 2019 A1 | `putnam_2019_a1_final` | [Markdown](Problems/06_Putnam_2019_A1/Problem_6_Solution.md) | [Lean](Problems/06_Putnam_2019_A1/Problem_6_Solution.lean) |
| 7 | Putnam 2005 A1 | `putnam_2005_a1_exists_representation` | [Markdown](Problems/07_Putnam_2005_A1/Problem_7_Solution.md) | [Lean](Problems/07_Putnam_2005_A1/Problem_7_Solution.lean) |
| 8 | Putnam 2016 B1 | `putnam_2016_b1_final` | [Markdown](Problems/08_Putnam_2016_B1/Problem_8_Solution.md) | [Lean](Problems/08_Putnam_2016_B1/Problem_8_Solution.lean) |


## Toolchain

The repository pins Lean `v4.38.0-rc2` in `lean-toolchain` and the matching Mathlib dependency in `lakefile.lean`. The exact dependency revision is locked in `lake-manifest.json`.

## Build and verification

With Git and the pinned Lean toolchain installed, run these commands from the repository root:

```bash
lake exe cache get
lake build
```

`PutnamLean.lean` imports all eight problem modules, so building the `PutnamLean` library checks the complete set together. A direct check of one file can be run with:

```bash
lake env lean Problems/04_Putnam_2018_A1/Problem_4_Solution.lean
```


GitHub Actions is configured in `.github/workflows/lean.yml` to run the project build on pushes to `main`, pull requests, and manual dispatch. The workflow checks out the repository, builds the complete Lean project using the pinned toolchain, and runs all eight Lean source files to display their `#print axioms` results. The latest observed GitHub Actions run completed successfully.

The complete project build finished successfully with **18,501 jobs** and exit code **0**. The GitHub Actions build and theorem axiom-output steps also passed.

The eight main theorem axiom outputs have been captured and inspected. Seven report the standard set `[propext, Classical.choice, Quot.sound]`. The main theorem `putnam_2001_a1` reports no axiom dependencies. No unexpected axioms appeared in the inspected main theorem outputs. The additional supporting theorem checks in Problems 4, 5 and 6 also reported only the standard set or subsets of it. Run lake build to reproduce these results.


## Repository layout

```text
putnam-lean-final/
├├── .github/
│   └── workflows/
│       └── lean.yml
├── .gitignore
├── README.md
├── lean-toolchain
├── lakefile.lean
├── lake-manifest.json
├── PutnamLean.lean
├── Problems/
│   ├── 01_Putnam_1988_B1/
│   │   ├── Problem_1_Solution.md
│   │   └── Problem_1_Solution.lean
│   ├── 02_Putnam_2001_A1/
│   │   ├── Problem_2_Solution.md
│   │   └── Problem_2_Solution.lean
│   ├── 03_Hermite_Identity/
│   │   ├── Problem_3_Solution.md
│   │   └── Problem_3_Solution.lean
│   ├── 04_Putnam_2018_A1/
│   │   ├── Problem_4_Solution.md
│   │   └── Problem_4_Solution.lean
│   ├── 05_Nesbitt_Inequality/
│   │   ├── Problem_5_Solution.md
│   │   └── Problem_5_Solution.lean
│   ├── 06_Putnam_2019_A1/
│   │   ├── Problem_6_Solution.md
│   │   └── Problem_6_Solution.lean
│   ├── 07_Putnam_2005_A1/
│   │   ├── Problem_7_Solution.md
│   │   └── Problem_7_Solution.lean
│   ├── 08_Putnam_2016_B1/
│   │   ├── Problem_8_Solution.md
│   │   └── Problem_8_Solution.lean
```





## Tools and assistance

AI assistance was used for selected repository maintenance tasks,
including GitHub Actions configuration, Lean/Lake build troubleshooting,
and documentation editing. I am responsible for selecting, creating, understanding and explaining the submitted mathematical informal proofs as well as formalizations and their verification results.


