module

public import Mathlib.Analysis.ODE.Gronwall
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.Data.Nat.Factorial.Basic

/-!
# Perturbation of the equation `y^(M) = 0`

Let `y 0, …, y M` satisfy `y l' = y (l+1) + ρ l * y l` and `y M = 0`.  If the `ρ l` are small on
`[0, 1]`, then `y 0 (1)` is close to `∑ l < M, y l (0) / l!`, the value for `ρ = 0`.
-/

@[expose] public section

open Set Finset
open scoped Nat

namespace GaussianLimits

/-- The solution for `ρ = 0` with the same initial values. -/
noncomputable def freeSol (M : ℕ) (a : ℕ → ℂ) (l : ℕ) (t : ℝ) : ℂ :=
  ∑ i ∈ range (M - l), a (l + i) * ((t : ℂ) ^ i / (i ! : ℂ))

lemma hasDerivAt_freeSol {M l : ℕ} (hl : l < M) (a : ℕ → ℂ) (t : ℝ) :
    HasDerivAt (freeSol M a l) (freeSol M a (l + 1) t) t := by
  have hM : M - l = (M - (l + 1)) + 1 := by omega
  have h : HasDerivAt (freeSol M a l)
      (∑ i ∈ range (M - l), a (l + i) * (((i : ℂ) * (t : ℂ) ^ (i - 1)) / (i ! : ℂ))) t := by
    refine HasDerivAt.fun_sum fun i _ => ?_
    have h1 : HasDerivAt (fun z : ℂ => z ^ i) ((i : ℂ) * (t : ℂ) ^ (i - 1)) (t : ℂ) := hasDerivAt_pow i _
    exact (h1.comp_ofReal.div_const _).const_mul _
  have e : freeSol M a (l + 1) t =
      ∑ i ∈ range (M - l), a (l + i) * (((i : ℂ) * (t : ℂ) ^ (i - 1)) / (i ! : ℂ)) := ?_
  · rw [e]; exact h
  rw [hM, Finset.sum_range_succ']
  unfold freeSol
  simp only [Nat.cast_zero, zero_mul, zero_div, mul_zero, add_zero, Nat.add_sub_cancel]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h1 : ((i + 1)! : ℂ) = ((i : ℂ) + 1) * (i ! : ℂ) := by
    rw [Nat.factorial_succ]; push_cast; ring
  have h2 : (i : ℂ) + 1 ≠ 0 := Nat.cast_add_one_ne_zero i
  have h3 : (i ! : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero i)
  rw [h1, show l + 1 + i = l + (i + 1) by ring]
  push_cast
  field_simp

lemma freeSol_zero {M l : ℕ} (hl : l < M) (a : ℕ → ℂ) : freeSol M a l 0 = a l := by
  rw [freeSol, Finset.sum_eq_single 0]
  · simp
  · intro i _ hi
    simp [hi]
  · intro h
    exact absurd (Finset.mem_range.2 (by omega)) h

/-- **Perturbation estimate.** -/
theorem norm_sub_taylor_le {M : ℕ} {y ρ : ℕ → ℝ → ℂ} {K B : ℝ} (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hy : ∀ l < M, ∀ t, HasDerivAt (y l) (y (l + 1) t + ρ l t * y l t) t) (hM : ∀ t, y M t = 0)
    (hρ : ∀ l < M, ∀ t ∈ Icc (0 : ℝ) 1, ‖ρ l t‖ ≤ K) (h0 : ∀ l < M, ‖y l 0‖ ≤ B) :
    ‖y 0 1 - ∑ l ∈ range M, y l 0 * (1 / (l ! : ℂ))‖ ≤ K * B * Real.exp (2 + K) := by
  rcases Nat.eq_zero_or_pos M with rfl | hMpos
  · simp [hM]
    positivity
  -- the solution as a vector
  set Y : ℝ → Fin M → ℂ := fun t l => y l t with hY
  set Y' : ℝ → Fin M → ℂ := fun t l => y (l + 1) t + ρ l t * y l t with hY'
  have hYd : ∀ t, HasDerivAt Y (Y' t) t := fun t => hasDerivAt_pi.2 fun l => hy l l.2 t
  have hYc : Continuous Y := continuous_iff_continuousAt.2 fun t => (hYd t).continuousAt
  have hnext : ∀ (t : ℝ) (l : Fin M), ‖y (l + 1) t‖ ≤ ‖Y t‖ := by
    intro t l
    by_cases h : (l : ℕ) + 1 < M
    · exact norm_le_pi_norm (Y t) ⟨l + 1, h⟩
    · rw [show (l : ℕ) + 1 = M by omega, hM, norm_zero]
      exact norm_nonneg _
  have hY0 : ‖Y 0‖ ≤ B := (pi_norm_le_iff_of_nonneg hB).2 fun l => h0 l l.2
  -- first application of Gronwall's inequality
  have hY1 : ∀ t ∈ Icc (0 : ℝ) 1, ‖Y t‖ ≤ B * Real.exp (1 + K) := by
    intro t ht
    have h := norm_le_gronwallBound_of_norm_deriv_right_le (f := Y) (f' := Y') (δ := B) (K := 1 + K) (ε := 0)
      (a := 0) (b := 1) hYc.continuousOn (fun t _ => (hYd t).hasDerivWithinAt) hY0 (fun t ht => by
        rw [add_zero]
        refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun l => ?_
        refine (norm_add_le _ _).trans ?_
        rw [add_mul, one_mul, norm_mul]
        exact add_le_add (hnext t l) (mul_le_mul (hρ l l.2 t (Ico_subset_Icc_self ht))
          (norm_le_pi_norm (Y t) l) (norm_nonneg _) hK)) t ht
    rw [gronwallBound_ε0, sub_zero] at h
    refine h.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) hB)
    nlinarith [ht.1, ht.2]
  -- the difference to the free solution
  set Z : ℝ → Fin M → ℂ := fun t l => freeSol M (fun l => y l 0) l t with hZ
  set Z' : ℝ → Fin M → ℂ := fun t l => freeSol M (fun l => y l 0) (l + 1) t with hZ'
  have hZd : ∀ t, HasDerivAt Z (Z' t) t := fun t => hasDerivAt_pi.2 fun l => hasDerivAt_freeSol l.2 _ t
  have hD : ∀ t, HasDerivAt (fun t => Y t - Z t) (Y' t - Z' t) t := fun t => (hYd t).fun_sub (hZd t)
  have hDc : Continuous fun t => Y t - Z t := continuous_iff_continuousAt.2 fun t => (hD t).continuousAt
  have hD0 : ‖(fun t => Y t - Z t) 0‖ ≤ 0 := by
    have : Y 0 - Z 0 = 0 := by
      ext l
      simp [hY, hZ, freeSol_zero l.2]
    simp [this]
  have h := norm_le_gronwallBound_of_norm_deriv_right_le (f := fun t => Y t - Z t) (f' := fun t => Y' t - Z' t)
    (δ := 0) (K := 1) (ε := K * (B * Real.exp (1 + K))) (a := 0) (b := 1) hDc.continuousOn
    (fun t _ => (hD t).hasDerivWithinAt) hD0 (fun t ht => by
      have ht' := Ico_subset_Icc_self ht
      rw [one_mul]
      refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun l => ?_
      have e : (Y' t - Z' t) l = (y (l + 1) t - freeSol M (fun l => y l 0) (l + 1) t) + ρ l t * y l t := by
        simp only [hY', hZ', Pi.sub_apply]; ring
      rw [e]
      refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
      · by_cases h : (l : ℕ) + 1 < M
        · exact norm_le_pi_norm (Y t - Z t) ⟨l + 1, h⟩
        · have h1 : (l : ℕ) + 1 = M := by omega
          rw [h1, hM, freeSol, Nat.sub_self, Finset.sum_range_zero, sub_zero, norm_zero]
          exact norm_nonneg _
      · rw [norm_mul]
        exact mul_le_mul (hρ l l.2 t ht') ((norm_le_pi_norm (Y t) l).trans (hY1 t ht')) (norm_nonneg _) hK)
    1 (right_mem_Icc.2 zero_le_one)
  have hlast := (norm_le_pi_norm (Y 1 - Z 1) ⟨0, hMpos⟩).trans h
  have e1 : (Y 1 - Z 1) ⟨0, hMpos⟩ = y 0 1 - ∑ l ∈ range M, y l 0 * (1 / (l ! : ℂ)) := by
    simp [hY, hZ, freeSol]
  rw [e1] at hlast
  refine hlast.trans ?_
  rw [gronwallBound_of_K_ne_0 one_ne_zero]
  have e2 : Real.exp (2 + K) = Real.exp 1 * Real.exp (1 + K) := by rw [← Real.exp_add]; ring_nf
  have h3 : 0 ≤ K * (B * Real.exp (1 + K)) := by positivity
  rw [e2]
  simp only [sub_zero, mul_one, zero_mul, zero_add, div_one]
  nlinarith [Real.exp_pos 1]

end GaussianLimits
