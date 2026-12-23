/-
Problem: Nesbitt's inequality. For positive real a,b,c, prove
 a/(b+c) + b/(c+a) + c/(a+b) >= 3/2,
with equality exactly when a=b=c.

Formal statement: the inequality is a theorem over ℝ with three positivity
hypotheses. A separate iff theorem formalizes the equality condition.

Proof idea: Apply the Engel/Titu form of Cauchy-Schwarz, then use
(a+b+c)^2 >= 3(ab+bc+ca), with equality analysis.
Formalization focus: keep all denominators positive and derive the equality
condition from the complete inequality chain rather than assuming it.
-/


import Mathlib

-- Stage 1: The square inequality
theorem nesbitt_square_inequality (a b c : ℝ) :
    3 * (a * b + b * c + c * a) ≤ (a + b + c) ^ 2 := by
  nlinarith [sq_nonneg (a - b),
    sq_nonneg (b - c),
    sq_nonneg (c - a)]

-- Stage 2: Cauchy-Schwarz bound
theorem nesbitt_cauchy_bound (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b + c) ^ 2 / (2 * (a * b + b * c + c * a)) ≤
      a / (b + c) + b / (c + a) + c / (a + b) := by
  let u := a * (b + c)
  let v := b * (c + a)
  let w := c * (a + b)
  have hu : 0 < u := by positivity
  have hv : 0 < v := by positivity
  have hw : 0 < w := by positivity
  have hsum : u + v + w = 2 * (a * b + b * c + c * a) := by
    dsimp [u, v, w]
    ring
  have hidentity :
      (a ^ 2 / u + b ^ 2 / v + c ^ 2 / w) * (u + v + w)
        - (a + b + c) ^ 2 =
      (a * v - b * u) ^ 2 / (u * v) +
      (a * w - c * u) ^ 2 / (u * w) +
      (b * w - c * v) ^ 2 / (v * w) := by
    field_simp [ne_of_gt hu, ne_of_gt hv, ne_of_gt hw]
    ring
  have hgap :
      0 ≤ (a ^ 2 / u + b ^ 2 / v + c ^ 2 / w) *
        (u + v + w) - (a + b + c) ^ 2 := by
    rw [hidentity]
    positivity
  have h1 : a ^ 2 / u = a / (b + c) := by
    dsimp [u]
    field_simp
  have h2 : b ^ 2 / v = b / (c + a) := by
    dsimp [v]
    field_simp
  have h3 : c ^ 2 / w = c / (a + b) := by
    dsimp [w]
    field_simp
  rw [hsum, h1, h2, h3] at hgap
  have hpositive : 0 < 2 * (a * b + b * c + c * a) := by
    positivity
  apply (div_le_iff₀ hpositive).2
  nlinarith [hgap]

-- Stage 3: Final Nesbitt inequality
theorem nesbitt_inequality (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    3 / 2 ≤ a / (b + c) + b / (c + a) + c / (a + b) := by
  have hbasic := nesbitt_square_inequality a b c
  have hcs := nesbitt_cauchy_bound a b c ha hb hc
  have hpositive : 0 < 2 * (a * b + b * c + c * a) := by
    positivity
  have hmiddle :
      (3 : ℝ) / 2 ≤
        (a + b + c) ^ 2 /
          (2 * (a * b + b * c + c * a)) := by
    rw [le_div_iff₀ hpositive]
    nlinarith [hbasic]
  exact le_trans hmiddle hcs

-- Stage 4: Equality holds exactly when a = b = c
theorem nesbitt_equality_iff (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    a / (b + c) + b / (c + a) + c / (a + b) = 3 / 2
      ↔ a = b ∧ b = c := by
  constructor
  · intro heq
    have hbasic := nesbitt_square_inequality a b c
    have hpositive : 0 < 2 * (a * b + b * c + c * a) := by
      positivity
    have hmiddle :
        (3 : ℝ) / 2 ≤
          (a + b + c) ^ 2 /
            (2 * (a * b + b * c + c * a)) := by
      rw [le_div_iff₀ hpositive]
      nlinarith [hbasic]
    have hcs := nesbitt_cauchy_bound a b c ha hb hc
    have hupper :
        (a + b + c) ^ 2 /
          (2 * (a * b + b * c + c * a)) ≤ 3 / 2 := by
      rw [heq] at hcs
      exact hcs
    have hratio :
        (a + b + c) ^ 2 /
          (2 * (a * b + b * c + c * a)) = 3 / 2 :=
      (le_antisymm hmiddle hupper).symm
    have hsumEq :
        (a + b + c) ^ 2 = 3 * (a * b + b * c + c * a) := by
      have h := hratio
      field_simp [ne_of_gt hpositive] at h
      nlinarith [h]
    have hzero :
        (a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2 = 0 := by
      nlinarith [hsumEq]
    constructor <;> nlinarith [
      sq_nonneg (a - b),
      sq_nonneg (b - c),
      sq_nonneg (c - a)]
  · rintro ⟨hab, hbc⟩
    subst b
    subst c
    have hden : a + a ≠ 0 := by positivity
    field_simp [hden]
    <;> ring

#print axioms nesbitt_square_inequality
#print axioms nesbitt_cauchy_bound
#print axioms nesbitt_inequality
#print axioms nesbitt_equality_iff
