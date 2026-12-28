module

public import GaussianCount.EliminationMain
public import GaussianCount.Slow

/-!
# Fast terms (Section 4 for the list (II))
-/

@[expose] public section

open Polynomial Set Metric

namespace GaussianCount

/-- Away from its zero, the derivative of an exponent is as large as the size `λ_j` of the exponent. -/
lemma lam_le_mul_derivative (j : ℂ × ℂ) {b t : ℝ} (hb : 0 < b) (hb1 : b ≤ 1) (ht : 0 < t) {x : ℂ} (hx : ‖x‖ ≤ 2 * t)
    (hz : b * t ≤ ‖x - -j.1 / (2 * j.2)‖) : lam j t ≤ 3 / b * (t * ‖(derivative (quadPoly j)).eval x‖) := by
  rw [eval_derivative_quadPoly]
  set d : ℝ := ‖j.1 + 2 * j.2 * x‖ with hd
  have hd0 : 0 ≤ d := norm_nonneg _
  have h1 : 2 * ‖j.2‖ * (b * t) ≤ d := by
    by_cases h0 : j.2 = 0
    · rw [h0, norm_zero, mul_zero, zero_mul]; exact hd0
    · have h2 : j.1 + 2 * j.2 * x = 2 * j.2 * (x - -j.1 / (2 * j.2)) := by field_simp; ring
      rw [hd, h2, norm_mul, norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num]
      exact mul_le_mul_of_nonneg_left hz (by positivity)
  have h3 : ‖j.1‖ ≤ d + 2 * ‖j.2‖ * (2 * t) := by
    calc ‖j.1‖ = ‖(j.1 + 2 * j.2 * x) - 2 * j.2 * x‖ := by congr 1; ring
      _ ≤ d + ‖2 * j.2 * x‖ := norm_sub_le _ _
      _ ≤ _ := by
        rw [norm_mul, norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num]
        gcongr
  refine max_le ?_ ?_
  · rw [div_mul_eq_mul_div, le_div_iff₀ hb]
    have h4 : ‖j.1‖ * b ≤ 3 * d := by
      calc ‖j.1‖ * b ≤ (d + 2 * ‖j.2‖ * (2 * t)) * b := mul_le_mul_of_nonneg_right h3 hb.le
        _ = d * b + 2 * (2 * ‖j.2‖ * (b * t)) := by ring
        _ ≤ d * 1 + 2 * d := by gcongr
        _ = _ := by ring
    calc t * ‖j.1‖ * b = t * (‖j.1‖ * b) := by ring
      _ ≤ t * (3 * d) := mul_le_mul_of_nonneg_left h4 ht.le
      _ = _ := by ring
  · rw [div_mul_eq_mul_div, le_div_iff₀ hb]
    calc 2 * t ^ 2 * ‖j.2‖ * b = t * (2 * ‖j.2‖ * (b * t)) := by ring
      _ ≤ t * d := mul_le_mul_of_nonneg_left h1 ht.le
      _ ≤ 3 * (t * d) := by nlinarith [mul_nonneg ht.le hd0]

/-- A function with a small logarithmic derivative is almost constant. -/
lemma norm_sub_le_of_logDeriv {v : ℂ → ℂ} {x₀ : ℂ} {r L : ℝ} (hL : 0 ≤ L) (hLr : L * r ≤ 1 / 16)
    (hd : ∀ z ∈ ball x₀ r, DifferentiableAt ℂ v z) (h : ∀ z ∈ ball x₀ r, ‖deriv v z‖ ≤ L * ‖v z‖) {z : ℂ} (hz : z ∈ ball x₀ r) :
    ‖v z - v x₀‖ ≤ 14 / 100 * ‖v x₀‖ := by
  rw [mem_ball, dist_eq_norm] at hz
  set r' := ‖z - x₀‖ with hr'
  have hsub : closedBall x₀ r' ⊆ ball x₀ r := closedBall_subset_ball hz
  obtain ⟨z₁, hz₁, hmax⟩ := (isCompact_closedBall x₀ r').exists_isMaxOn ⟨x₀, mem_closedBall_self (norm_nonneg _)⟩
    (fun y hy => (hd y (hsub hy)).continuousAt.norm.continuousWithinAt : ContinuousOn (fun y => ‖v y‖) _)
  have hb : ∀ y ∈ closedBall x₀ r', ‖v y - v x₀‖ ≤ 1 / 16 * ‖v z₁‖ := by
    intro y hy
    have h1 := (convex_closedBall x₀ r').norm_image_sub_le_of_norm_deriv_le (f := v) (C := L * ‖v z₁‖)
      (fun w hw => hd w (hsub hw)) (fun w hw => (h w (hsub hw)).trans (mul_le_mul_of_nonneg_left (hmax hw) hL))
      (mem_closedBall_self (norm_nonneg _)) hy
    rw [mem_closedBall, dist_eq_norm] at hy
    calc ‖v y - v x₀‖ ≤ L * ‖v z₁‖ * ‖y - x₀‖ := h1
      _ ≤ L * ‖v z₁‖ * r := by
        refine mul_le_mul_of_nonneg_left (hy.trans hz.le) (by positivity)
      _ = L * r * ‖v z₁‖ := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hLr (norm_nonneg _)
  have h2 : ‖v z₁‖ ≤ ‖v x₀‖ + 1 / 16 * ‖v z₁‖ := by
    calc ‖v z₁‖ = ‖v x₀ + (v z₁ - v x₀)‖ := by congr 1; ring
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add le_rfl (hb z₁ hz₁))
  have h3 := hb z (by rw [mem_closedBall, dist_eq_norm])
  have h4 := norm_nonneg (v x₀)
  linarith

namespace Win

variable {W : Win}

/-- The condition on a radius under which all points near the circle are at the distance `c t / 2` from `Z`. -/
lemma dist_ge {t : ℝ} (hreg : Regular W.Z (W.c / 2) t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 2 * t) :
    ∀ z ∈ W.Z, W.c / 2 * t ≤ ‖x - z‖ := fun _ hz => hreg.dist_le hx hz

lemma notMem_Z_of_regular {t : ℝ} (ht : 0 < t) (hreg : Regular W.Z (W.c / 2) t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 2 * t) :
    x ∉ W.Z := notMem_Z_of_dist (mul_pos (half_pos W.c_pos) ht) (dist_ge hreg hx)

lemma norm_rr_sub_le {t : ℝ} (ht : 0 < t) (hreg : Regular W.Z (W.c / 2) t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 2 * t) {i : ℕ}
    (hi : i < W.n + W.m) :
    ‖rr (seq W.cII) i x - (derivative (seq W.cII i).expo).eval x‖ ≤ 8 * W.K ^ 15 / t := by
  have hK := W.K_pos
  refine (W.norm_rr_cII_sub_le hi (mul_pos (half_pos W.c_pos) ht) (dist_ge hreg hx)).trans (le_of_eq ?_)
  rw [c, show (W.κ : ℝ) = W.K from rfl]
  field_simp
  ring

/-- The coefficients that belong to large exponents. -/
lemma fastAt {n₀ m₀ : ℕ} (hnm : n₀ + m₀ ≤ W.n + W.m) {Λ t : ℝ} (hΛ : 96 * W.K ^ 28 ≤ Λ) (ht : 0 < t)
    (hreg : Regular W.Z (W.c / 2) t)
    (hj : ∀ i < m₀, ∃ j ∈ W.S, seq W.cII (n₀ + i) = Code.term (.inl j) ∧ Λ ≤ lam j t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 4 * t) :
    FastAt (fun i => rr (seq W.cII) (n₀ + i)) m₀ (12 * W.K ^ 13 * t / Λ) (24 * W.K ^ 13 / t) x := by
  have hK := W.K_pos
  have hc := W.c_pos
  have hc2 := W.c_le_half
  have hΛ0 : 0 < Λ := lt_of_lt_of_le (by positivity) hΛ
  have hct : 0 < W.c * t := mul_pos hc ht
  have hx' : |‖x‖ - t| ≤ W.c / 2 * t := hx.trans (by linarith)
  have hgood := W.good_cII (notMem_Z_of_regular ht hreg hx')
  have hx2 : ‖x‖ ≤ 2 * t := by
    have := (abs_le.1 hx).2
    nlinarith
  have hKc : W.K ^ 13 * W.c = 1 := mul_inv_cancel₀ (by positivity)
  -- the size of the coefficient
  have hlarge : ∀ i < m₀, ∀ j ∈ W.S, seq W.cII (n₀ + i) = Code.term (.inl j) → Λ ≤ lam j t →
      lam j t ≤ 12 * W.K ^ 13 * t * ‖rr (seq W.cII) (n₀ + i) x‖ := by
    intro i hi j hjS hseq hlam
    have h1 := lam_le_mul_derivative j (half_pos hc) (by linarith) ht hx2 (dist_ge hreg hx' _ (W.mem_Z_of_mem_S hjS))
    have h2 := norm_rr_sub_le ht hreg hx' (i := n₀ + i) (by omega)
    rw [hseq, show (Code.term (.inl j)).expo = quadPoly j from rfl] at h2
    have h3 : ‖(derivative (quadPoly j)).eval x‖ ≤ ‖rr (seq W.cII) (n₀ + i) x‖ + 8 * W.K ^ 15 / t := by
      calc _ = ‖rr (seq W.cII) (n₀ + i) x - (rr (seq W.cII) (n₀ + i) x - (derivative (quadPoly j)).eval x)‖ := by congr 1; ring
        _ ≤ _ := (norm_sub_le _ _).trans (add_le_add le_rfl h2)
    have h4 : 3 / (W.c / 2) = 6 * W.K ^ 13 := by rw [c]; field_simp; norm_num
    rw [h4] at h1
    have h5 : lam j t ≤ 6 * W.K ^ 13 * t * ‖rr (seq W.cII) (n₀ + i) x‖ + 48 * W.K ^ 28 := by
      calc lam j t ≤ 6 * W.K ^ 13 * (t * (‖rr (seq W.cII) (n₀ + i) x‖ + 8 * W.K ^ 15 / t)) := h1.trans (by gcongr)
        _ = _ := by field_simp; ring
    linarith
  refine ⟨fun i hi => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · exact analyticOnNhd_rr (n := W.n + W.m) (by omega) x hgood
  · obtain ⟨j, hjS, hseq, hlam⟩ := hj i hi
    have h1 := hlam.trans (hlarge i hi j hjS hseq hlam)
    rw [div_mul_eq_mul_div, le_div_iff₀ hΛ0, one_mul]
    exact h1
  · obtain ⟨j, hjS, hseq, hlam⟩ := hj i hi
    have h1 := hlarge i hi j hjS hseq hlam
    -- Cauchy's estimate for the part that comes from the Wronskians
    set e : ℂ → ℂ := fun y => rr (seq W.cII) (n₀ + i) y - (derivative (quadPoly j)).eval y with he
    have hball : ∀ y ∈ closedBall x (W.c / 4 * t), |‖y‖ - t| ≤ W.c / 2 * t := fun y hy => by
      rw [mem_closedBall, dist_eq_norm] at hy
      calc |‖y‖ - t| = |(‖y‖ - ‖x‖) + (‖x‖ - t)| := by congr 1; ring
        _ ≤ |‖y‖ - ‖x‖| + |‖x‖ - t| := abs_add_le _ _
        _ ≤ W.c / 4 * t + W.c / 4 * t := add_le_add ((abs_norm_sub_norm_le _ _).trans hy) hx
        _ = _ := by ring
    have hrd : ∀ y ∈ closedBall x (W.c / 4 * t), DifferentiableAt ℂ (rr (seq W.cII) (n₀ + i)) y := fun y hy =>
      (analyticOnNhd_rr (n := W.n + W.m) (by omega) y
        (W.good_cII (notMem_Z_of_regular ht hreg (hball y hy)))).differentiableAt
    have hed : ∀ y ∈ closedBall x (W.c / 4 * t), DifferentiableAt ℂ e y := fun y hy =>
      (hrd y hy).sub (derivative (quadPoly j)).differentiableAt
    have hpos : 0 < W.c / 4 * t := by positivity
    have h2 : ‖deriv e x‖ ≤ 8 * W.K ^ 15 / t / (W.c / 4 * t) := by
      refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hpos ?_ fun y hy => ?_
      · refine DifferentiableOn.diffContOnCl fun y hy => (hed y ?_).differentiableWithinAt
        rwa [closure_ball _ hpos.ne'] at hy
      · have h3 := norm_rr_sub_le ht hreg (hball y (sphere_subset_closedBall hy)) (i := n₀ + i) (by omega)
        rwa [hseq, show (Code.term (.inl j)).expo = quadPoly j from rfl] at h3
    have h4 : deriv (rr (seq W.cII) (n₀ + i)) x = deriv e x + 2 * j.2 := by
      have h5 : HasDerivAt (fun y : ℂ => (derivative (quadPoly j)).eval y) (2 * j.2) x := by
        have h6 : (fun y : ℂ => (derivative (quadPoly j)).eval y) = fun y => j.1 + 2 * j.2 * y := by
          ext y; exact eval_derivative_quadPoly j y
        rw [h6]
        simpa using ((hasDerivAt_id x).const_mul (2 * j.2)).const_add j.1
      have h7 : HasDerivAt e (deriv (rr (seq W.cII) (n₀ + i)) x - 2 * j.2) x :=
        (hrd x (mem_closedBall_self hpos.le)).hasDerivAt.sub h5
      rw [h7.deriv]
      ring
    have h8 : t ^ 2 * (2 * ‖j.2‖) ≤ lam j t := by
      calc t ^ 2 * (2 * ‖j.2‖) = 2 * t ^ 2 * ‖j.2‖ := by ring
        _ ≤ _ := le_max_right _ _
    have h9 : ‖deriv (rr (seq W.cII) (n₀ + i)) x‖ ≤ 2 * lam j t / t ^ 2 := by
      rw [h4]
      calc ‖deriv e x + 2 * j.2‖ ≤ 8 * W.K ^ 15 / t / (W.c / 4 * t) + 2 * ‖j.2‖ := by
            refine (norm_add_le _ _).trans (add_le_add h2 (le_of_eq ?_))
            rw [norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num]
        _ = (32 * W.K ^ 28 + t ^ 2 * (2 * ‖j.2‖)) / t ^ 2 := by rw [c]; field_simp; ring
        _ ≤ _ := by gcongr; linarith [pow_pos hK 28]
    calc ‖deriv (rr (seq W.cII) (n₀ + i)) x‖ ≤ 2 * lam j t / t ^ 2 := h9
      _ ≤ 2 * (12 * W.K ^ 13 * t * ‖rr (seq W.cII) (n₀ + i) x‖) / t ^ 2 := by gcongr
      _ = _ := by field_simp; ring

/-- The coefficients that belong to active terms are bounded. -/
lemma norm_rr_act_le {R t : ℝ} (hR : 1 ≤ R) (hRK : 8 * W.K ^ 15 ≤ R ^ 2) (ht : 0 < t) (htR : t ≤ R * W.lo)
    (hreg : Regular W.Z (W.c / 2) t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 2 * t) {i : ℕ} (hi : i < W.n) :
    ‖rr (seq W.cII) i x‖ ≤ 4 * R ^ 2 / t := by
  have hc2 := W.c_le_half
  obtain ⟨j, hj, hseq⟩ := W.seq_cII_act hi
  have h1 := norm_rr_sub_le ht hreg hx (i := i) (by omega)
  rw [hseq, show (Code.term (.inl j)).expo = quadPoly j from rfl] at h1
  have hx2 : ‖x‖ ≤ 2 * t := by
    have := (abs_le.1 hx).2
    nlinarith
  have h2 := norm_derivative_le j ht hx2
  have h3 : lam j t ≤ R ^ 2 := by
    calc lam j t ≤ lam j (R * W.lo) := lam_mono j ht.le htR
      _ ≤ R ^ 2 * lam j W.lo := lam_mul_le j hR W.lo_pos.le
      _ ≤ R ^ 2 * 1 := mul_le_mul_of_nonneg_left (W.mem_act.1 hj).2.1 (by positivity)
      _ = _ := mul_one _
  calc ‖rr (seq W.cII) i x‖ = ‖(rr (seq W.cII) i x - (derivative (quadPoly j)).eval x) + (derivative (quadPoly j)).eval x‖ := by
        congr 1; ring
    _ ≤ 8 * W.K ^ 15 / t + (1 + 2) * lam j t / t := (norm_add_le _ _).trans (add_le_add h1 h2)
    _ = (8 * W.K ^ 15 + 3 * lam j t) / t := by ring
    _ ≤ _ := by gcongr; linarith

end Win

end GaussianCount
