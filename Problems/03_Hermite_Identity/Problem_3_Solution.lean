/-
Problem: Hermite's identity. For every real x,
 floor x + floor (x + 1/2) = floor (2*x).

Formal statement: x is real and Lean's integer floor is used on each real
expression. The equality is an equality of integers, matching the stated identity.

Proof idea: Let n = floor x and split the fractional part x - n at 1/2.
Formalization focus: establish the lower and upper floor bounds, then show the
candidate floor values in each case using `Int.floor_eq_iff`.
-/


import Mathlib

theorem hermite_identity (x : ℝ) :
    ⌊x⌋ + ⌊x + 1 / 2⌋ = ⌊2 * x⌋ := by
  let n := ⌊x⌋
  have hlow : (n : ℝ) ≤ x := Int.floor_le x
  have hhigh : x < (n : ℝ) + 1 := Int.lt_floor_add_one x
  by_cases h : x - n < 1 / 2
  · have h1 : ⌊x + 1 / 2⌋ = n := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    have h2 : ⌊2 * x⌋ = 2 * n := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    rw [h1, h2]
    change n + n = 2 * n
    ring
  · have hfrac : (1 : ℝ) / 2 ≤ x - n := le_of_not_gt h
    have h1 : ⌊x + 1 / 2⌋ = n + 1 := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    have h2 : ⌊2 * x⌋ = 2 * n + 1 := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    rw [h1, h2]
    change n + (n + 1) = 2 * n + 1
    ring

#print axioms hermite_identity
