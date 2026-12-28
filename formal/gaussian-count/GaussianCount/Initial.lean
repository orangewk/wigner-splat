module

public import Mathlib.Algebra.Polynomial.HasseDeriv
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.ODE.Gronwall
public import Mathlib.LinearAlgebra.Lagrange

/-!
# Initial values

A bound for the coefficients of a polynomial by its values at `N` equidistant points of `[0, 1]`, and a bound
for the initial values of a solution of a system `a_i' = (i + 1) a_{i+1} + b_i a_i` with small `b_i` by the
maximum of its first component.
-/

@[expose] public section

open Polynomial Set

namespace GaussianCount

lemma norm_coeff_prod_X_sub_C_le {ι : Type*} (s : Finset ι) (v : ι → ℂ) (hv : ∀ i ∈ s, ‖v i‖ ≤ 1) :
    ∀ k : ℕ, ‖(∏ i ∈ s, (X - C (v i))).coeff k‖ ≤ 2 ^ s.card := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro k
    rw [Finset.prod_empty, coeff_one, Finset.card_empty, pow_zero]
    split_ifs <;> simp
  | insert a s ha ih =>
    intro k
    have ih' := ih fun i hi => hv i (Finset.mem_insert_of_mem hi)
    have hva := hv a (Finset.mem_insert_self a s)
    rw [Finset.prod_insert ha, Finset.card_insert_of_notMem ha, sub_mul, coeff_sub, coeff_C_mul, pow_succ, mul_two]
    refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
    · cases k with
      | zero => rw [coeff_X_mul_zero, norm_zero]; positivity
      | succ k => rw [coeff_X_mul]; exact ih' k
    · rw [norm_mul]
      calc ‖v a‖ * ‖(∏ i ∈ s, (X - C (v i))).coeff k‖ ≤ 1 * 2 ^ s.card :=
            mul_le_mul hva (ih' k) (norm_nonneg _) zero_le_one
        _ = _ := one_mul _

/-- The coefficients of a polynomial of degree less than `N` are bounded by its values at `j / N`. -/
lemma norm_coeff_le_of_nodes {N : ℕ} (hN : 0 < N) {p : ℂ[X]} (hp : p.degree < N) {m : ℝ}
    (hm : ∀ j < N, ‖p.eval ((j : ℂ) / N)‖ ≤ m) (k : ℕ) : ‖p.coeff k‖ ≤ (2 * N) ^ N * m := by
  classical
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  have hNc : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN.ne'
  have hm0 : 0 ≤ m := (norm_nonneg _).trans (hm 0 hN)
  set v : ℕ → ℂ := fun j => (j : ℂ) / N with hv
  have hinj : Set.InjOn v (Finset.range N) := fun i _ j _ h => by
    have h' : (i : ℂ) / N = (j : ℂ) / N := h
    rw [div_left_inj' hNc] at h'
    exact_mod_cast h'
  have hpe := Lagrange.eq_interpolate (s := Finset.range N) (v := v) (f := p) hinj (by simpa using hp)
  have hb : ∀ i ∈ Finset.range N, ‖(Lagrange.basis (Finset.range N) v i).coeff k‖ ≤ (2 * N) ^ (N - 1) := by
    intro i hi
    have hc : ((Finset.range N).erase i).card = N - 1 := by rw [Finset.card_erase_of_mem hi, Finset.card_range]
    have he : Lagrange.basis (Finset.range N) v i =
        C (∏ j ∈ (Finset.range N).erase i, (v i - v j)⁻¹) * ∏ j ∈ (Finset.range N).erase i, (X - C (v j)) := by
      rw [Lagrange.basis, map_prod, ← Finset.prod_mul_distrib]
      rfl
    rw [he, coeff_C_mul, norm_mul, mul_comm (2 : ℝ), mul_pow]
    refine mul_le_mul ?_ ?_ (norm_nonneg _) (by positivity)
    · rw [norm_prod, ← hc, ← Finset.prod_const]
      refine Finset.prod_le_prod₀ (fun j _ => norm_nonneg _) fun j hj => ?_
      have hij : (i : ℤ) - j ≠ 0 := by
        have := (Finset.mem_erase.1 hj).1
        omega
      have h1 : (1 : ℝ) ≤ ‖(i : ℂ) - j‖ := by
        have h2 : (1 : ℤ) ≤ |(i : ℤ) - j| := Int.one_le_abs hij
        have h3 : ‖(i : ℂ) - j‖ = ((|(i : ℤ) - j| : ℤ) : ℝ) := by
          rw [show (i : ℂ) - j = (((i : ℤ) - j : ℤ) : ℂ) by push_cast; ring, Complex.norm_intCast, Int.cast_abs]
        rw [h3]; exact_mod_cast h2
      rw [hv]
      simp only
      rw [← sub_div, inv_div, norm_div, Complex.norm_natCast]
      exact div_le_self hN'.le h1
    · refine (norm_coeff_prod_X_sub_C_le _ v (fun j hj => ?_) k).trans (by rw [hc])
      have hj' : j < N := Finset.mem_range.1 (Finset.mem_of_mem_erase hj)
      rw [hv]
      simp only [norm_div, Complex.norm_natCast]
      exact (div_le_one hN').2 (by exact_mod_cast hj'.le)
  rw [hpe, Lagrange.interpolate_apply, finsetSum_coeff]
  calc ‖∑ i ∈ Finset.range N, (C (p.eval (v i)) * Lagrange.basis (Finset.range N) v i).coeff k‖
      ≤ ∑ i ∈ Finset.range N, m * (2 * N) ^ (N - 1) := by
        refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
        rw [coeff_C_mul, norm_mul]
        exact mul_le_mul (hm i (Finset.mem_range.1 hi)) (hb i hi) (norm_nonneg _) hm0
    _ = N * (2 * N) ^ (N - 1) * m := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
    _ ≤ (2 * N) ^ N * m := by
        refine mul_le_mul_of_nonneg_right ?_ hm0
        conv_rhs => rw [← Nat.sub_add_cancel hN, pow_succ, mul_comm]
        rw [Nat.sub_add_cancel hN]
        gcongr
        linarith

lemma derivative_hasseDeriv (p : ℂ[X]) (i : ℕ) :
    derivative (hasseDeriv i p) = C ((i : ℂ) + 1) * hasseDeriv (i + 1) p := by
  have h := congrArg (fun L => L p) (hasseDeriv_comp (R := ℂ) 1 i)
  simp only [LinearMap.comp_apply, hasseDeriv_one', Nat.choose_one_right] at h
  rw [h, add_comm 1 i, C_add, C_1, LinearMap.smul_apply, nsmul_eq_mul]
  simp

/-- The first component of a solution of `a_i' = (i + 1) a_{i+1} + b_i a_i` with small `b_i` controls the initial
values of all components. -/
theorem initial_values {N : ℕ} (hN : 0 < N) {a b : ℕ → ℝ → ℂ} {η m : ℝ}
    (ha : ∀ i < N, ∀ s ∈ Icc (0 : ℝ) 1, HasDerivAt (a i) (((i : ℂ) + 1) * a (i + 1) s + b i s * a i s) s)
    (haN : ∀ s ∈ Icc (0 : ℝ) 1, a N s = 0) (hb : ∀ i < N, ∀ s ∈ Icc (0 : ℝ) 1, ‖b i s‖ ≤ η)
    (hη : 2 * (2 * N : ℝ) ^ N * η * Real.exp (2 * N + 1) ≤ 1) (hm : ∀ s ∈ Icc (0 : ℝ) 1, ‖a 0 s‖ ≤ m) :
    ∀ i < N, ‖a i 0‖ ≤ 2 * (2 * N : ℝ) ^ N * m := by
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hη0 : 0 ≤ η := (norm_nonneg _).trans (hb 0 hN 0 h0)
  have hK1 : (1 : ℝ) ≤ (2 * N : ℝ) ^ N := one_le_pow₀ (by linarith)
  have he1 : (1 : ℝ) ≤ Real.exp (2 * N + 1) := Real.one_le_exp (by positivity)
  have hη1 : η ≤ 1 := by
    have h1 : η * 1 ≤ η * (2 * (2 * N : ℝ) ^ N * Real.exp (2 * N + 1)) :=
      mul_le_mul_of_nonneg_left (by nlinarith) hη0
    linarith
  set A : ℝ → Fin N → ℂ := fun s i => a i s with hA
  set A0 : ℝ := ‖A 0‖ with hA0
  -- the right-hand side of the system
  have hstep : ∀ (w : ℕ → ℂ), w N = 0 → ∀ i : Fin N, ‖((i : ℂ) + 1) * w (i + 1)‖ ≤ N * ‖fun j : Fin N => w j‖ := by
    intro w hw i
    rcases Nat.lt_or_ge (i + 1) N with hi | hi
    · rw [norm_mul]
      refine mul_le_mul ?_ (norm_le_pi_norm (fun j : Fin N => w j) ⟨i + 1, hi⟩) (norm_nonneg _) (by positivity)
      rw [show ((i : ℕ) : ℂ) + 1 = ((i + 1 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
      exact_mod_cast hi.le
    · have : (i : ℕ) + 1 = N := le_antisymm i.2 hi
      rw [this, hw, mul_zero, norm_zero]
      positivity
  -- growth of the solution
  have hgrow : ∀ s ∈ Icc (0 : ℝ) 1, ‖A s‖ ≤ A0 * Real.exp (N + 1) := by
    intro s hs
    have h := norm_le_gronwallBound_of_norm_deriv_right_le (f := A)
      (f' := fun s i => ((i : ℕ) + 1 : ℂ) * a (i + 1) s + b i s * a i s) (δ := A0) (K := N + 1) (ε := 0) (a := 0) (b := 1)
      (fun s hs => (hasDerivAt_pi.2 fun i : Fin N => ha i i.2 s hs).continuousAt.continuousWithinAt)
      (fun s hs => (hasDerivAt_pi.2 fun i : Fin N => ha i i.2 s ⟨hs.1, hs.2.le⟩).hasDerivWithinAt) le_rfl ?_ s hs
    · rw [gronwallBound_ε0, sub_zero] at h
      refine h.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (norm_nonneg _))
      nlinarith [hs.2]
    · intro s hs
      have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
      rw [add_zero, pi_norm_le_iff_of_nonneg (by positivity)]
      intro i
      refine (norm_add_le _ _).trans ?_
      have h1 := hstep (fun j => a j s) (haN s hs') i
      have h2 : ‖b i s * a i s‖ ≤ 1 * ‖A s‖ := by
        rw [norm_mul]
        exact mul_le_mul ((hb i i.2 s hs').trans hη1) (norm_le_pi_norm (A s) i) (norm_nonneg _) zero_le_one
      calc _ ≤ N * ‖A s‖ + 1 * ‖A s‖ := add_le_add h1 h2
        _ = _ := by ring
  -- the solution without the terms `b_i a_i`
  set p : ℂ[X] := ∑ i ∈ Finset.range N, C (a i 0) * X ^ i with hp
  have hpc : ∀ i < N, p.coeff i = a i 0 := by
    intro i hi
    rw [hp, finsetSum_coeff, Finset.sum_eq_single i]
    · simp
    · intro j _ hj
      rw [coeff_C_mul, coeff_X_pow, ite_eq_right (Ne.symm hj), mul_zero]
    · intro h
      exact absurd (Finset.mem_range.2 hi) h
  have hpd : p.degree < N := by
    rw [hp]
    refine (degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff (WithBot.bot_lt_coe N)).2 fun i hi => ?_)
    exact (degree_C_mul_X_pow_le _ _).trans_lt (WithBot.coe_lt_coe.2 (Finset.mem_range.1 hi))
  have hpN : hasseDeriv N p = 0 := by
    rcases eq_or_ne p 0 with h | h
    · rw [h, map_zero]
    · exact hasseDeriv_eq_zero_of_lt_natDegree _ _ ((natDegree_lt_iff_degree_lt h).2 hpd)
  set q : ℕ → ℝ → ℂ := fun i s => (hasseDeriv i p).eval (s : ℂ) with hq
  have hqd : ∀ i s, HasDerivAt (q i) (((i : ℂ) + 1) * q (i + 1) s) s := by
    intro i s
    have h := ((hasseDeriv i p).hasDerivAt (s : ℂ)).comp_ofReal
    rwa [derivative_hasseDeriv, eval_mul, eval_C] at h
  set ε : ℝ := η * (A0 * Real.exp (N + 1)) with hε
  have hε0 : 0 ≤ ε := by positivity
  have hdiff : ∀ s ∈ Icc (0 : ℝ) 1, ‖a 0 s - p.eval (s : ℂ)‖ ≤ η * A0 * Real.exp (2 * N + 1) := by
    intro s hs
    have h := norm_le_gronwallBound_of_norm_deriv_right_le (f := fun s (i : Fin N) => a i s - q i s)
      (f' := fun s i => (((i : ℕ) + 1 : ℂ) * a (i + 1) s + b i s * a i s) - ((i : ℕ) + 1 : ℂ) * q (i + 1) s)
      (δ := 0) (K := N) (ε := ε) (a := 0) (b := 1)
      (fun s hs => (hasDerivAt_pi.2 fun i : Fin N => (ha i i.2 s hs).sub (hqd i s)).continuousAt.continuousWithinAt)
      (fun s hs => (hasDerivAt_pi.2 fun i : Fin N => (ha i i.2 s ⟨hs.1, hs.2.le⟩).sub (hqd i s)).hasDerivWithinAt) ?_ ?_ s hs
    · have h1 := (norm_le_pi_norm (fun i : Fin N => a i s - q i s) ⟨0, hN⟩).trans h
      simp only [hq, hasseDeriv_zero'] at h1
      refine h1.trans ?_
      rw [gronwallBound_of_K_ne_0 (by positivity), sub_zero]
      simp only [zero_mul, zero_add]
      have h2 : Real.exp (N * s) - 1 ≤ Real.exp N := by
        have := Real.exp_le_exp.2 (show (N : ℝ) * s ≤ N by nlinarith [hs.2])
        linarith
      calc ε / N * (Real.exp (N * s) - 1) ≤ ε / 1 * Real.exp N := by
            refine mul_le_mul (div_le_div_of_nonneg_left hε0 one_pos hN1) h2 ?_ (by positivity)
            linarith [Real.one_le_exp (show 0 ≤ (N : ℝ) * s by have := hs.1; positivity)]
        _ = η * A0 * Real.exp (2 * N + 1) := by
            rw [hε, div_one, show (2 * N + 1 : ℝ) = (N + 1) + N by ring, Real.exp_add (N + 1 : ℝ)]
            ring
    · refine (pi_norm_le_iff_of_nonneg le_rfl).2 fun i => ?_
      have : q i 0 = a i 0 := by
        rw [← hpc i i.2, hq]
        simp only [Complex.ofReal_zero, ← coeff_zero_eq_eval_zero, hasseDeriv_coeff, zero_add, Nat.choose_self,
          Nat.cast_one, one_mul]
      simp [this]
    · intro s hs
      have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
      rw [pi_norm_le_iff_of_nonneg (by positivity)]
      intro i
      have h1 := hstep (fun j => a j s - q j s) (by simp only [haN s hs', hq, hpN, eval_zero, sub_zero]) i
      have h2 : ‖b i s * a i s‖ ≤ ε := by
        rw [norm_mul]
        exact mul_le_mul (hb i i.2 s hs') ((norm_le_pi_norm (A s) i).trans (hgrow s hs')) (norm_nonneg _) hη0
      calc _ = ‖((i : ℕ) + 1 : ℂ) * (a (i + 1) s - q (i + 1) s) + b i s * a i s‖ := by congr 1; ring
        _ ≤ _ := (norm_add_le _ _).trans (add_le_add h1 h2)
  have hA0' : A0 ≤ (2 * N : ℝ) ^ N * (m + η * A0 * Real.exp (2 * N + 1)) := by
    have hm0 : 0 ≤ m := (norm_nonneg _).trans (hm 0 h0)
    rw [hA0, pi_norm_le_iff_of_nonneg (by positivity)]
    intro i
    change ‖a i 0‖ ≤ _
    rw [← hpc i i.2]
    refine norm_coeff_le_of_nodes hN hpd (fun j hj => ?_) i
    have hjs : (j : ℝ) / N ∈ Icc (0 : ℝ) 1 :=
      ⟨by positivity, (div_le_one (by positivity)).2 (by exact_mod_cast hj.le)⟩
    have h1 := hdiff _ hjs
    have h2 := hm _ hjs
    rw [show ((j : ℂ) / N) = (((j : ℝ) / N : ℝ) : ℂ) by push_cast; ring]
    calc _ = ‖a 0 ((j : ℝ) / N) - (a 0 ((j : ℝ) / N) - p.eval (((j : ℝ) / N : ℝ) : ℂ))‖ := by congr 1; ring
      _ ≤ _ := (norm_sub_le _ _).trans (add_le_add h2 h1)
  have hfin : A0 ≤ 2 * (2 * N : ℝ) ^ N * m := by
    have h1 : (2 * N : ℝ) ^ N * (η * A0 * Real.exp (2 * N + 1)) ≤ A0 / 2 := by
      have := mul_le_mul_of_nonneg_right hη (norm_nonneg (A 0))
      nlinarith
    nlinarith
  exact fun i hi => (norm_le_pi_norm (A 0) ⟨i, hi⟩).trans hfin

end GaussianCount
