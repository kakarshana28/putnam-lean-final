/-
Problem: Putnam 2019 A1. Determine the values of
A^3+B^3+C^3-3ABC for nonnegative integers A,B,C.

Formal statement: integer variables are constrained to be nonnegative. The
main theorem is an `iff`: n is represented exactly when n >= 0 and its integer
remainder modulo 9 is neither 3 nor 6.

Proof idea: Factor the cubic expression, prove that divisibility by 3 forces
divisibility by 9, then construct witnesses in the permitted residue classes.
Formalization focus: handle integer divisibility and remainders separately from
the nonnegative witness constructions.
-/


import Mathlib

-- Stage 1A: General factorization
theorem putnam_2019_a1_factorization (a b c : ℤ) :
    a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c =
      (a + b + c) *
        (a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a) := by
  ring

-- Alternative shifted factorization retained for exploration; the final argument uses the sum-of-cubes factorization.
-- Stage 1B: Shifted factorization
theorem putnam_2019_a1_shifted_factorization (a b c : ℤ) :
    a ^ 3 + (a + b) ^ 3 + (a + c) ^ 3
        - 3 * a * (a + b) * (a + c) =
      (b ^ 2 - b * c + c ^ 2) * (3 * a + b + c) := by
  ring

-- Stage 2A: The quadratic factor is nonnegative
theorem putnam_2019_a1_quadratic_nonnegative (a b c : ℤ) :
    0 ≤ a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a := by
  nlinarith [sq_nonneg (a - b),
    sq_nonneg (b - c),
    sq_nonneg (c - a)]

-- Stage 2B: The original expression is nonnegative
theorem putnam_2019_a1_nonnegative (a b c : ℤ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    0 ≤ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c := by
  rw [putnam_2019_a1_factorization]
  apply mul_nonneg
  · omega
  · exact putnam_2019_a1_quadratic_nonnegative a b c

-- Auxiliary identity retained for exploration; the final divisibility proof uses a related identity directly.
-- Stage 3A: Quadratic identity
theorem putnam_2019_a1_quadratic_identity (b c : ℤ) :
    b ^ 2 - b * c + c ^ 2 = (b + c) ^ 2 - 3 * b * c := by
  ring

-- Auxiliary regrouping identity retained for exploration.
-- Stage 3B: Linear identity
theorem putnam_2019_a1_linear_identity (a b c : ℤ) :
    3 * a + b + c = 3 * a + (b + c) := by
  ring

-- Stage 3C: If 3 divides the sum, it divides the quadratic factor
theorem putnam_2019_a1_quadratic_divisible
    (a b c : ℤ)
    (hs : 3 ∣ a + b + c) :
    3 ∣ a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a := by
  obtain ⟨k, hk⟩ := hs
  refine ⟨3 * k ^ 2 - (a * b + b * c + c * a), ?_⟩
  calc
    a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a
        = (a + b + c) ^ 2 - 3 * (a * b + b * c + c * a) := by
            ring
    _ = (3 * k) ^ 2 - 3 * (a * b + b * c + c * a) := by
            rw [hk]
    _ = 3 * (3 * k ^ 2 - (a * b + b * c + c * a)) := by
            ring

-- Stage 3D: If 3 divides the expression, it divides the sum
theorem putnam_2019_a1_sum_divisible
    (a b c : ℤ)
    (h : 3 ∣ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c) :
    3 ∣ a + b + c := by
  rw [putnam_2019_a1_factorization] at h
  have hp : Nat.Prime 3 := by norm_num
  have hsplit := Int.Prime.dvd_mul' hp h
  rcases hsplit with hs | hq
  · exact hs
  · have hrel :
        (a + b + c) ^ 2 =
          (a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a)
            + 3 * (a * b + b * c + c * a) := by
        ring
    obtain ⟨k, hk⟩ := hq
    have hsquare :
        (a + b + c) ^ 2 = 3 * (k + a * b + b * c + c * a) := by
      calc
        (a + b + c) ^ 2 =
            (a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c - c * a)
              + 3 * (a * b + b * c + c * a) := hrel
        _ = 3 * k + 3 * (a * b + b * c + c * a) := by
              rw [hk]
              norm_num
        _ = 3 * (k + a * b + b * c + c * a) := by
              ring
    have hdiv : 3 ∣ (a + b + c) ^ 2 := by
      exact ⟨k + a * b + b * c + c * a, hsquare⟩
    exact Int.Prime.dvd_pow' hp hdiv

-- Stage 3E: If 3 divides the expression, 9 divides it
theorem putnam_2019_a1_divisibility
    (a b c : ℤ)
    (h : 3 ∣ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c) :
    9 ∣ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c := by
  have hs := putnam_2019_a1_sum_divisible a b c h
  have hq := putnam_2019_a1_quadratic_divisible a b c hs
  rw [putnam_2019_a1_factorization]
  obtain ⟨u, hu⟩ := hs
  obtain ⟨v, hv⟩ := hq
  refine ⟨u * v, ?_⟩
  rw [hu, hv]
  ring

-- Stage 4A: Construct 3k + 1
theorem putnam_2019_a1_construct_one (k : ℤ) :
    k ^ 3 + k ^ 3 + (k + 1) ^ 3
      - 3 * k * k * (k + 1) = 3 * k + 1 := by
  ring

-- Stage 4B: Construct 3k + 2
theorem putnam_2019_a1_construct_two (k : ℤ) :
    k ^ 3 + (k + 1) ^ 3 + (k + 1) ^ 3
      - 3 * k * (k + 1) * (k + 1) = 3 * k + 2 := by
  ring

-- Stage 4C: Construct 9k
theorem putnam_2019_a1_construct_nine (k : ℤ) :
    (k - 1) ^ 3 + k ^ 3 + (k + 1) ^ 3
      - 3 * (k - 1) * k * (k + 1) = 9 * k := by
  ring

-- Stage 4D: Construct zero
theorem putnam_2019_a1_construct_zero :
    (0 : ℤ) ^ 3 + 0 ^ 3 + 0 ^ 3 - 3 * 0 * 0 * 0 = 0 := by
  norm_num

-- Stage 5A: Construct every allowed nonnegative integer
theorem putnam_2019_a1_construct_all
    (n : ℤ) (hn : 0 ≤ n)
    (h3 : n % 9 ≠ 3) (h6 : n % 9 ≠ 6) :
    ∃ a b c : ℤ,
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧
      a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c = n := by
  by_cases hzero : n = 0
  · subst n
    exact ⟨0, 0, 0, by norm_num, by norm_num, by norm_num,
      putnam_2019_a1_construct_zero⟩
  · by_cases hmod : n % 3 = 1
    · let k := n / 3
      have hk : n = 3 * k + 1 := by
        dsimp [k]
        omega
      refine ⟨k, k, k + 1, ?_, ?_, ?_, ?_⟩
      · dsimp [k]
        omega
      · dsimp [k]
        omega
      · dsimp [k]
        omega
      · rw [putnam_2019_a1_construct_one]
        exact hk.symm
    · by_cases hmod2 : n % 3 = 2
      · let k := n / 3
        have hk : n = 3 * k + 2 := by
          dsimp [k]
          omega
        refine ⟨k, k + 1, k + 1, ?_, ?_, ?_, ?_⟩
        · dsimp [k]
          omega
        · dsimp [k]
          omega
        · dsimp [k]
          omega
        · rw [putnam_2019_a1_construct_two]
          exact hk.symm
      · have hmod0 : n % 3 = 0 := by omega
        have hmod9 : n % 9 = 0 := by omega
        let k := n / 9
        have hk : n = 9 * k := by
          dsimp [k]
          omega
        have hkpos : 1 ≤ k := by
          dsimp [k]
          omega
        refine ⟨k - 1, k, k + 1, ?_, ?_, ?_, ?_⟩
        · omega
        · omega
        · omega
        · rw [putnam_2019_a1_construct_nine]
          omega

-- Stage 5B: Exclude residues 3 and 6 modulo 9
theorem putnam_2019_a1_excludes_three_six
    (a b c : ℤ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    let n := a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c
    n % 9 ≠ 3 ∧ n % 9 ≠ 6 := by
  dsimp
  have hnonneg := putnam_2019_a1_nonnegative a b c ha hb hc
  constructor
  · intro h3
    have hdiv3 : 3 ∣ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c := by
      refine ⟨(a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c) / 3, ?_⟩
      omega
    have hdiv9 := putnam_2019_a1_divisibility a b c hdiv3
    obtain ⟨k, hk⟩ := hdiv9
    omega
  · intro h6
    have hdiv3 : 3 ∣ a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c := by
      refine ⟨(a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c) / 3, ?_⟩
      omega
    have hdiv9 := putnam_2019_a1_divisibility a b c hdiv3
    obtain ⟨k, hk⟩ := hdiv9
    omega

-- Stage 5C: Final characterization
theorem putnam_2019_a1_final (n : ℤ) :
    (∃ a b c : ℤ,
      0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧
      a ^ 3 + b ^ 3 + c ^ 3 - 3 * a * b * c = n) ↔
    (0 ≤ n ∧ n % 9 ≠ 3 ∧ n % 9 ≠ 6) := by
  constructor
  · rintro ⟨a, b, c, ha, hb, hc, rfl⟩
    have hnonneg := putnam_2019_a1_nonnegative a b c ha hb hc
    have hmod := putnam_2019_a1_excludes_three_six a b c ha hb hc
    exact ⟨hnonneg, hmod.1, hmod.2⟩
  · rintro ⟨hn, h3, h6⟩
    exact putnam_2019_a1_construct_all n hn h3 h6

#print axioms putnam_2019_a1_construct_all
#print axioms putnam_2019_a1_excludes_three_six
#print axioms putnam_2019_a1_final
