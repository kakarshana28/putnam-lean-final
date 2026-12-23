/-
Problem: Putnam 1988 B1. Every composite positive integer n can be written as
n = xy + xz + yz + 1 for positive integers x, y, z.

Formal statement: n and the factors a, b are integers. The hypothesis gives
n = a*b with a,b >= 2; the conclusion supplies positive integer witnesses x,y,z.
This is equivalent to the positive-integer formulation because the factor bounds
force n > 0, and the witnesses are required to be positive.

Proof idea: From n = a*b, choose x = a - 1, y = b - 1, z = 1 and expand.
Formalization focus: make the witness inequalities explicit before closing the
algebraic identity.
-/


import Mathlib

theorem putnam_1988_b1 (n : ℤ)
    (h : ∃ a b : ℤ, 2 ≤ a ∧ 2 ≤ b ∧ n = a * b) :
    ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧
      n = x * y + x * z + y * z + 1 := by
  obtain ⟨a, b, ha, hb, hab⟩ := h
  refine ⟨a - 1, b - 1, 1, ?_, ?_, by norm_num, ?_⟩
  · omega
  · omega
  · rw [hab]
    ring

#print axioms putnam_1988_b1
