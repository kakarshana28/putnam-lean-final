import Lake
open Lake DSL

package «putnam-lean» where
  version := v!"0.1.0"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.38.0-rc2"

@[default_target]
lean_lib PutnamLean where
  roots := #[`PutnamLean, `Problems]
  globs := #[.one `PutnamLean, .submodules `Problems]
