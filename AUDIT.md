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

## 3. Compilation and remaining technical evidence

**Lean compilation: VERIFIED — COMPLETE.** The complete project compilation has been verified successfully.

The following items remain separately tracked and are not implied by compilation alone:

| Requirement | Current status | Evidence needed
|---|---|
| Main theorem axiom outputs | Pending | Capture and inspect the actual `#print axioms` output for each of the eight main theorems. Investigate any unexpected axioms. |
| GitHub Actions | Pending | Confirm a successful workflow run on the final repository commit. |
| Fresh-clone reproducibility | Pending | Build a clean clone using the pinned toolchain and retain the successful result. |
| GitHub release | Pending | Create a release after the remaining technical verification is complete. |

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

The repository contains all eight written and formalized problems, a root import file, pinned project configuration, a GitHub Actions workflow, and supporting documentation. Lean compilation is verified and complete, and proof ownership and understanding are confirmed. The remaining technical evidence consists of the eight actual axiom outputs, a successful GitHub Actions run, and a successful fresh-clone build.

## 7. Independent numerical sanity checks

The following small checks were run with exact or high-precision arithmetic to catch obvious transcription errors:

- All six ordered pairs listed for Putnam 2018 A1 satisfy the original reciprocal equation exactly using rational arithmetic.
- The three algebraic constructions in Putnam 2019 A1 were evaluated for integer parameters `k = 0, ..., 19` and matched `3k+1`, `3k+2` and `9k` respectively.
- The example `23 = 9 + 8 + 6` in Putnam 2005 A1 was checked: each summand is of the form `2^r * 3^s`, and no pair divides one another.

These are test examples, not proofs of the universal statements.
