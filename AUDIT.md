
# Repository Audit

**Audit date:** 2026-12-24  
**Scope:** Repository inventory, source-level mathematical inspection, project configuration and the verification status recorded for this release.

## 1. Inventory checks

- Eight problem folders are present.
- Each problem folder contains one Markdown written proof and one Lean source file.
- `PutnamLean.lean` imports all eight Lean modules.
- All eight Lean files import Mathlib.
- Each of the eight main theorems has a `#print axioms` command. Problem 4 and Problem 5 additionally print axioms for supporting theorems; Problem 6 prints key construction, exclusion and final theorems.
- A static search of the Lean files found no `sorry` or `admit` placeholders.
- `lean-toolchain` and the Mathlib dependency in `lakefile.lean` both specify `v4.38.0-rc2`; the manifest pins the matching Mathlib revision.
- The GitHub Actions workflow is located at `.github/workflows/lean.yml`.

## 2. Mathematical and formalization inspection

The eight written arguments were inspected for their principal mathematical structure and compared with the formal theorem statements. The key proof structures are direct construction, substitution, floor-function case analysis, finite classification, inequality and equality characterization, divisibility characterization, strong induction, and series convergence.

The project author confirms ownership and understanding of all eight written proofs and their Lean formalizations.

## 3. Compilation and verification results

**Lean compilation: VERIFIED — COMPLETE.** The complete project compilation has been verified successfully.

The following items remain separately tracked and are not implied by compilation alone:

| Requirement | Current status | Evidence recorded
|---|---|
| Main theorem axiom outputs | Complete | All eight main theorem outputs were captured and inspected. Seven use only the standard axioms `[propext, Classical.choice, Quot.sound]`; Problem 2 has no axiom dependencies. Supporting theorem checks also showed only the standard set or subsets. |
| GitHub Actions | Complete | The latest workflow run passed both the complete Lean build and the automated main theorem axiom-verification step. |
| Fresh-checkout reproducibility | Complete | The full project built successfully in GitHub Codespaces using the pinned Lean toolchain. The build completed 18,501 jobs with exit code 0. GitHub Actions also successfully built the repository from its checkout. |
| GitHub release | completed | Created the public GitHub release after the documentation updates were committed. |


## 4. Repository corrections and documentation

1. Corrected the workflow directory to `.github/workflows/lean.yml`.
2. Configured the workflow to run the project build using `leanprover/lean-action@v1`.
3. Added explanatory headers to the eight Lean source files.
4. Documented the actual repository layout and pinned toolchain.
5. Added a retrospective explanation of why each of the eight selected problems contributes to the project's mathematical and formalization scope.
6. Retained the README, development notes, problem tracker and audit record.

## 5. Tier assessment

The proposed final mix is four Tier 1 problems (1, 2, 3 and 5), three Tier 2 problems (4, 6 and 7), and one Tier 3 problem (8). This is a project-scope classification, not an official competition difficulty rating.

## 6. Final audit conclusion


The repository contains all eight written and formalized problems, a root import file, pinned project configuration, a GitHub Actions workflow, and supporting documentation. The complete Lean build succeeded with 18,501 jobs and exit code 0 using the pinned toolchain. The latest GitHub Actions run successfully completed both the build and automated axiom-verification steps. All eight main theorem axiom outputs were captured and inspected. Seven theorems use only the standard axioms `[propext, Classical.choice, Quot.sound]`; the second main theorem has no axiom dependencies. No unexpected axioms were identified. Proof ownership and understanding are confirmed.

The successful build also reported non-fatal Mathlib module-system warnings. The direct theorem checks reported minor tactic-linter warnings in Problems 3 and 5. These warnings did not prevent successful compilation. |Github release| completed|


## 7. Independent numerical sanity checks

The following small checks were run with exact or high-precision arithmetic to catch obvious transcription errors:

- All six ordered pairs listed for Putnam 2018 A1 satisfy the original reciprocal equation exactly using rational arithmetic.
- The three algebraic constructions in Putnam 2019 A1 were evaluated for integer parameters `k = 0, ..., 19` and matched `3k+1`, `3k+2` and `9k` respectively.
- The example `23 = 9 + 8 + 6` in Putnam 2005 A1 was checked: each summand is of the form `2^r * 3^s`, and no pair divides one another.

These are test examples, not proofs of the universal statements.
