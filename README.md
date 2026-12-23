# Putnam-Style Proofs Formalized in Lean 4

This repository contains eight mathematical problems, each with an informal proof in Markdown and a corresponding Lean 4 formalization. Six problems come from the William Lowell Putnam Mathematical Competition; the other two are Hermite's identity and Nesbitt's inequality. The selected set spans algebra, number theory, inequalities, combinatorics and real analysis.

Each problem has its own folder containing the written argument and Lean source. The Markdown file explains the mathematics; the Lean file formalizes the statement, supporting lemmas and proof. The main theorem in each file is followed by a `#print axioms` command.

## Problems

| # | Problem | Proposed tier | Main theorem | Written proof | Lean source |
|---:|---|---:|---|---|---|
| 1 | Putnam 1988 B1 | 1 | `putnam_1988_b1` | [Markdown](Problems/01_Putnam_1988_B1/Problem_1_Solution.md) | [Lean](Problems/01_Putnam_1988_B1/Problem_1_Solution.lean) |
| 2 | Putnam 2001 A1 | 1 | `putnam_2001_a1` | [Markdown](Problems/02_Putnam_2001_A1/Problem_2_Solution.md) | [Lean](Problems/02_Putnam_2001_A1/Problem_2_Solution.lean) |
| 3 | Hermite's Identity | 1 | `hermite_identity` | [Markdown](Problems/03_Hermite_Identity/Problem_3_Solution.md) | [Lean](Problems/03_Hermite_Identity/Problem_3_Solution.lean) |
| 4 | Putnam 2018 A1 | 2 | `putnam_2018_a1` | [Markdown](Problems/04_Putnam_2018_A1/Problem_4_Solution.md) | [Lean](Problems/04_Putnam_2018_A1/Problem_4_Solution.lean) |
| 5 | Nesbitt's Inequality | 1 | `nesbitt_inequality`, `nesbitt_equality_iff` | [Markdown](Problems/05_Nesbitt_Inequality/Problem_5_Solution.md) | [Lean](Problems/05_Nesbitt_Inequality/Problem_5_Solution.lean) |
| 6 | Putnam 2019 A1 | 2 | `putnam_2019_a1_final` | [Markdown](Problems/06_Putnam_2019_A1/Problem_6_Solution.md) | [Lean](Problems/06_Putnam_2019_A1/Problem_6_Solution.lean) |
| 7 | Putnam 2005 A1 | 2 | `putnam_2005_a1_exists_representation` | [Markdown](Problems/07_Putnam_2005_A1/Problem_7_Solution.md) | [Lean](Problems/07_Putnam_2005_A1/Problem_7_Solution.lean) |
| 8 | Putnam 2016 B1 | 3 | `putnam_2016_b1_final` | [Markdown](Problems/08_Putnam_2016_B1/Problem_8_Solution.md) | [Lean](Problems/08_Putnam_2016_B1/Problem_8_Solution.lean) |

The tier labels are a provisional classification for this project, explained in [`PROBLEMS.md`](PROBLEMS.md). They are not official Putnam difficulty ratings.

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

GitHub Actions is configured in `.github/workflows/lean.yml` to run the project build on pushes to `main`, pull requests targeting `main`, and manual dispatch. **A workflow file is configuration, not evidence of a successful run.** The GitHub Actions result is tracked separately from the completed Lean compilation verification.

Lean compilation has been verified and is marked complete. The eight main theorem files contain `#print axioms` commands; their outputs still need to be captured and inspected individually. The expected standard axioms in this Mathlib setup are `propext`, `Classical.choice` and `Quot.sound`; these should not be presented as observed outputs until the actual results are recorded.

## Repository layout

```text
putnam-lean-main/
├── README.md
├── NOTES.md
├── PROBLEMS.md
├── AUDIT.md
├── lean-toolchain
├── lakefile.lean
├── lake-manifest.json
├── PutnamLean.lean
├── Problems/
│   ├── 01_Putnam_1988_B1/
│   │   ├── Problem_1_Solution.md
│   │   └── Problem_1_Solution.lean
│   ├── 02_Putnam_2001_A1/
│   ├── 03_Hermite_Identity/
│   ├── 04_Putnam_2018_A1/
│   ├── 05_Nesbitt_Inequality/
│   ├── 06_Putnam_2019_A1/
│   ├── 07_Putnam_2005_A1/
│   └── 08_Putnam_2016_B1/
└── .github/
    └── workflows/
        └── lean.yml
```

The repository groups each informal and formal proof in the same problem folder. This differs from the suggested `informal/` and `PutnamLean/` split in the project plan, but keeps each pair together and is documented here. `PutnamLean.lean` imports every problem module. The selection rationale for the eight chosen problems, including the retrospective nature of the candidate pool, is recorded in `PROBLEMS.md`.

## Use of tools and assistance

ChatGPT was used during project preparation for Lean explanations, help interpreting errors, locating Mathlib declarations, discussing proof structure and preparing repository documentation. AI-generated suggestions should be treated as drafts and checked against the original statement and the Lean environment. Before using this repository as application evidence, the author should make this disclosure fully specific to the actual history: identify any AI tool that drafted or materially rewrote informal proof text or Lean code, and do not imply independent authorship of material that was generated. The author confirms understanding and ownership of all eight mathematical arguments and their formalizations.

## Project records and current status

- [`PROBLEMS.md`](PROBLEMS.md): selected-problem tracker, provisional tier assessment and retrospective candidate pool.
- [`NOTES.md`](NOTES.md): dated development log; add only events and difficulties that actually occurred.
- `AUDIT.md`: repository audit and remaining technical verification evidence.
- [`AUDIT.md`](AUDIT.md): repository audit, scope and outstanding evidence.

Lean compilation is **verified and complete**. The remaining technical verification items are capture and inspection of all eight main theorem axiom outputs, a successful GitHub Actions run, and a successful fresh-clone build using the pinned toolchain. Proof ownership and understanding are confirmed.
