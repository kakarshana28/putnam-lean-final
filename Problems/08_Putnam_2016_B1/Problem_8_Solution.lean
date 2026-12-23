/-
Problem: Putnam 2016 B1. For x_0=1 and
x_(n+1)=log(exp(x_n)-x_n), prove that the series of terms converges to e-1.

Formal statement: the recursive sequence is real-valued, and the final theorem
uses `HasSum` to assert convergence of the natural-indexed series to exp(1)-1.

Proof idea: Prove positivity and monotone convergence to zero, establish
x_n = exp(x_n)-exp(x_(n+1)), telescope finite sums, and take the limit.
Formalization focus: justify the logarithm/exponential domains, prove the sequence
limit, and convert the finite partial-sum limit into `HasSum`.
-/


import Mathlib

-- Stage 1: Define the recursive sequence
noncomputable def putnam_2016_b1_seq : ℕ → ℝ
  | 0 => 1
  | n + 1 =>
      Real.log
        (Real.exp (putnam_2016_b1_seq n) -
          putnam_2016_b1_seq n)

-- Stage 1: Prove the initial value
theorem putnam_2016_b1_initial :
    putnam_2016_b1_seq 0 = 1 := by
  rfl

-- Stage 1: Prove the recurrence relation
theorem putnam_2016_b1_recurrence (n : ℕ) :
    putnam_2016_b1_seq (n + 1) =
      Real.log
        (Real.exp (putnam_2016_b1_seq n) -
          putnam_2016_b1_seq n) := by
  rfl

-- Stage 2: Prove that every term is positive
theorem putnam_2016_b1_positive (n : ℕ) :
    0 < putnam_2016_b1_seq n := by
  induction n with
  | zero =>
      norm_num [putnam_2016_b1_seq]
  | succ n ih =>
      rw [putnam_2016_b1_recurrence]
      apply Real.log_pos
      have h := Real.add_one_lt_exp (ne_of_gt ih)
      linarith

-- Stage 3: Prove that the sequence is strictly decreasing
theorem putnam_2016_b1_decreasing (n : ℕ) :
    putnam_2016_b1_seq (n + 1) <
      putnam_2016_b1_seq n := by
  rw [putnam_2016_b1_recurrence]
  have hx := putnam_2016_b1_positive n
  have he := Real.add_one_lt_exp (ne_of_gt hx)
  have harg :
      0 < Real.exp (putnam_2016_b1_seq n) -
        putnam_2016_b1_seq n := by
    linarith
  have hlt :
      Real.exp (putnam_2016_b1_seq n) -
        putnam_2016_b1_seq n <
      Real.exp (putnam_2016_b1_seq n) := by
    linarith
  have hlog := Real.log_lt_log harg hlt
  rw [Real.log_exp] at hlog
  exact hlog

-- Stage 4: Prove that the sequence is bounded below by zero
theorem putnam_2016_b1_bounded_below (n : ℕ) :
    0 ≤ putnam_2016_b1_seq n := by
  exact le_of_lt (putnam_2016_b1_positive n)

-- Stage 4: Prove that the sequence is antitone
theorem putnam_2016_b1_antitone :
    Antitone putnam_2016_b1_seq := by
  apply antitone_nat_of_succ_le
  intro n
  exact le_of_lt (putnam_2016_b1_decreasing n)

-- Stage 5: Prove that the sequence converges
theorem putnam_2016_b1_converges :
    ∃ L : ℝ,
      Filter.Tendsto putnam_2016_b1_seq Filter.atTop (nhds L) := by
  have h_ant : AntitoneOn putnam_2016_b1_seq (Set.Ici 0) := by
    intro a ha b hb hab
    exact putnam_2016_b1_antitone hab
  have h_bdd :
      BddBelow (putnam_2016_b1_seq '' Set.Ici 0) := by
    refine ⟨0, ?_⟩
    rintro y ⟨n, hn, rfl⟩
    exact putnam_2016_b1_bounded_below n
  refine ⟨sInf (putnam_2016_b1_seq '' Set.Ici 0), ?_⟩
  exact Real.tendsto_atTop_csInf_of_antitoneOn_bddBelow_nat_Ici
    h_ant h_bdd

-- Stage 6: Prove that the limit must be zero
theorem putnam_2016_b1_limit_zero (L : ℝ)
    (hL : Filter.Tendsto putnam_2016_b1_seq
      Filter.atTop (nhds L)) : L = 0 := by
  have hshift :
      Filter.Tendsto
        (fun n => putnam_2016_b1_seq (n + 1))
        Filter.atTop (nhds L) := by
    exact hL.comp (Filter.tendsto_add_atTop_nat 1)
  have hexp := hL.rexp
  have hexp_shift := hshift.rexp
  have hrec (n : ℕ) :
      Real.exp (putnam_2016_b1_seq (n + 1)) =
        Real.exp (putnam_2016_b1_seq n) -
          putnam_2016_b1_seq n := by
    rw [putnam_2016_b1_recurrence]
    apply Real.exp_log
    have hx := putnam_2016_b1_positive n
    have he := Real.add_one_lt_exp (ne_of_gt hx)
    linarith
  have hrec_limit :
      Filter.Tendsto
        (fun n => Real.exp (putnam_2016_b1_seq n) -
          putnam_2016_b1_seq n)
        Filter.atTop (nhds (Real.exp L)) := by
    have h := hexp_shift.congr'
      (Filter.Eventually.of_forall hrec)
    exact h
  have hsub := hexp.sub hL
  have heq := tendsto_nhds_unique hrec_limit hsub
  linarith

-- Stage 7: Prove the telescoping identity
theorem putnam_2016_b1_telescoping_identity (n : ℕ) :
    putnam_2016_b1_seq n =
      Real.exp (putnam_2016_b1_seq n) -
        Real.exp (putnam_2016_b1_seq (n + 1)) := by
  rw [putnam_2016_b1_recurrence]
  have hx := putnam_2016_b1_positive n
  have he := Real.add_one_lt_exp (ne_of_gt hx)
  have harg :
      0 < Real.exp (putnam_2016_b1_seq n) -
        putnam_2016_b1_seq n := by
    linarith
  have h := Real.exp_log harg
  linarith

-- Stage 8: Prove the finite telescoping sum
theorem putnam_2016_b1_finite_sum (N : ℕ) :
    (∑ n ∈ Finset.range (N + 1),
      putnam_2016_b1_seq n) =
      Real.exp (putnam_2016_b1_seq 0) -
        Real.exp (putnam_2016_b1_seq (N + 1)) := by
  induction N with
  | zero =>
      calc
        (∑ n ∈ Finset.range (0 + 1),
          putnam_2016_b1_seq n) =
            putnam_2016_b1_seq 0 := by simp
        _ = Real.exp (putnam_2016_b1_seq 0) -
            Real.exp (putnam_2016_b1_seq (0 + 1)) :=
          putnam_2016_b1_telescoping_identity 0
  | succ N ih =>
      calc
        (∑ n ∈ Finset.range (N + 1 + 1),
          putnam_2016_b1_seq n) =
            (∑ n ∈ Finset.range (N + 1),
              putnam_2016_b1_seq n) +
              putnam_2016_b1_seq (N + 1) := by
                rw [Finset.sum_range_succ]
        _ = (Real.exp (putnam_2016_b1_seq 0) -
              Real.exp (putnam_2016_b1_seq (N + 1))) +
              putnam_2016_b1_seq (N + 1) := by
                rw [ih]
        _ = Real.exp (putnam_2016_b1_seq 0) -
              Real.exp (putnam_2016_b1_seq (N + 2)) := by
                have htel :=
                  putnam_2016_b1_telescoping_identity (N + 1)
                linarith

-- Stage 9: Define the finite partial sums
noncomputable def putnam_2016_b1_partial_sum (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.range (N + 1), putnam_2016_b1_seq n

-- Stage 9: Prove that the partial sums converge to e - 1
theorem putnam_2016_b1_partial_sum_limit :
    Filter.Tendsto putnam_2016_b1_partial_sum
      Filter.atTop (nhds (Real.exp 1 - 1)) := by
  obtain ⟨L, hL⟩ := putnam_2016_b1_converges
  have hzero : L = 0 :=
    putnam_2016_b1_limit_zero L hL

  have hshift0 :
      Filter.Tendsto
        (putnam_2016_b1_seq ∘ fun N => N + 1)
        Filter.atTop (nhds 0) := by
    rw [← hzero]
    exact hL.comp (Filter.tendsto_add_atTop_nat 1)

  have hshift :
      Filter.Tendsto
        (fun N => putnam_2016_b1_seq (N + 1))
        Filter.atTop (nhds 0) := by
    simpa only [Function.comp_def] using hshift0

  have hexp := hshift.rexp

  have hlimit :
      Filter.Tendsto
        (fun N => Real.exp (putnam_2016_b1_seq (N + 1)))
        Filter.atTop (nhds 1) := by
    simpa using hexp

  have hsum :
      Filter.Tendsto
        (fun N => Real.exp (putnam_2016_b1_seq 0) -
          Real.exp (putnam_2016_b1_seq (N + 1)))
        Filter.atTop
        (nhds (Real.exp (putnam_2016_b1_seq 0) - 1)) := by
    exact tendsto_const_nhds.sub hlimit

  have hpartial :
      ∀ N, putnam_2016_b1_partial_sum N =
        Real.exp (putnam_2016_b1_seq 0) -
          Real.exp (putnam_2016_b1_seq (N + 1)) := by
    intro N
    exact putnam_2016_b1_finite_sum N

  have hfinal := hsum.congr'
    (Filter.Eventually.of_forall fun N => (hpartial N).symm)

  simpa [putnam_2016_b1_initial] using hfinal

-- Stage 10: Prove that the predecessor function tends to infinity
theorem putnam_2016_b1_pred_tendsto :
    Filter.Tendsto (fun n : ℕ => n - 1)
      Filter.atTop Filter.atTop := by
  apply Filter.tendsto_atTop.2
  intro b
  filter_upwards [Filter.eventually_atTop.2
    ⟨b + 1, by
      intro n hn
      exact Nat.le_sub_one_of_lt
        (lt_of_lt_of_le (Nat.lt_succ_self b) hn)⟩] with n hn
  exact hn

-- Stage 10: Prove convergence of the standard range sums
theorem putnam_2016_b1_range_sum_limit :
    Filter.Tendsto
      (fun n => ∑ i ∈ Finset.range n, putnam_2016_b1_seq i)
      Filter.atTop (nhds (Real.exp 1 - 1)) := by
  have hcomp :=
    putnam_2016_b1_partial_sum_limit.comp
      putnam_2016_b1_pred_tendsto

  have heq :
      ∀ᶠ n : ℕ in Filter.atTop,
        putnam_2016_b1_partial_sum (n - 1) =
          ∑ i ∈ Finset.range n, putnam_2016_b1_seq i := by
    filter_upwards [Filter.eventually_atTop.2
      ⟨1, by
        intro n hn
        exact hn⟩] with n hn
    simp only [putnam_2016_b1_partial_sum]
    rw [Nat.sub_add_cancel hn]

  exact hcomp.congr' heq

-- Stage 10: Prove the infinite series equals e - 1
theorem putnam_2016_b1_final :
    HasSum putnam_2016_b1_seq (Real.exp 1 - 1) := by
  apply (hasSum_iff_tendsto_nat_of_nonneg
    (fun n => (putnam_2016_b1_positive n).le)
    (Real.exp 1 - 1)).2
  exact putnam_2016_b1_range_sum_limit

-- Final axiom check
#print axioms putnam_2016_b1_final
