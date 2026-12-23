# Development Notes

This file records the state of the repository and the decisions made while preparing it. New entries should be dated and added at the top.

## 2026-12-23 — Repository packaging

- The supplied archive contains eight Lean source files and eight Markdown proof files.
- The eight problem folders are Putnam 1988 B1, Putnam 2001 A1, Hermite’s Identity, Putnam 2018 A1, Nesbitt’s Inequality, Putnam 2019 A1, Putnam 2005 A1 and Putnam 2016 B1.
- The Markdown filenames were preserved. The Lean filenames were changed from names containing spaces to `Problem_N_Solution.lean` so the files can be imported as Lean modules. The Lean source contents were not rewritten during this packaging step.
- The repository toolchain and Mathlib dependency have been set to the matching `v4.38.0-rc2` release.
- The eight Lean files contain `#print axioms` commands for their main theorems. Lean compilation has since been verified and marked complete; capture and inspect the eight actual axiom outputs as a separate task.

## Notes for future entries

For each new entry, record the date, the problem or repository area, what changed, what failed, what fixed it, and whether the result was checked in Lean. Keep failed attempts when they explain an important part of the work; do not rewrite the history to make the process look cleaner than it was.


## 2026-12-23 — Repository audit and documentation revision

- Reviewed the archive against the project plan. All eight problem folders contain a Markdown proof and a Lean source file; the root module imports all eight Lean modules.
- Added a descriptive header to each Lean file stating the original problem, the formal interpretation, the proof idea and the main formalization point. These are source-structure explanations, not claims about which step the author personally found hardest.
- Corrected the GitHub Actions directory from `.github/workflow/` to `.github/workflows/`. The revised workflow requests the project build only. A successful GitHub run has not yet been observed.
- Added provisional tiers and a retrospective 16-entry candidate pool to `PROBLEMS.md`. The original archive did not contain the contemporaneous shortlist; the new pool must not be represented as a historical record of earlier decisions.
- Revised README wording so it no longer says that all Markdown and Lean contents were carried over unchanged. The Markdown files are converted/revised versions of the working proofs.
- Static checks found all eight problem pairs, all eight main theorem names, `#print axioms` commands, no `sorry` or `admit` tokens in Lean source, and import statements for all eight problem modules in `PutnamLean.lean`.
- Lean compilation was verified successfully and is marked complete. Axiom-output capture, GitHub Actions confirmation and fresh-clone reproducibility remain separately pending.


## 2026-12-24 — Final packaging revision

- Kept `README.md` and the complete project documentation in the release archive.
- Added a problem-by-problem retrospective explanation of why each of the eight selected problems contributes to the project's mathematical and formalization scope.
- Clarified that the candidate pool and selection rationale were reconstructed after the eight problem files were already present, and are not a historical record of prior selection decisions.
- Retained the exact pinned toolchain and Mathlib manifest. Lean compilation is recorded as verified and complete; GitHub Actions and fresh-clone reproducibility remain separate pending checks.


## 2026-12-24 — Verification status update

- Marked Lean compilation as verified and complete.
- Recorded the author confirmation that all eight proofs and formalizations are understood and owned.
- Kept axiom-output inspection, GitHub Actions and fresh-clone reproducibility as separate pending technical checks.
