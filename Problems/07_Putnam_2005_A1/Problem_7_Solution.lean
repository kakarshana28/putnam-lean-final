/-
Problem: Putnam 2005 A1. Every positive integer is a sum of one or more terms
2^r*3^s (r,s nonnegative), with no summand dividing another.

Formal statement: a nonempty list of natural-number summands represents n when
its sum is n, every entry has the required power form, and the list is pairwise
incomparable under divisibility. The main theorem supplies such a list for every
positive natural number.

Proof idea: Use strong induction. Double every term for even n; for odd n,
separate a largest power of 3 and append it to a doubled representation of the
smaller remainder.
Formalization focus: preserve pairwise non-divisibility, especially between the
new power of 3 and every doubled summand.
-/

import Mathlib

def IsPower23 (x : ℕ) : Prop :=
  ∃ r s : ℕ, x = 2 ^ r * 3 ^ s

def PairwiseIncomparable (xs : List ℕ) : Prop :=
  xs.Pairwise (fun x y => ¬ x ∣ y ∧ ¬ y ∣ x)

def IsRepresentation (n : ℕ) (xs : List ℕ) : Prop :=
  xs.sum = n ∧
  xs ≠ [] ∧
  (∀ x ∈ xs, IsPower23 x) ∧
  PairwiseIncomparable xs

theorem putnam_2005_a1_power23_positive
    (x : ℕ) (h : IsPower23 x) : 0 < x := by
  rcases h with ⟨r, s, rfl⟩
  positivity

theorem putnam_2005_a1_one_is_power23 :
    IsPower23 1 := by
  exact ⟨0, 0, by norm_num⟩

theorem putnam_2005_a1_double_power23
    (x : ℕ) (h : IsPower23 x) :
    IsPower23 (2 * x) := by
  rcases h with ⟨r, s, hx⟩
  refine ⟨r + 1, s, ?_⟩
  rw [hx]
  simp [pow_succ]
  ring

theorem putnam_2005_a1_sum_double (xs : List ℕ) :
    (xs.map (fun x => 2 * x)).sum = 2 * xs.sum := by
  induction xs with
  | nil =>
      simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [ih]
      omega

theorem putnam_2005_a1_double_not_dvd
    (x y : ℕ) :
    (¬ x ∣ y) → ¬ (2 * x) ∣ (2 * y) := by
  intro hxy hdouble
  obtain ⟨k, hk⟩ := hdouble
  apply hxy
  refine ⟨k, ?_⟩
  nlinarith

theorem putnam_2005_a1_double_pairwise
    (xs : List ℕ)
    (hxs : PairwiseIncomparable xs) :
    PairwiseIncomparable (xs.map (fun x => 2 * x)) := by
  induction xs with
  | nil =>
      simp [PairwiseIncomparable]
  | cons x xs ih =>
      simp only [PairwiseIncomparable, List.pairwise_cons] at hxs ⊢
      constructor
      · intro y hy
        obtain ⟨z, hz, rfl⟩ := List.mem_map.mp hy
        constructor
        · exact putnam_2005_a1_double_not_dvd x z (hxs.1 z hz).1
        · exact putnam_2005_a1_double_not_dvd z x (hxs.1 z hz).2
      · exact ih hxs.2

theorem putnam_2005_a1_even_construction
    (n : ℕ) (xs : List ℕ)
    (hxs : IsRepresentation n xs) :
    IsRepresentation (2 * n) (xs.map (fun x => 2 * x)) := by
  rcases hxs with ⟨hsum, hne, hform, hpair⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [putnam_2005_a1_sum_double, hsum]
  · intro he
    apply hne
    exact List.map_eq_nil_iff.mp he
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    exact putnam_2005_a1_double_power23 y (hform y hy)
  · exact putnam_2005_a1_double_pairwise xs hpair

theorem putnam_2005_a1_three_power_odd (k : ℕ) :
    Odd (3 ^ k) := by
  induction k with
  | zero =>
      norm_num
  | succ k ih =>
      simpa [pow_succ] using ih.mul (by norm_num : Odd 3)

theorem putnam_2005_a1_even_not_dvd_odd
    (t p : ℕ) (ht : Even t) (hp : Odd p) :
    ¬ t ∣ p := by
  intro hdiv
  obtain ⟨q, hq⟩ := hdiv
  rcases ht with ⟨u, hu⟩
  rcases hp with ⟨v, hv⟩
  rw [hu, hv] at hq
  have heq : 2 * v + 1 = 2 * (u * q) := by
    nlinarith [hq]
  omega

theorem putnam_2005_a1_three_power_not_dvd
    (k t : ℕ)
    (htpos : 0 < t)
    (hteven : Even t)
    (hbound : t < 2 * 3 ^ k) :
    ¬ 3 ^ k ∣ t := by
  intro hdiv
  obtain ⟨q, hq⟩ := hdiv
  have hp : 0 < 3 ^ k := by positivity
  have hqpos : 0 < q := by
    by_contra h
    have hqzero : q = 0 := by omega
    rw [hqzero] at hq
    simp at hq
    omega
  have hqsmall : q < 2 := by
    by_contra h
    have hqge : 2 ≤ q := by omega
    have hmul := Nat.mul_le_mul_left (3 ^ k) hqge
    nlinarith
  have hqone : q = 1 := by omega
  rw [hqone] at hq
  rcases hteven with ⟨u, hu⟩
  have hpOdd := putnam_2005_a1_three_power_odd k
  rcases hpOdd with ⟨v, hv⟩
  rw [hu, hv] at hq
  omega

theorem putnam_2005_a1_pairwise_append
    (xs : List ℕ) (p : ℕ)
    (hxs : PairwiseIncomparable xs)
    (hcross : ∀ x ∈ xs, ¬ x ∣ p ∧ ¬ p ∣ x) :
    PairwiseIncomparable (xs ++ [p]) := by
  revert hxs hcross
  induction xs with
  | nil =>
      intro hxs hcross
      simp [PairwiseIncomparable]
  | cons x xs ih =>
      intro hxs hcross
      simp only [PairwiseIncomparable, List.pairwise_cons] at hxs ⊢
      constructor
      · intro y hy
        rcases List.mem_append.mp hy with hy | hy
        · exact hxs.1 y hy
        · have hy' : y = p := List.mem_singleton.mp hy
          subst y
          exact hcross x (by simp)
      · apply ih hxs.2
        intro y hy
        exact hcross y (by simp [hy])

theorem putnam_2005_a1_append_three_power
    (m k : ℕ) (xs : List ℕ)
    (hrep : IsRepresentation m xs)
    (heven : ∀ t ∈ xs, Even t)
    (hbound : ∀ t ∈ xs, t < 2 * 3 ^ k) :
    IsRepresentation (m + 3 ^ k) (xs ++ [3 ^ k]) := by
  rcases hrep with ⟨hsum, hne, hform, hpair⟩
  have hcross : ∀ t ∈ xs, ¬ t ∣ 3 ^ k ∧ ¬ 3 ^ k ∣ t := by
    intro t ht
    constructor
    · exact putnam_2005_a1_even_not_dvd_odd t (3 ^ k)
        (heven t ht) (putnam_2005_a1_three_power_odd k)
    · exact putnam_2005_a1_three_power_not_dvd k t
        (putnam_2005_a1_power23_positive t (hform t ht))
        (heven t ht) (hbound t ht)
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [List.sum_append, hsum]
  · intro h
    have hlen : (xs ++ [3 ^ k]).length = 0 := by
      rw [h]
      rfl
    simp only [List.length_append, List.length_singleton] at hlen
    omega
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hform x hx
    · have hx' : x = 3 ^ k := List.mem_singleton.mp hx
      subst x
      exact ⟨0, k, by simp⟩
  · exact putnam_2005_a1_pairwise_append xs (3 ^ k) hpair hcross

theorem putnam_2005_a1_mem_le_sum
    (xs : List ℕ) (x : ℕ) (hx : x ∈ xs) :
    x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
      simp only [List.mem_cons] at hx
      simp only [List.sum_cons]
      rcases hx with rfl | hx
      · omega
      · have hle := ih hx
        omega

theorem putnam_2005_a1_odd_construction
    (q k : ℕ) (ys : List ℕ)
    (hrep : IsRepresentation q ys)
    (hq : q < 3 ^ k) :
    IsRepresentation
      (2 * q + 3 ^ k)
      ((ys.map (fun x => 2 * x)) ++ [3 ^ k]) := by
  have hdouble :=
    putnam_2005_a1_even_construction q ys hrep
  have hsum : ys.sum = q := hrep.1
  have heven : ∀ t ∈ ys.map (fun x => 2 * x), Even t := by
    intro t ht
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp ht
    exact ⟨y, by omega⟩
  have hbound :
      ∀ t ∈ ys.map (fun x => 2 * x), t < 2 * 3 ^ k := by
    intro t ht
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp ht
    have hyle := putnam_2005_a1_mem_le_sum ys y hy
    rw [hsum] at hyle
    omega
  have happended :=
    putnam_2005_a1_append_three_power
      (2 * q) k
      (ys.map (fun x => 2 * x))
      hdouble heven hbound
  simpa [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using happended

theorem putnam_2005_a1_exists_power_three_gt (n : ℕ) :
    ∃ k : ℕ, n < 3 ^ k := by
  induction n with
  | zero =>
      exact ⟨1, by norm_num⟩
  | succ n ih =>
      obtain ⟨k, hk⟩ := ih
      refine ⟨k + 1, ?_⟩
      have hp : 0 < 3 ^ k := by positivity
      simp [pow_succ]
      omega

theorem putnam_2005_a1_power_three_interval
    (n : ℕ) (hn : 3 ≤ n) :
    ∃ k : ℕ, 3 ^ k ≤ n ∧ n < 3 * 3 ^ k := by
  have helper : ∀ j, n < 3 ^ j →
      ∃ k, 3 ^ k ≤ n ∧ n < 3 * 3 ^ k := by
    intro j
    induction j with
    | zero =>
        intro hj
        norm_num at hj
        omega
    | succ j ih =>
        intro hj
        by_cases h : 3 ^ j ≤ n
        · refine ⟨j, h, ?_⟩
          have hup : n < 3 * 3 ^ j := by
            simpa [pow_succ, Nat.mul_comm] using hj
          exact hup
        · have hsmall : n < 3 ^ j := by omega
          exact ih hsmall
  obtain ⟨j, hj⟩ := putnam_2005_a1_exists_power_three_gt n
  exact helper j hj

theorem putnam_2005_a1_exists_representation :
    ∀ n : ℕ, 0 < n → ∃ xs : List ℕ, IsRepresentation n xs := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
      intro hn
      by_cases heven : Even n
      · rcases heven with ⟨m, hm⟩
        have hmpos : 0 < m := by omega
        have hmlt : m < n := by omega
        obtain ⟨xs, hxs⟩ := ih m hmlt hmpos
        refine ⟨xs.map (fun x => 2 * x), ?_⟩
        simpa [hm, two_mul] using
          putnam_2005_a1_even_construction m xs hxs
      · by_cases hn1 : n = 1
        · subst n
          refine ⟨[1], ?_⟩
          refine ⟨by simp, by simp, ?_, ?_⟩
          · intro x hx
            simp only [List.mem_singleton] at hx
            subst x
            exact putnam_2005_a1_one_is_power23
          · simp [PairwiseIncomparable]
        · have hn3 : 3 ≤ n := by
            by_contra hlt
            have hcases : n = 1 ∨ n = 2 := by omega
            rcases hcases with h1 | h2
            · exact (hn1 h1).elim
            · apply heven
              exact ⟨1, by omega⟩
          obtain ⟨k, hpk, hupper⟩ :=
            putnam_2005_a1_power_three_interval n hn3
          have hpOdd := putnam_2005_a1_three_power_odd k
          have hnOdd : Odd n := (Nat.not_even_iff_odd).mp heven
          rcases hnOdd with ⟨a, ha⟩
          rcases hpOdd with ⟨b, hb⟩
          have hba : b ≤ a := by omega
          let q : ℕ := a - b
          have hdecomp : n = 2 * q + 3 ^ k := by
            dsimp [q]
            rw [ha, hb]
            omega
          by_cases hqzero : q = 0
          · have hn_eq_p : n = 3 ^ k := by
              rw [hdecomp, hqzero]
              omega
            refine ⟨[3 ^ k], ?_⟩
            refine ⟨?_, by simp, ?_, ?_⟩
            · simp [hn_eq_p]
            · intro x hx
              simp only [List.mem_singleton] at hx
              subst x
              exact ⟨0, k, by simp⟩
            · simp [PairwiseIncomparable]
          · have hqpos : 0 < q := by omega
            have hq_lt : q < n := by
              rw [hdecomp]
              omega
            have hq_lt_p : q < 3 ^ k := by
              rw [hdecomp] at hupper
              omega
            obtain ⟨ys, hys⟩ := ih q hq_lt hqpos
            refine ⟨(ys.map (fun x => 2 * x)) ++ [3 ^ k], ?_⟩
            simpa [hdecomp, Nat.add_assoc, Nat.add_left_comm,
              Nat.add_comm] using
              putnam_2005_a1_odd_construction q k ys hys hq_lt_p

#print axioms putnam_2005_a1_exists_representation