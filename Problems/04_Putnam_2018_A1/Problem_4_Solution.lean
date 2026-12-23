/-
Problem: Putnam 2018 A1. Find all positive integer pairs (a,b) satisfying
1/a + 1/b = 3/2018.

Formal statement: a,b are natural numbers with strict positivity hypotheses;
the reciprocal equation is interpreted in the rational numbers. The final `iff`
classifies the complete set of ordered pairs, not merely a list of examples.

Proof idea: Clear denominators, factor (3a-2018)(3b-2018)=2018^2, classify
positive divisors congruent to 1 modulo 3, and recover a,b.
Formalization focus: move carefully among ℚ, ℤ and ℕ, preserving positivity,
exact division and the finite divisor classification.
-/

import Mathlib

-- Stage 1: Algebraic factorization
theorem putnam_2018_a1_factorization (a b : ℤ) :
    2018 * (a + b) = 3 * a * b ↔
    (3 * a - 2018) * (3 * b - 2018) = 2018 ^ 2 := by
  constructor
  · intro h
    nlinarith
  · intro h
    nlinarith

-- Stage 2: Positivity of both factors
theorem putnam_2018_a1_positive_factors (a b : ℤ)
    (ha : 0 < a) (hb : 0 < b)
    (h : 2018 * (a + b) = 3 * a * b) :
    0 < 3 * a - 2018 ∧ 0 < 3 * b - 2018 := by
  have h1 : 2018 * a = b * (3 * a - 2018) := by
    nlinarith [h]
  have h2 : 2018 * b = a * (3 * b - 2018) := by
    nlinarith [h]
  have hp1 : 0 < b * (3 * a - 2018) := by
    rw [← h1]
    positivity
  have hp2 : 0 < a * (3 * b - 2018) := by
    rw [← h2]
    positivity
  constructor
  · exact (mul_pos_iff_of_pos_left hb).mp hp1
  · exact (mul_pos_iff_of_pos_left ha).mp hp2

-- Stage 3: Prime factorization of 2018
theorem putnam_2018_a1_prime_1009 : Nat.Prime 1009 := by
  norm_num

-- Auxiliary factorization fact; the final divisor proof also records the prime-power route below.
theorem putnam_2018_a1_factorization_2018 :
    2018 = 2 * 1009 := by
  norm_num

-- Stage 4: The modulo 3 condition
theorem putnam_2018_a1_power_1009_mod_three (j : ℕ) :
    1009 ^ j % 3 = 1 := by
  induction j with
  | zero =>
      norm_num
  | succ j ih =>
      simp [pow_succ, Nat.mul_mod, ih]

-- Alternative exponent-based divisor filter retained as an auxiliary lemma.
theorem putnam_2018_a1_exponent_even
    (i j : ℕ) (hi : i ≤ 2)
    (hmod : (2 ^ i * 1009 ^ j) % 3 = 1) :
    i = 0 ∨ i = 2 := by
  have hpow := putnam_2018_a1_power_1009_mod_three j
  have htwo : 2 ^ i % 3 = 1 := by
    simpa [Nat.mul_mod, hpow] using hmod
  interval_cases i
  · exact Or.inl rfl
  · norm_num at htwo
  · exact Or.inr rfl

-- Stage 5: Listing the six possible factors
-- Alternative explicit candidate enumeration retained as an auxiliary lemma.
theorem putnam_2018_a1_candidate_factors
    (i j : ℕ) (hi : i = 0 ∨ i = 2) (hj : j ≤ 2) :
    2 ^ i * 1009 ^ j = 1 ∨
    2 ^ i * 1009 ^ j = 4 ∨
    2 ^ i * 1009 ^ j = 1009 ∨
    2 ^ i * 1009 ^ j = 4036 ∨
    2 ^ i * 1009 ^ j = 1018081 ∨
    2 ^ i * 1009 ^ j = 4072324 := by
  rcases hi with rfl | rfl
  · interval_cases j <;> norm_num
  · interval_cases j <;> norm_num

-- Stage 6: Calculating the ordered pairs
theorem putnam_2018_a1_ordered_pairs
    (d e a b : ℤ)
    (hd : d = 1 ∨ d = 4 ∨ d = 1009 ∨
      d = 4036 ∨ d = 1018081 ∨ d = 4072324)
    (hde : d * e = 2018 ^ 2)
    (ha : 3 * a = d + 2018)
    (hb : 3 * b = e + 2018) :
    (a = 673 ∧ b = 1358114) ∨
    (a = 674 ∧ b = 340033) ∨
    (a = 1009 ∧ b = 2018) ∨
    (a = 2018 ∧ b = 1009) ∨
    (a = 340033 ∧ b = 674) ∨
    (a = 1358114 ∧ b = 673) := by
  rcases hd with h | h | h | h | h | h
  · subst d
    have he : e = 4072324 := by nlinarith [hde]
    subst e
    exact Or.inl ⟨by omega, by omega⟩
  · subst d
    have he : e = 1018081 := by nlinarith [hde]
    subst e
    exact Or.inr (Or.inl ⟨by omega, by omega⟩)
  · subst d
    have he : e = 4036 := by nlinarith [hde]
    subst e
    exact Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩))
  · subst d
    have he : e = 1009 := by nlinarith [hde]
    subst e
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩)))
  · subst d
    have he : e = 4 := by nlinarith [hde]
    subst e
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩))))
  · subst d
    have he : e = 1 := by nlinarith [hde]
    subst e
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, by omega⟩))))

-- Stage 7A: Nine-divisor classification
theorem putnam_2018_a1_nine_divisors
    (d : ℕ) (hd : d ∣ 2018 ^ 2) (hpos : 0 < d) :
    d = 1 ∨ d = 2 ∨ d = 4 ∨
    d = 1009 ∨ d = 2018 ∨ d = 4036 ∨
    d = 1009 ^ 2 ∨ d = 2 * 1009 ^ 2 ∨ d = 4 * 1009 ^ 2 := by
  -- 2018^2 = 2^2 * 1009^2
  have e : (2018 : ℕ) ^ 2 = 2 ^ 2 * 1009 ^ 2 := by norm_num
  rw [e] at hd
  -- a divisor of a product splits as (divisor of 2^2) * (divisor of 1009^2)
  obtain ⟨k₁, k₂, h₁, h₂, rfl⟩ := Nat.dvd_mul.1 hd
  -- divisors of a prime power are powers of that prime
  obtain ⟨i, hi, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 h₁
  obtain ⟨j, hj, rfl⟩ := (Nat.dvd_prime_pow putnam_2018_a1_prime_1009).1 h₂
  interval_cases i <;> interval_cases j <;> norm_num

-- Stage 7B: only six divisors are ≡ 1 (mod 3)
theorem putnam_2018_a1_six_divisors
    (d : ℕ) (hd : d ∣ 2018 ^ 2) (hpos : 0 < d) (hmod : d % 3 = 1) :
    d = 1 ∨ d = 4 ∨ d = 1009 ∨ d = 4036 ∨ d = 1018081 ∨ d = 4072324 := by
  rcases putnam_2018_a1_nine_divisors d hd hpos with
    h | h | h | h | h | h | h | h | h <;> subst h <;>
    first
    | (norm_num at hmod; done)   -- bad cases: hmod is false
    | norm_num                   -- good cases: the goal is a numeral fact

-- Stage 8A: from the integer equation to the six pairs (ℕ variables)
theorem putnam_2018_a1_nat_solutions (a b : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hz : (2018 : ℤ) * ((a : ℤ) + b) = 3 * a * b) :
    (a = 673 ∧ b = 1358114) ∨
    (a = 674 ∧ b = 340033) ∨
    (a = 1009 ∧ b = 2018) ∨
    (a = 2018 ∧ b = 1009) ∨
    (a = 340033 ∧ b = 674) ∨
    (a = 1358114 ∧ b = 673) := by
  -- both factors are positive (Stage 2), and multiply to 2018^2 (Stage 1)
  obtain ⟨p1, p2⟩ := putnam_2018_a1_positive_factors a b
    (by exact_mod_cast ha) (by exact_mod_cast hb) hz
  have hprod := (putnam_2018_a1_factorization a b).1 hz
  -- name the factors as natural numbers d, e
  obtain ⟨d, hd⟩ := Int.eq_ofNat_of_zero_le p1.le
  obtain ⟨e, he⟩ := Int.eq_ofNat_of_zero_le p2.le
  -- d * e = 4072324 (= 2018^2), first in ℤ, then in ℕ
  have hde : (d : ℤ) * e = 2018 ^ 2 := by rw [← hd, ← he]; exact hprod
  have hde' : (d : ℤ) * e = 4072324 := by rw [hde]; norm_num
  have hden : d * e = 4072324 := by exact_mod_cast hde'
  have hdvd : d ∣ 2018 ^ 2 := by
    have h2018 : (2018 : ℕ) ^ 2 = 4072324 := by norm_num
    rw [h2018, ← hden]
    exact dvd_mul_right d e
  -- d > 0, because d = 3a - 2018 > 0
  have hdpos : 0 < d := by
    rw [hd] at p1
    exact_mod_cast p1
  -- d ≡ 1 (mod 3), because d = 3a - 2018
  have hmod : d % 3 = 1 := by
    clear hz hprod hde hde' hden hdvd p2 he
    omega
  -- the six candidates for d (Stages 7A, 7B)
  have h6 := putnam_2018_a1_six_divisors d hdvd hdpos hmod
  have h6' : (d : ℤ) = 1 ∨ (d : ℤ) = 4 ∨ (d : ℤ) = 1009 ∨
      (d : ℤ) = 4036 ∨ (d : ℤ) = 1018081 ∨ (d : ℤ) = 4072324 := by
    rcases h6 with h | h | h | h | h | h <;> simp [h]
  -- reconstruct a and b (Stage 6)
  have key := putnam_2018_a1_ordered_pairs d e a b h6' hde
    (by linarith) (by linarith)
  -- convert the ℤ equalities back to ℕ
  rcases key with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩
  · exact Or.inr (Or.inl ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩))))

-- Stage 8B: the rational equation is the integer equation
theorem putnam_2018_a1_rational_iff (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    (1 / (a : ℚ) + 1 / (b : ℚ) = 3 / 2018) ↔
    (2018 : ℤ) * ((a : ℤ) + b) = 3 * a * b := by
  have ha' : (a : ℚ) ≠ 0 := by positivity
  have hb' : (b : ℚ) ≠ 0 := by positivity
  rw [div_add_div _ _ ha' hb', div_eq_div_iff (mul_ne_zero ha' hb') (by norm_num)]
  constructor
  · intro h
    have h' : (2018 : ℚ) * (a + b) = 3 * a * b := by linarith
    exact_mod_cast h'
  · intro h
    have h' : (2018 : ℚ) * (a + b) = 3 * a * b := by exact_mod_cast h
    linarith

-- Stage 8C: the complete solution
theorem putnam_2018_a1 (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    (1 / (a : ℚ) + 1 / (b : ℚ) = 3 / 2018) ↔
    ((a = 673 ∧ b = 1358114) ∨
     (a = 674 ∧ b = 340033) ∨
     (a = 1009 ∧ b = 2018) ∨
     (a = 2018 ∧ b = 1009) ∨
     (a = 340033 ∧ b = 674) ∨
     (a = 1358114 ∧ b = 673)) := by
  constructor
  · intro h
    exact putnam_2018_a1_nat_solutions a b ha hb
      ((putnam_2018_a1_rational_iff a b ha hb).1 h)
  · intro h
    rw [putnam_2018_a1_rational_iff a b ha hb]
    rcases h with
      ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      norm_num

#print axioms putnam_2018_a1_factorization
#print axioms putnam_2018_a1_positive_factors
#print axioms putnam_2018_a1_prime_1009
#print axioms putnam_2018_a1_factorization_2018
#print axioms putnam_2018_a1_power_1009_mod_three
#print axioms putnam_2018_a1_exponent_even
#print axioms putnam_2018_a1_candidate_factors
#print axioms putnam_2018_a1_ordered_pairs
#print axioms putnam_2018_a1_nine_divisors
#print axioms putnam_2018_a1_six_divisors
#print axioms putnam_2018_a1_nat_solutions
#print axioms putnam_2018_a1_rational_iff
#print axioms putnam_2018_a1