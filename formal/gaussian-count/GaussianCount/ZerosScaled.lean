module

public import GaussianCount.Zeros

/-!
# Lemma 3.2 (b), (c) for a disc of any radius
-/

@[expose] public section

open Set Metric

namespace GaussianCount

/-- The logarithmic derivative in the unit disc. -/
lemma exists_zeros_unit {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ) {D : ℝ} (hD : 1 ≤ D) {y₁ : ℂ} (hy₁ : ‖y₁‖ ≤ 1)
    (h0 : Ψ y₁ ≠ 0) (hdoub : ∀ y, ‖y‖ ≤ 4 → ‖Ψ y‖ ≤ Real.exp D * ‖Ψ y₁‖) :
    ∃ W : Finset ℂ, (W.card : ℝ) ≤ 7 * D ∧ (∀ z, ‖z‖ ≤ 3 → Ψ z = 0 → z ∈ W) ∧
      ∀ (y : ℂ) (ω : ℝ), ‖y‖ ≤ 3 / 2 → 0 < ω → ω ≤ 1 → (∀ z, ‖z‖ ≤ 3 → Ψ z = 0 → ω ≤ ‖y - z‖) →
        Ψ y ≠ 0 ∧ ‖deriv Ψ y‖ ≤ 40 * D / ω * ‖Ψ y‖ := by
  classical
  obtain ⟨ν, z, g, hν, hz, hg, hfac, hgM, hg0⟩ := exists_factorization hΨ hy₁ h0 hdoub
  have hAne : ∀ y : ℂ, ‖y‖ ≤ 4 → ∀ i < ν, 16 - (starRingEnd ℂ) (z i) * y ≠ 0 := fun y hy i hi =>
    norm_pos_iff.1 (lt_of_lt_of_le (by norm_num) (blaschke_ne_zero (hz i hi) hy))
  have hAne' : ∀ y : ℂ, ‖y‖ ≤ 4 → ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y) ≠ 0 := fun y hy =>
    Finset.prod_ne_zero_iff.2 fun i hi => hAne y hy i (Finset.mem_range.1 hi)
  have hzz : ∀ i < ν, Ψ (z i) = 0 := by
    intro i hi
    have h1 := hfac (z i)
    rw [Finset.prod_eq_zero (f := fun j => 4 * (z i - z j)) (Finset.mem_range.2 hi) (by simp), zero_mul] at h1
    exact (mul_eq_zero.1 h1).resolve_right (hAne' _ (by linarith [hz i hi]))
  refine ⟨(Finset.range ν).image z, ?_, ?_, ?_⟩
  · refine le_trans ?_ hν
    exact_mod_cast Finset.card_image_le.trans (Finset.card_range ν).le
  · intro w hw hΨw
    have h1 := hfac w
    rw [hΨw, zero_mul] at h1
    have h2 := (mul_eq_zero.1 h1.symm).resolve_right (hg0 w hw)
    obtain ⟨i, hi, h3⟩ := Finset.prod_eq_zero_iff.1 h2
    refine Finset.mem_image.2 ⟨i, hi, ?_⟩
    have h4 := (mul_eq_zero.1 h3).resolve_left (by norm_num)
    exact (sub_eq_zero.1 h4).symm
  · intro y ω hy hω hω1 hyz
    have hy4 : ‖y‖ ≤ 4 := by linarith
    have hyzi : ∀ i < ν, ω ≤ ‖y - z i‖ := fun i hi => hyz _ (hz i hi) (hzz i hi)
    have hyne : ∀ i < ν, y - z i ≠ 0 := fun i hi => norm_pos_iff.1 (hω.trans_le (hyzi i hi))
    have hgy := hg0 y (by linarith)
    have hBne : ∏ i ∈ Finset.range ν, 4 * (y - z i) ≠ 0 :=
      Finset.prod_ne_zero_iff.2 fun i hi => mul_ne_zero (by norm_num) (hyne i (Finset.mem_range.1 hi))
    have hΨy : Ψ y ≠ 0 := by
      intro h
      have h1 := hfac y
      rw [h, zero_mul] at h1
      exact mul_ne_zero hBne hgy h1.symm
    refine ⟨hΨy, ?_⟩
    have hgM' : ‖deriv g y‖ ≤ 24 * D * ‖g y‖ := by
      refine norm_deriv_le_of_ne_zero hg (fun w hw => hg0 w (by rw [mem_ball_zero_iff] at hw; exact hw.le)) (by linarith) hy₁
        (fun w hw => (hgM w (by rw [mem_ball_zero_iff] at hw; linarith)).trans ?_) hy
      -- `‖Ψ y₁‖ ≤ ‖g y₁‖`, because the Blaschke factors are at most one
      refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le
      have h1 := congrArg norm (hfac y₁)
      rw [norm_mul, norm_mul, norm_prod, norm_prod] at h1
      have h2 : ∏ i ∈ Finset.range ν, ‖4 * (y₁ - z i)‖ ≤ ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖ := by
        refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i hi => ?_
        have hzi := hz i (Finset.mem_range.1 hi)
        refine le_of_sq_le_sq ?_ (norm_nonneg _)
        have h3 := sq_norm_blaschke (z i) y₁
        have h5 : 0 ≤ (16 - ‖y₁‖ ^ 2) * (16 - ‖z i‖ ^ 2) :=
          mul_nonneg (by nlinarith [norm_nonneg y₁]) (by nlinarith [norm_nonneg (z i)])
        rw [norm_mul, mul_pow, show ‖(4 : ℂ)‖ = 4 by norm_num]
        linarith
      have hA : 0 < ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖ := by
        rw [← norm_prod]; exact norm_pos_iff.2 (hAne' y₁ (by linarith))
      have h3 : ‖Ψ y₁‖ * ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖
          ≤ ‖g y₁‖ * ∏ i ∈ Finset.range ν, ‖16 - (starRingEnd ℂ) (z i) * y₁‖ := by
        rw [h1, mul_comm (‖g y₁‖)]
        exact mul_le_mul_of_nonneg_right h2 (norm_nonneg _)
      exact le_of_mul_le_mul_right h3 hA
    -- logarithmic derivatives
    have hdA : ∀ i ∈ Finset.range ν, DifferentiableAt ℂ (fun y => 16 - (starRingEnd ℂ) (z i) * y) y := fun i _ =>
      (differentiableAt_id.const_mul _).const_sub _
    have hdB : ∀ i ∈ Finset.range ν, DifferentiableAt ℂ (fun y => 4 * (y - z i)) y := fun i _ =>
      (differentiableAt_id.sub_const _).const_mul _
    have hlog : logDeriv Ψ y + ∑ i ∈ Finset.range ν, logDeriv (fun y => 16 - (starRingEnd ℂ) (z i) * y) y
        = ∑ i ∈ Finset.range ν, logDeriv (fun y => 4 * (y - z i)) y + logDeriv g y := by
      have h1 : (fun y => Ψ y * ∏ i ∈ Finset.range ν, (16 - (starRingEnd ℂ) (z i) * y))
          = fun y => (∏ i ∈ Finset.range ν, 4 * (y - z i)) * g y := funext hfac
      have h2 := congrArg (fun f => logDeriv f y) h1
      have h3 := logDeriv_fun_prod (s := Finset.range ν) (f := fun i y => 16 - (starRingEnd ℂ) (z i) * y) (x := y)
        (fun i hi => hAne y hy4 i (Finset.mem_range.1 hi)) hdA
      have h4 := logDeriv_fun_prod (s := Finset.range ν) (f := fun i y => 4 * (y - z i)) (x := y)
        (fun i hi => mul_ne_zero (by norm_num) (hyne i (Finset.mem_range.1 hi))) hdB
      rw [logDeriv_fun_mul y hΨy (hAne' y hy4) (hΨ y) (DifferentiableAt.fun_finsetProd hdA),
        logDeriv_fun_mul y hBne hgy (DifferentiableAt.fun_finsetProd hdB) (hg y), h3, h4] at h2
      exact h2
    have hA1 : ∀ i ∈ Finset.range ν, ‖logDeriv (fun y => 16 - (starRingEnd ℂ) (z i) * y) y‖ ≤ 1 / ω := by
      intro i hi
      have hi' := Finset.mem_range.1 hi
      have h1 : HasDerivAt (fun y => 16 - (starRingEnd ℂ) (z i) * y) (-(starRingEnd ℂ) (z i)) y := by
        simpa using ((hasDerivAt_id y).const_mul ((starRingEnd ℂ) (z i))).const_sub 16
      rw [logDeriv_apply, h1.deriv, norm_div, norm_neg, RCLike.norm_conj]
      have h2 := blaschke_ne_zero (hz i hi') hy4
      calc ‖z i‖ / ‖16 - (starRingEnd ℂ) (z i) * y‖ ≤ 3 / 4 := div_le_div₀ (by norm_num) (hz i hi') (by norm_num) h2
        _ ≤ 1 := by norm_num
        _ ≤ 1 / ω := (one_le_div hω).2 hω1
    have hB1 : ∀ i ∈ Finset.range ν, ‖logDeriv (fun y => 4 * (y - z i)) y‖ ≤ 1 / ω := by
      intro i hi
      have hi' := Finset.mem_range.1 hi
      have h1 : HasDerivAt (fun y => 4 * (y - z i)) 4 y := by
        simpa using ((hasDerivAt_id y).sub_const (z i)).const_mul 4
      rw [logDeriv_apply, h1.deriv, norm_div, norm_mul, show ‖(4 : ℂ)‖ = 4 by norm_num,
        show 4 / (4 * ‖y - z i‖) = 1 / ‖y - z i‖ by field_simp]
      exact one_div_le_one_div_of_le hω (hyzi i hi')
    have hg1 : ‖logDeriv g y‖ ≤ 24 * D := by
      rw [logDeriv_apply, norm_div, div_le_iff₀ (norm_pos_iff.2 hgy)]
      exact hgM'
    have hsum : ‖logDeriv Ψ y‖ ≤ ν * (1 / ω) + 24 * D + ν * (1 / ω) := by
      have h1 : logDeriv Ψ y = (∑ i ∈ Finset.range ν, logDeriv (fun y => 4 * (y - z i)) y + logDeriv g y)
          - ∑ i ∈ Finset.range ν, logDeriv (fun y => 16 - (starRingEnd ℂ) (z i) * y) y := by rw [← hlog]; ring
      have h2 : ∀ F : ℕ → ℂ, (∀ i ∈ Finset.range ν, ‖F i‖ ≤ 1 / ω) → ‖∑ i ∈ Finset.range ν, F i‖ ≤ ν * (1 / ω) := by
        intro F hF
        refine (norm_sum_le_of_le _ hF).trans ?_
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      rw [h1]
      exact (norm_sub_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add (h2 _ hB1) hg1)) (h2 _ hA1))
    rw [logDeriv_apply, norm_div, div_le_iff₀ (norm_pos_iff.2 hΨy)] at hsum
    refine hsum.trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    have h3 : (1 : ℝ) ≤ 1 / ω := (one_le_div hω).2 hω1
    calc ν * (1 / ω) + 24 * D + ν * (1 / ω) ≤ 7 * D * (1 / ω) + 24 * D * (1 / ω) + 7 * D * (1 / ω) := by
          have h4 : ν * (1 / ω) ≤ 7 * D * (1 / ω) := mul_le_mul_of_nonneg_right hν (by positivity)
          have h5 : 24 * D * 1 ≤ 24 * D * (1 / ω) := mul_le_mul_of_nonneg_left h3 (by linarith)
          linarith
      _ ≤ 40 * D / ω := by
          have h6 : 40 * D / ω = 40 * D * (1 / ω) := by ring
          have h7 : 0 ≤ D * (1 / ω) := by positivity
          rw [h6]
          nlinarith

/-- **Lemma 3.2 (b), (c).** An entire function `Ψ` that grows by at most the factor `exp D` from the radius `t` to the
radius `4t` has at most `7D` zeros in the disc of radius `3t`, and its logarithmic derivative is bounded away from them. -/
theorem exists_zeros {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ) {t D : ℝ} (ht : 0 < t) (hD : 1 ≤ D) {y₁ : ℂ} (hy₁ : ‖y₁‖ ≤ t)
    (h0 : Ψ y₁ ≠ 0) (hdoub : ∀ y, ‖y‖ ≤ 4 * t → ‖Ψ y‖ ≤ Real.exp D * ‖Ψ y₁‖) :
    ∃ W : Finset ℂ, (W.card : ℝ) ≤ 7 * D ∧ (∀ z, ‖z‖ ≤ 3 * t → Ψ z = 0 → z ∈ W) ∧
      ∀ (y : ℂ) (ω : ℝ), ‖y‖ ≤ 3 / 2 * t → 0 < ω → ω ≤ 1 → (∀ z, ‖z‖ ≤ 3 * t → Ψ z = 0 → ω * t ≤ ‖y - z‖) →
        Ψ y ≠ 0 ∧ ‖deriv Ψ y‖ ≤ 40 * D / (ω * t) * ‖Ψ y‖ := by
  classical
  have htc : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 ht.ne'
  have hn : ∀ y : ℂ, ‖(t : ℂ) * y‖ = t * ‖y‖ := fun y => by rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le]
  have hdiv : ∀ y : ℂ, (t : ℂ) * (y / t) = y := fun y => mul_div_cancel₀ y htc
  have hnd : ∀ y : ℂ, ‖y / t‖ = ‖y‖ / t := fun y => by rw [norm_div, Complex.norm_real, Real.norm_of_nonneg ht.le]
  obtain ⟨W, hWc, hW, hlog⟩ := exists_zeros_unit (Ψ := fun y => Ψ (t * y)) (hΨ.comp (differentiable_id.const_mul _)) hD
    (y₁ := y₁ / t) (by rw [hnd]; exact (div_le_one ht).2 hy₁) (by simpa only [hdiv] using h0)
    (fun y hy => by
      simp only [hdiv]
      exact hdoub _ (by rw [hn]; nlinarith))
  refine ⟨W.image fun w => t * w, ?_, ?_, ?_⟩
  · exact le_trans (by exact_mod_cast Finset.card_image_le) hWc
  · intro z hz hΨz
    refine Finset.mem_image.2 ⟨z / t, hW _ ?_ (by simpa only [hdiv] using hΨz), hdiv z⟩
    rw [hnd, div_le_iff₀ ht]
    exact hz
  · intro y ω hy hω hω1 hyz
    obtain ⟨h1, h2⟩ := hlog (y / t) ω (by rw [hnd, div_le_iff₀ ht]; exact hy) hω hω1 (fun z hz hΨz => by
      have h3 := hyz (t * z) (by rw [hn]; nlinarith) hΨz
      have h4 : y - t * z = t * (y / t - z) := by rw [mul_sub, hdiv]
      rw [h4, hn, mul_comm] at h3
      exact le_of_mul_le_mul_left h3 ht)
    simp only [hdiv] at h1 h2
    refine ⟨h1, ?_⟩
    have h5 : deriv (fun y => Ψ (t * y)) (y / t) = t * deriv Ψ y := by
      have h6 := (hΨ (t * (y / t))).hasDerivAt.comp (y / t) ((hasDerivAt_id (y / t)).const_mul (t : ℂ))
      rw [hdiv] at h6
      have h7 : HasDerivAt (fun y => Ψ (t * y)) (deriv Ψ y * (t * 1)) (y / t) := h6
      rw [h7.deriv]
      ring
    rw [h5, hn] at h2
    calc ‖deriv Ψ y‖ = t * ‖deriv Ψ y‖ / t := by field_simp
      _ ≤ 40 * D / ω * ‖Ψ y‖ / t := div_le_div_of_nonneg_right h2 ht.le
      _ = _ := by field_simp

end GaussianCount
