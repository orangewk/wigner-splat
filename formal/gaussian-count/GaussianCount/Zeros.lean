module

public import Mathlib.Analysis.Calculus.LogDeriv
public import Mathlib.Analysis.Complex.AbsMax
public import Mathlib.Analysis.Complex.BorelCaratheodory
public import Mathlib.Analysis.Complex.HasPrimitives
public import Mathlib.Analysis.Complex.Liouville
public import Mathlib.Analysis.Complex.RemovableSingularity
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Zeros and logarithmic derivatives of functions with a doubling property (Lemma 3.2 (b), (c) of the paper)
-/

@[expose] public section

open Set Metric

namespace GaussianCount

/-- A function without zeros in `‖y‖ < 3` that is not much smaller at some point of the unit disc than its
upper bound has a bounded logarithmic derivative. -/
lemma norm_deriv_le_of_ne_zero {g : ℂ → ℂ} (hg : Differentiable ℂ g) (hg0 : ∀ y ∈ ball (0 : ℂ) 3, g y ≠ 0) {D : ℝ}
    (hD : 0 < D) {y₁ : ℂ} (hy₁ : ‖y₁‖ ≤ 1) (hgM : ∀ y ∈ ball (0 : ℂ) 3, ‖g y‖ ≤ Real.exp D * ‖g y₁‖) {y : ℂ}
    (hy : ‖y‖ ≤ 3 / 2) : ‖deriv g y‖ ≤ 24 * D * ‖g y‖ := by
  have hlog : DifferentiableOn ℂ (fun y => deriv g y / g y) (ball 0 3) :=
    (hg.deriv.differentiableOn).div hg.differentiableOn hg0
  obtain ⟨F, hF⟩ := hlog.isExactOn_ball
  have hy₁' : y₁ ∈ ball (0 : ℂ) 3 := by rw [mem_ball_zero_iff]; linarith
  have h0' : (0 : ℂ) ∈ ball (0 : ℂ) 3 := by simp
  -- `g = g y₁ * exp (F - F y₁)`
  have hexp : ∀ y ∈ ball (0 : ℂ) 3, g y * Complex.exp (-F y) = g y₁ * Complex.exp (-F y₁) := by
    intro y hy
    have hd : ∀ z ∈ ball (0 : ℂ) 3, HasDerivAt (fun z => g z * Complex.exp (-F z)) 0 z := by
      intro z hz
      have h1 := (hg z).hasDerivAt.mul (hF z hz).neg.cexp
      refine h1.congr_deriv ?_
      have := hg0 z hz
      field_simp
      ring
    exact (convex_ball (0 : ℂ) 3).is_const_of_fderivWithin_eq_zero (𝕜 := ℂ)
      (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt)
      (fun z hz => by
        rw [fderivWithin_of_isOpen isOpen_ball hz]
        ext
        simpa using (hd z hz).deriv) hy hy₁'
  have hre : ∀ y ∈ ball (0 : ℂ) 3, (F y - F y₁).re ≤ D := by
    intro y hy
    have h1 : g y = g y₁ * Complex.exp (F y - F y₁) := by
      have h2 := hexp y hy
      rw [Complex.exp_sub, ← mul_div_assoc, eq_div_iff (Complex.exp_ne_zero _)]
      rw [Complex.exp_neg, Complex.exp_neg] at h2
      field_simp at h2
      exact h2.trans (mul_comm _ _)
    have h2 := hgM y hy
    rw [h1, norm_mul, Complex.norm_exp, mul_comm] at h2
    exact Real.exp_le_exp.1 (le_of_mul_le_mul_right h2 (norm_pos_iff.2 (hg0 _ hy₁')))
  have hFd : DifferentiableOn ℂ F (ball 0 3) := fun z hz => (hF z hz).differentiableAt.differentiableWithinAt
  -- first step: around `y₁`
  have hstep1 : ‖F 0 - F y₁‖ ≤ 2 * D := by
    have hsub : ∀ z ∈ ball (0 : ℂ) 2, y₁ + z ∈ ball (0 : ℂ) 3 := by
      intro z hz
      rw [mem_ball_zero_iff] at hz ⊢
      linarith [norm_add_le y₁ z]
    have h1 := Complex.borelCaratheodory_zero (f := fun z => F (y₁ + z) - F y₁) (R := 2) (z := -y₁) hD
      ((hFd.comp ((differentiable_id.const_add y₁).differentiableOn) hsub).sub_const _)
      (fun z hz => hre _ (hsub z hz)) two_pos (by rw [mem_ball_zero_iff, norm_neg]; linarith) (by simp)
    rw [add_neg_cancel, norm_neg] at h1
    refine h1.trans ?_
    rw [div_le_iff₀ (by linarith)]
    nlinarith
  -- second step: around `0`
  have hstep2 : ∀ z : ℂ, ‖z‖ ≤ 2 → ‖F z - F 0‖ ≤ 12 * D := by
    intro z hz
    have h1 := Complex.borelCaratheodory_zero (f := fun z => F z - F 0) (R := 3) (z := z) (M := 3 * D) (by positivity)
      (hFd.sub_const _) (fun z hz => ?_) three_pos (by rw [mem_ball_zero_iff]; linarith) (by simp)
    · refine h1.trans ?_
      rw [div_le_iff₀ (by linarith)]
      nlinarith
    · have h2 := hre z hz
      have h3 := (Complex.abs_re_le_norm (F 0 - F y₁)).trans hstep1
      have h4 := neg_abs_le (F 0 - F y₁).re
      change (F z - F 0).re ≤ 3 * D
      have h5 : (F z - F 0).re = (F z - F y₁).re - (F 0 - F y₁).re := by simp only [Complex.sub_re]; ring
      rw [h5]
      linarith
  have hcl : closedBall y (1 / 2) ⊆ ball (0 : ℂ) 3 := by
    intro z hz
    rw [mem_closedBall, dist_eq_norm] at hz
    rw [mem_ball_zero_iff]
    have := norm_add_le (z - y) y
    rw [sub_add_cancel] at this
    linarith
  have h1 : ‖deriv (fun z => F z - F 0) y‖ ≤ 12 * D / (1 / 2) := by
    refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (by norm_num) ?_ fun z hz => hstep2 z ?_
    · exact ((hFd.sub_const _).mono hcl).diffContOnCl_ball subset_rfl
    · rw [mem_sphere, dist_eq_norm] at hz
      have := norm_add_le (z - y) y
      rw [sub_add_cancel] at this
      linarith
  have hyb : y ∈ ball (0 : ℂ) 3 := by rw [mem_ball_zero_iff]; linarith
  rw [deriv_sub_const, (hF y hyb).deriv, norm_div, div_le_iff₀ (norm_pos_iff.2 (hg0 y hyb))] at h1
  linarith

/-- The Blaschke factors for the disc of radius `4`. -/
lemma sq_norm_blaschke (z y : ℂ) :
    ‖16 - (starRingEnd ℂ) z * y‖ ^ 2 - 16 * ‖y - z‖ ^ 2 = (16 - ‖y‖ ^ 2) * (16 - ‖z‖ ^ 2) := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
    Complex.conj_re, Complex.conj_im, show (16 : ℂ).re = 16 from rfl, show (16 : ℂ).im = 0 from rfl]
  ring

lemma blaschke_ne_zero {z y : ℂ} (hz : ‖z‖ ≤ 3) (hy : ‖y‖ ≤ 4) : 4 ≤ ‖16 - (starRingEnd ℂ) z * y‖ := by
  have h1 := norm_sub_norm_le (16 : ℂ) ((starRingEnd ℂ) z * y)
  rw [norm_mul, RCLike.norm_conj, show ‖(16 : ℂ)‖ = 16 by norm_num] at h1
  nlinarith [norm_nonneg z, norm_nonneg y]

/-- Division by the zeros in `‖y‖ ≤ 3`: the case of the unit disc. -/
lemma exists_factorization {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ) {D : ℝ} {y₁ : ℂ} (hy₁ : ‖y₁‖ ≤ 1) (h0 : Ψ y₁ ≠ 0)
    (hdoub : ∀ y, ‖y‖ ≤ 4 → ‖Ψ y‖ ≤ Real.exp D * ‖Ψ y₁‖) :
    ∃ (ν : ℕ) (z : ℕ → ℂ) (g : ℂ → ℂ), (ν : ℝ) ≤ 7 * D ∧ (∀ i < ν, ‖z i‖ ≤ 3) ∧ Differentiable ℂ g ∧
      (∀ y, Ψ y * ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y) = (∏ i ∈ Finset.range ν, 4 * (y - z i)) * g y) ∧
      (∀ y, ‖y‖ ≤ 4 → ‖g y‖ ≤ Real.exp D * ‖Ψ y₁‖) ∧ (∀ y, ‖y‖ ≤ 3 → g y ≠ 0) := by
  set M := Real.exp D * ‖Ψ y₁‖ with hM
  set Fact : ℕ → Prop := fun ν => ∃ (z : ℕ → ℂ) (g : ℂ → ℂ), (∀ i < ν, ‖z i‖ ≤ 3) ∧ Differentiable ℂ g ∧
    (∀ y, Ψ y * ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y) = (∏ i ∈ Finset.range ν, 4 * (y - z i)) * g y) ∧
    (∀ y, ‖y‖ ≤ 4 → ‖g y‖ ≤ M) with hFact
  have hbound : ∀ ν, Fact ν → (ν : ℝ) ≤ 7 * D := by
    rintro ν ⟨z, g, hz, -, hfac, hgM⟩
    have h1 := congrArg norm (hfac y₁)
    rw [norm_mul, norm_mul, norm_prod, norm_prod] at h1
    have h2 : ∏ i ∈ Finset.range ν, ‖4 * (y₁ - z i)‖
        ≤ (16 / 19) ^ ν * ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖ := by
      calc _ ≤ ∏ i ∈ Finset.range ν, 16 / 19 * ‖16 - (starRingEnd ℂ) (z i) * y₁‖ := by
            refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i hi => ?_
            have hzi := hz i (Finset.mem_range.1 hi)
            refine le_of_sq_le_sq ?_ (by positivity)
            have h3 := sq_norm_blaschke (z i) y₁
            have h4 : ‖16 - (starRingEnd ℂ) (z i) * y₁‖ ≤ 19 := by
              refine (norm_sub_le _ _).trans ?_
              rw [norm_mul, RCLike.norm_conj, show ‖(16 : ℂ)‖ = 16 by norm_num]
              nlinarith [norm_nonneg (z i), norm_nonneg y₁]
            have h5 : (15 : ℝ) * 7 ≤ (16 - ‖y₁‖ ^ 2) * (16 - ‖z i‖ ^ 2) :=
              mul_le_mul (by nlinarith [norm_nonneg y₁]) (by nlinarith [norm_nonneg (z i)]) (by norm_num)
                (by nlinarith [norm_nonneg y₁])
            have h6 : ‖16 - (starRingEnd ℂ) (z i) * y₁‖ ^ 2 ≤ 19 ^ 2 := pow_le_pow_left₀ (norm_nonneg _) h4 2
            rw [norm_mul, mul_pow, mul_pow, show ‖(4 : ℂ)‖ = 4 by norm_num]
            nlinarith
        _ = _ := by rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
    set A := ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖ with hA
    have hApos : 0 < A := Finset.prod_pos fun i hi =>
      lt_of_lt_of_le (by norm_num) (blaschke_ne_zero (hz i (Finset.mem_range.1 hi)) (by linarith))
    have hΨpos : 0 < ‖Ψ y₁‖ := norm_pos_iff.2 h0
    have h3 : ‖Ψ y₁‖ * A ≤ (16 / 19) ^ ν * A * (Real.exp D * ‖Ψ y₁‖) := by
      rw [h1]
      exact mul_le_mul h2 (hgM y₁ (by linarith)) (norm_nonneg _) (by positivity)
    have h4 : 1 ≤ (16 / 19 : ℝ) ^ ν * Real.exp D := by
      have h5 : ‖Ψ y₁‖ * A * 1 ≤ ‖Ψ y₁‖ * A * ((16 / 19) ^ ν * Real.exp D) := by nlinarith
      exact le_of_mul_le_mul_left h5 (by positivity)
    have h5 : (16 / 19 : ℝ) ≤ Real.exp (-(1 / 7)) := by
      have := Real.add_one_le_exp (-(1 / 7) : ℝ)
      linarith
    have h6 : (16 / 19 : ℝ) ^ ν ≤ Real.exp (-(ν / 7)) := by
      calc (16 / 19 : ℝ) ^ ν ≤ Real.exp (-(1 / 7)) ^ ν := pow_le_pow_left₀ (by norm_num) h5 ν
        _ = _ := by rw [← Real.exp_nat_mul]; congr 1; ring
    have h7 : 1 ≤ Real.exp (-(ν / 7) + D) := by
      rw [Real.exp_add]
      exact h4.trans (mul_le_mul_of_nonneg_right h6 (Real.exp_pos _).le)
    have h8 := Real.one_le_exp_iff.1 h7
    linarith
  have hzero : Fact 0 := ⟨fun _ => 0, Ψ, by simp, hΨ, by simp, hdoub⟩
  -- a zero of `g` can be divided out
  have hstep : ∀ ν, (∃ (z : ℕ → ℂ) (g : ℂ → ℂ), (∀ i < ν, ‖z i‖ ≤ 3) ∧ Differentiable ℂ g ∧
      (∀ y, Ψ y * ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y) = (∏ i ∈ Finset.range ν, 4 * (y - z i)) * g y) ∧
      (∀ y, ‖y‖ ≤ 4 → ‖g y‖ ≤ M) ∧ ∃ w, ‖w‖ ≤ 3 ∧ g w = 0) → Fact (ν + 1) := by
    rintro ν ⟨z, g, hz, hg, hfac, hgM, w, hw, hgw⟩
    set q := dslope g w with hq
    have hqd : Differentiable ℂ q := by
      rw [← differentiableOn_univ] at hg ⊢
      exact (Complex.differentiableOn_dslope Filter.univ_mem).2 hg
    have hgq : ∀ y, g y = (y - w) * q y := fun y => by
      have h1 := sub_smul_dslope g w y
      rw [hgw, sub_zero, smul_eq_mul] at h1
      exact h1.symm
    have hz' : ∀ i < ν, Function.update z ν w i = z i := fun i hi => Function.update_of_ne hi.ne _ _
    refine ⟨Function.update z ν w, fun y => q y * ((16 - (starRingEnd ℂ) w * y) / 4), ?_, ?_, ?_, ?_⟩
    · intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
      · rw [hz' i h]; exact hz i h
      · rw [Function.update_self]; exact hw
    · exact hqd.mul (((differentiable_id.const_mul _).const_sub _).div_const _)
    · intro y
      have e1 : ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (Function.update z ν w i) * y)
          = ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y) :=
        Finset.prod_congr rfl fun i hi => by rw [hz' i (Finset.mem_range.1 hi)]
      have e2 : ∏ i ∈ Finset.range ν, 4 * (y - Function.update z ν w i) = ∏ i ∈ Finset.range ν, 4 * (y - z i) :=
        Finset.prod_congr rfl fun i hi => by rw [hz' i (Finset.mem_range.1 hi)]
      rw [Finset.prod_range_succ, Finset.prod_range_succ, Function.update_self, e1, e2, ← mul_assoc, hfac, hgq]
      ring
    · intro y hy
      refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := ball 0 4) isBounded_ball
        (hqd.mul (((differentiable_id.const_mul _).const_sub _).div_const _)).diffContOnCl (fun y hy => ?_)
        (by rw [closure_ball _ (by norm_num)]; simpa using hy)
      rw [frontier_ball _ (by norm_num), mem_sphere_zero_iff_norm] at hy
      have h1 := sq_norm_blaschke w y
      rw [hy] at h1
      have h2 : ‖16 - (starRingEnd ℂ) w * y‖ = 4 * ‖y - w‖ := by
        have h3 : ‖16 - (starRingEnd ℂ) w * y‖ ^ 2 = (4 * ‖y - w‖) ^ 2 := by rw [mul_pow]; linarith
        exact (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 h3
      have h3 : ‖q y * ((16 - (starRingEnd ℂ) w * y) / 4)‖ = ‖g y‖ := by
        rw [hgq, norm_mul, norm_mul, norm_div, h2, show ‖(4 : ℂ)‖ = 4 by norm_num]
        ring
      change ‖q y * ((16 - (starRingEnd ℂ) w * y) / 4)‖ ≤ M
      rw [h3]
      exact hgM y hy.le
  by_contra hcon
  have hall : ∀ ν, Fact ν := by
    intro ν
    induction ν with
    | zero => exact hzero
    | succ ν ih =>
      obtain ⟨z, g, hz, hg, hfac, hgM⟩ := ih
      refine hstep ν ⟨z, g, hz, hg, hfac, hgM, ?_⟩
      by_contra hne
      push Not at hne
      exact hcon ⟨ν, z, g, hbound ν ⟨z, g, hz, hg, hfac, hgM⟩, hz, hg, hfac, hgM, hne⟩
  obtain ⟨ν, hν⟩ := exists_nat_gt (7 * D)
  exact absurd (hbound ν (hall ν)) (not_le.2 hν)

end GaussianCount
