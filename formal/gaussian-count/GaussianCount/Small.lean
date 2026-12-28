module

public import GaussianCount.Fast

/-!
# A function that is small on a short interval, and the highest monomial (Lemmas 4.2 and 4.3)
-/

@[expose] public section

open Polynomial Set Metric MeasureTheory

namespace GaussianCount

namespace Win

variable {W : Win}

/-- The logarithmic derivative of `v`, from the one of `P v`. -/
lemma norm_deriv_op_le {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ}
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {t : ℝ} (ht : 0 < t)
    (hreg : Regular W.Z (W.c / 2) t) {x : ℂ} (hx : |‖x‖ - t| ≤ W.c / 2 * t) (hlog : ‖deriv Ψ x‖ ≤ 80 * W.K ^ 62 / t * ‖Ψ x‖) :
    ‖deriv (op (seq W.cII) W.n u) x‖ ≤ W.K ^ 69 / t * ‖op (seq W.cII) W.n u x‖ := by
  have hK := W.K_pos
  have hxZ := notMem_Z_of_regular ht hreg hx
  have hgood := W.good_n hxZ
  have hP := W.P_eval_ne_zero hxZ
  have hP0 : 0 < ‖W.P.eval x‖ := norm_pos_iff.2 hP
  set v := op (seq W.cII) W.n u with hv
  have hvd : DifferentiableAt ℂ v x :=
    (analyticOnNhd_op (t := seq W.cII) (n := W.n) (fun y _ => hu.differentiable.analyticAt y) x hgood).differentiableAt
  have h1 : deriv Ψ x = (derivative W.P).eval x * v x + W.P.eval x * deriv v x := by
    have h2 : Ψ =ᶠ[nhds x] fun y => W.P.eval y * v y := by
      filter_upwards [(isOpen_good (seq W.cII) W.n).mem_nhds hgood] with y hy using hΨP y hy
    rw [h2.deriv_eq]
    exact ((W.P.hasDerivAt x).mul hvd.hasDerivAt).deriv
  have h3 : ‖(derivative W.P).eval x‖ ≤ 2 * W.K ^ 15 / t * ‖W.P.eval x‖ := by
    have h4 := norm_logDeriv_le (U := W.P) (mul_pos (half_pos W.c_pos) ht) fun z hz => dist_ge hreg hx z (W.P_roots hz)
    rw [norm_div, div_le_iff₀ hP0] at h4
    refine h4.trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    have h5 : (W.P.natDegree : ℝ) ≤ W.K ^ 2 := by
      calc (W.P.natDegree : ℝ) ≤ (W.n : ℝ) ^ 2 := by exact_mod_cast W.natDegree_P_le
        _ ≤ _ := pow_le_pow_left₀ (Nat.cast_nonneg _) W.n_le 2
    calc (W.P.natDegree : ℝ) / (W.c / 2 * t) ≤ W.K ^ 2 / (W.c / 2 * t) := by
          have := W.c_pos
          gcongr
      _ = _ := by rw [c]; field_simp
  rw [hΨP x hgood, norm_mul, h1] at hlog
  have h6 : ‖W.P.eval x‖ * ‖deriv v x‖ ≤ ‖W.P.eval x‖ * (W.K ^ 69 / t * ‖v x‖) := by
    calc ‖W.P.eval x‖ * ‖deriv v x‖ = ‖((derivative W.P).eval x * v x + W.P.eval x * deriv v x) - (derivative W.P).eval x * v x‖ := by
          rw [← norm_mul]; congr 1; ring
      _ ≤ 80 * W.K ^ 62 / t * (‖W.P.eval x‖ * ‖v x‖) + 2 * W.K ^ 15 / t * ‖W.P.eval x‖ * ‖v x‖ := by
          refine (norm_sub_le _ _).trans (add_le_add hlog ?_)
          rw [norm_mul]
          exact mul_le_mul_of_nonneg_right h3 (norm_nonneg _)
      _ = ‖W.P.eval x‖ * ((80 * W.K ^ 62 + 2 * W.K ^ 15) / t * ‖v x‖) := by ring
      _ ≤ _ := by
          have h7 : W.K ^ 15 ≤ W.K ^ 62 := pow_le_pow_right₀ W.one_le_K (by norm_num)
          have h8 : 80 * W.K ^ 62 + 2 * W.K ^ 15 ≤ W.K ^ 69 :=
            (by linarith : _ ≤ 82 * W.K ^ 62).trans (num_mul_pow_le W.two_le_K 7 (by norm_num) (by norm_num))
          gcongr
  exact le_of_mul_le_mul_left h6 hP0

/-- **Lemma 4.2** for the list (II): the value of `v` at a point is bounded by the integral of a function that differs from
`u` by active and fast terms. -/
theorem norm_op_le_integral {u w : ℂ → ℂ} (hu : W.IsSlow u) (hw : Differentiable ℂ w)
    (huw : ∀ x ∈ good (seq W.cII) (W.n + W.m), op (seq W.cII) (W.n + W.m) w x = op (seq W.cII) (W.n + W.m) u x) {Ψ : ℂ → ℂ}
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {R x₀ t : ℝ} (ht : 0 < t) (hx₀ : |x₀| = t)
    (hlo : W.K ^ 103 * W.lo ≤ t) (hR : W.K ^ 38 ≤ R) (htR : t ≤ R * W.lo) (hreg : Regular W.Z (W.c / 2) t)
    (hlog : ∀ y : ℂ, |‖y‖ - t| ≤ W.w / 2 * t → ‖deriv Ψ y‖ ≤ 80 * W.K ^ 62 / t * ‖Ψ y‖) :
    ‖op (seq W.cII) W.n u x₀‖ * t ^ (W.n + 1)
      ≤ W.K ^ 81 * (8 * R ^ 2) ^ W.n * ∫ x in (x₀ - t / W.K ^ 74)..(x₀ + t / W.K ^ 74), ‖w x‖ := by
  have hK := W.K_pos
  have hK1 := W.one_le_K
  have hK2 := W.two_le_K
  have hR1 : 1 ≤ R := (one_le_pow₀ hK1).trans hR
  set ρ : ℝ := t / W.K ^ 74 with hρ
  have hρ0 : 0 < ρ := by positivity
  have hball : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), |‖z‖ - t| ≤ 2 * ρ := fun z hz => by
    rw [mem_ball, dist_eq_norm] at hz
    have h1 := abs_norm_sub_norm_le z (x₀ : ℂ)
    rw [Complex.norm_real, Real.norm_eq_abs, hx₀] at h1
    exact h1.trans hz.le
  have hρw : 2 * ρ ≤ W.w / 2 * t := by
    have h1 : 4 * W.K ^ 35 ≤ W.K ^ 74 := num_mul_pow_le hK2 2 (by norm_num) (by norm_num)
    have h2 : 2 * ρ = 2 * t / W.K ^ 74 := by rw [hρ]; ring
    have h3 : W.w / 2 * t = t / (2 * W.K ^ 35) := by rw [Win.w]; field_simp
    rw [h2, h3, div_le_div_iff₀ (by positivity) (by positivity)]
    calc 2 * t * (2 * W.K ^ 35) = t * (4 * W.K ^ 35) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h1 ht.le
  have hρc : 2 * ρ ≤ W.c / 4 * t := by
    have h1 : 8 * W.K ^ 13 ≤ W.K ^ 74 := num_mul_pow_le hK2 3 (by norm_num) (by norm_num)
    have h2 : 2 * ρ = 2 * t / W.K ^ 74 := by rw [hρ]; ring
    have h3 : W.c / 4 * t = t / (4 * W.K ^ 13) := by rw [Win.c]; field_simp
    rw [h2, h3, div_le_div_iff₀ (by positivity) (by positivity)]
    calc 2 * t * (4 * W.K ^ 13) = t * (8 * W.K ^ 13) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h1 ht.le
  have hρc2 : 2 * ρ ≤ W.c / 2 * t := hρc.trans (by nlinarith [mul_pos W.c_pos ht])
  have hgood : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), z ∈ good (seq W.cII) (W.n + W.m) := fun z hz =>
    W.good_cII (notMem_Z_of_regular ht hreg ((hball z hz).trans hρc2))
  have hnm : ((W.n : ℝ) + W.m + 1) ≤ W.K := by unfold Win.K; exact_mod_cast W.length_cII_le
  have hnm0 : (0 : ℝ) ≤ (W.n : ℝ) + W.m + 1 := by positivity
  have hfast : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ),
      FastAt (fun i => rr (seq W.cII) (W.n + i)) W.m (12 * W.K ^ 13 * t / W.K ^ 103) (24 * W.K ^ 13 / t) z := by
    refine fun z hz => fastAt le_rfl (num_mul_pow_le hK2 7 (by norm_num) (by norm_num)) ht hreg (fun i hi => ?_)
      ((hball z hz).trans hρc)
    obtain ⟨j, hj, hseq⟩ := W.seq_cII_fast hi
    refine ⟨j, (W.mem_fast.1 hj).1, hseq, ?_⟩
    calc W.K ^ 103 = W.K ^ 103 * 1 := (mul_one _).symm
      _ ≤ W.K ^ 103 * lam j W.lo := mul_le_mul_of_nonneg_left (W.mem_fast.1 hj).2.le (by positivity)
      _ ≤ lam j (W.K ^ 103 * W.lo) := mul_lam_le j (one_le_pow₀ hK1)
      _ ≤ _ := lam_mono j (mul_nonneg (by positivity) W.lo_pos.le) hlo
  have hRK : 8 * W.K ^ 15 ≤ R ^ 2 := by
    calc 8 * W.K ^ 15 ≤ W.K ^ 76 := num_mul_pow_le hK2 3 (by norm_num) (by norm_num)
      _ = (W.K ^ 38) ^ 2 := by ring
      _ ≤ _ := pow_le_pow_left₀ (by positivity) hR 2
  have hsmall : (W.m : ℝ) * (12 * W.K ^ 13 * t / W.K ^ 103 * (W.m * (24 * W.K ^ 13 / t))
      + 12 * W.K ^ 13 * t / W.K ^ 103 * (2 * ((W.n : ℝ) + W.m + 1) ^ 2 / ρ)) ≤ 1 / 200 := by
    have hm := W.m_le
    have hm0 : (0 : ℝ) ≤ W.m := Nat.cast_nonneg _
    calc _ ≤ W.K * (12 * W.K ^ 13 * t / W.K ^ 103 * (W.K * (24 * W.K ^ 13 / t))
          + 12 * W.K ^ 13 * t / W.K ^ 103 * (2 * W.K ^ 2 / ρ)) := by gcongr
      _ = (288 * W.K ^ 28 + 24 * W.K ^ 90) / W.K ^ 103 := by rw [hρ]; field_simp; ring
      _ ≤ 1 / 200 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        have h1 : 288 * W.K ^ 28 ≤ W.K ^ 90 := num_mul_pow_le hK2 9 (by norm_num) (by norm_num)
        have h2 : 5000 * W.K ^ 90 ≤ W.K ^ 103 := num_mul_pow_le hK2 13 (by norm_num) (by norm_num)
        linarith
  have hmain := elimination (r := rr (seq W.cII)) (n := W.n) (m := W.m) (B := 4 * R ^ 2 / t) (x₀ := x₀) (ρ := ρ) (u := u) (w := w)
    hρ0 (by positivity) (by positivity) (by positivity) hfast (fun z hz i hi =>
      ⟨analyticOnNhd_rr (n := W.n + W.m) (by omega) z (hgood z hz),
        norm_rr_act_le hR1 hRK ht htR hreg ((hball z hz).trans hρc2) hi⟩) hsmall (fun z _ => hu.differentiable.analyticAt z)
    (fun z _ => hw.analyticAt z) (fun z hz => by rw [← op_eq_iter, ← op_eq_iter]; exact huw z (hgood z hz)) (fun z hz => by
      rw [← op_eq_iter]
      refine norm_sub_le_of_logDeriv (L := W.K ^ 69 / t) (r := 2 * ρ) (by positivity) ?_ (fun y hy => ?_) (fun y hy => ?_) hz
      · have h1 : W.K ^ 69 / t * (2 * ρ) = 2 * W.K ^ 69 / W.K ^ 74 := by rw [hρ]; field_simp
        rw [h1, div_le_div_iff₀ (by positivity) (by norm_num)]
        have := num_mul_pow_le hK2 (a := 32) 5 (by norm_num) (p := 69) (q := 74) (by norm_num)
        linarith
      · exact (analyticOnNhd_op (t := seq W.cII) (n := W.n) (fun y _ => hu.differentiable.analyticAt y) y
          (W.good_n (notMem_Z_of_regular ht hreg ((hball y hy).trans hρc2)))).differentiableAt
      · exact norm_deriv_op_le hu hΨP ht hreg ((hball y hy).trans hρc2) (hlog y ((hball y hy).trans hρw)))
  rw [← op_eq_iter] at hmain
  have hI : 0 ≤ ∫ x in (x₀ - ρ)..(x₀ + ρ), ‖w x‖ :=
    intervalIntegral.integral_nonneg (by linarith) fun _ _ => norm_nonneg _
  have e1 : 40 * ((W.n : ℝ) + W.m + 1) / ρ ≤ W.K ^ 81 / t := by
    calc 40 * ((W.n : ℝ) + W.m + 1) / ρ ≤ 40 * W.K / ρ := by gcongr
      _ = 40 * W.K ^ 75 / t := by rw [hρ]; field_simp
      _ ≤ _ := by gcongr; exact num_mul_pow_le hK2 6 (by norm_num) (by norm_num)
  have e2 : 4 * R ^ 2 / t + 2 * ((W.n : ℝ) + W.m + 1) ^ 2 / ρ ≤ 8 * R ^ 2 / t := by
    have h1 : W.K ^ 76 ≤ R ^ 2 := by
      calc W.K ^ 76 = (W.K ^ 38) ^ 2 := by ring
        _ ≤ _ := pow_le_pow_left₀ (by positivity) hR 2
    calc 4 * R ^ 2 / t + 2 * ((W.n : ℝ) + W.m + 1) ^ 2 / ρ ≤ 4 * R ^ 2 / t + 2 * W.K ^ 2 / ρ := by gcongr
      _ = (4 * R ^ 2 + 2 * W.K ^ 76) / t := by rw [hρ]; field_simp
      _ ≤ _ := by gcongr; nlinarith [sq_nonneg R]
  calc ‖op (seq W.cII) W.n u x₀‖ * t ^ (W.n + 1)
      ≤ (W.K ^ 81 / t * (8 * R ^ 2 / t) ^ W.n * ∫ x in (x₀ - ρ)..(x₀ + ρ), ‖w x‖) * t ^ (W.n + 1) := by
        refine mul_le_mul_of_nonneg_right (hmain.trans ?_) (by positivity)
        gcongr
    _ = _ := by rw [div_pow, pow_succ]; field_simp; ring

/-! ### The highest monomial -/

/-- The function `x ^ s` after the operator, times `P`, is the polynomial `Q`. -/
lemma P_mul_op_pow {x : ℂ} (hx : x ∉ W.Z) :
    W.P.eval x * op (seq W.cII) W.n (fun y => y ^ W.s) x = W.Q.eval x := by
  have h1 := wr_mul_op_fn (t := seq W.cII) (n := W.n) ⟨X ^ W.s, 0⟩ (W.good_n hx)
  have h2 : Term.fn ⟨X ^ W.s, 0⟩ = fun y : ℂ => y ^ W.s := by
    ext y
    simp [Term.fn]
  have h3 : wr (Function.update (seq W.cII) W.n ⟨X ^ W.s, 0⟩) (W.n + 1) = W.Q := by
    refine wr_congr fun i hi => ?_
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
    · rw [Function.update_of_ne h.ne, W.seq_cII_eq h, W.seq_cQ_eq h]
    · rw [Function.update_self]
      have h4 := seq_append_right (l := W.cA) (l' := [.inr W.s]) 0
      rw [length_cA, add_zero] at h4
      rw [show seq W.cQ W.n = _ from h4, seq_of_lt (by simp)]
      rfl
  rw [h2, h3] at h1
  simpa [P] using h1

/-- At a radius at which all active terms are large, the operator does not make `x ^ s` small. -/
theorem op_pow_large {T : ℝ} (hT : W.K ^ 103 * W.hi ≤ T) (hreg : Regular W.Z (W.c / 2) T) :
    T ^ W.s ≤ 2 * (T ^ W.n * ‖op (seq W.cII) W.n (fun y => y ^ W.s) (T : ℂ)‖) := by
  have hK := W.K_pos
  have hK1 := W.one_le_K
  have hK2 := W.two_le_K
  have hc := W.c_pos
  have hh : 0 < W.hi := W.lo_pos.trans_le W.lo_le
  have hT0 : 0 < T := (by positivity : 0 < W.K ^ 103 * W.hi).trans_le hT
  have hnT : ‖(T : ℂ)‖ = T := by rw [Complex.norm_real, Real.norm_of_nonneg hT0.le]
  set Δ : ℝ := W.c / 4 * T with hΔ
  have hΔ0 : 0 < Δ := by positivity
  set θ : ℝ := 12 * W.K ^ 13 * T / W.K ^ 103 with hθ
  set η : ℝ := 24 * W.K ^ 13 / T with hη
  have hnb : ∀ z ∈ nb {(T : ℂ)} Δ, |‖z‖ - T| ≤ Δ := by
    rintro z ⟨y, hy, hz⟩
    rw [mem_singleton_iff.1 hy] at hz
    have h1 := abs_norm_sub_norm_le z (T : ℂ)
    rw [hnT] at h1
    exact h1.trans hz
  have hfast : ∀ z ∈ nb {(T : ℂ)} Δ, FastAt (rr (seq W.cII)) W.n θ η z := by
    intro z hz
    have h1 := fastAt (W := W) (n₀ := 0) (m₀ := W.n) (Λ := W.K ^ 103) (t := T) (by omega)
      (num_mul_pow_le hK2 7 (by norm_num) (by norm_num)) hT0 hreg (fun i hi => ?_) (hnb z hz)
    · simpa only [zero_add] using h1
    · obtain ⟨j, hj, hseq⟩ := W.seq_cII_act hi
      refine ⟨j, (W.mem_act.1 hj).1, by rw [zero_add]; exact hseq, ?_⟩
      calc W.K ^ 103 = W.K ^ 103 * 1 := (mul_one _).symm
        _ ≤ W.K ^ 103 * lam j W.hi := mul_le_mul_of_nonneg_left (W.mem_act.1 hj).2.2 (by positivity)
        _ ≤ lam j (W.K ^ 103 * W.hi) := mul_lam_le j (one_le_pow₀ hK1)
        _ ≤ _ := lam_mono j (by positivity) hT
  have hs : (W.s : ℝ) ≤ W.K := by unfold Win.K; exact_mod_cast W.s_le
  have hG : ∀ z ∈ nb {(T : ℂ)} Δ, ‖z ^ W.s‖ ≤ (1 + 1 / 100) * T ^ W.s := by
    intro z hz
    have h1 : ‖z‖ ≤ (1 + W.c / 4) * T := by
      have := (abs_le.1 (hnb z hz)).2
      linarith
    have h2 : (1 + W.c / 4) ^ W.s ≤ 1 + 1 / 100 := by
      refine pow_sub_one_le (by positivity) ?_
      calc (W.s : ℝ) * (W.c / 4) ≤ W.K * (W.c / 4) := by gcongr
        _ = W.K / (4 * W.K ^ 13) := by rw [Win.c]; field_simp
        _ ≤ 1 / 200 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]
          have := num_mul_pow_le hK2 (a := 50) 6 (by norm_num) (p := 1) (q := 13) (by norm_num)
          rw [pow_one] at this
          linarith
    calc ‖z ^ W.s‖ = ‖z‖ ^ W.s := norm_pow _ _
      _ ≤ ((1 + W.c / 4) * T) ^ W.s := pow_le_pow_left₀ (norm_nonneg _) h1 _
      _ = (1 + W.c / 4) ^ W.s * T ^ W.s := mul_pow _ _ _
      _ ≤ _ := mul_le_mul_of_nonneg_right h2 (by positivity)
  have hq : (1 + θ * (W.n * η) + θ * (W.n / Δ)) ^ W.n - 1 ≤ 1 / 100 := by
    have h1 : (1 + (θ * (W.n * η) + θ * (W.n / Δ))) ^ W.n ≤ 1 + 1 / 100 := by
      refine pow_sub_one_le (by positivity) ?_
      have hn := W.n_le
      calc (W.n : ℝ) * (θ * (W.n * η) + θ * (W.n / Δ)) ≤ W.K * (θ * (W.K * η) + θ * (W.K / Δ)) := by gcongr
        _ = 336 * W.K ^ 28 / W.K ^ 103 := by rw [hθ, hη, hΔ, Win.c]; field_simp; ring
        _ ≤ 1 / 200 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]
          have := num_mul_pow_le hK2 (a := 67200) 17 (by norm_num) (p := 28) (q := 103) (by norm_num)
          linarith
    rw [← add_assoc] at h1
    linarith
  have hTn : (T : ℂ) ∈ nb {(T : ℂ)} Δ := subset_nb hΔ0.le (mem_singleton _)
  have hmain := iter_fast hΔ0 (by positivity) (by positivity) hfast (v := fun y => y ^ W.s)
    (fun z _ => (differentiable_pow (𝕜 := ℂ) W.s).analyticAt z) hG (mem_singleton (T : ℂ))
  rw [← op_eq_iter] at hmain
  set I := op (seq W.cII) W.n (fun y => y ^ W.s) (T : ℂ) with hI
  set l := lead (rr (seq W.cII)) W.n (T : ℂ) with hl
  have hTs : 0 < T ^ W.s := by positivity
  have h1 : ‖I / l - (T : ℂ) ^ W.s‖ ≤ T ^ W.s / 2 := by
    refine hmain.trans ?_
    calc _ ≤ 1 / 100 * ((1 + 1 / 100) * T ^ W.s) := mul_le_mul_of_nonneg_right hq (by positivity)
      _ ≤ _ := by linarith
  have h2 : T ^ W.s / 2 ≤ ‖I / l‖ := by
    have h3 : T ^ W.s ≤ ‖I / l‖ + ‖I / l - (T : ℂ) ^ W.s‖ := by
      calc T ^ W.s = ‖I / l - (I / l - (T : ℂ) ^ W.s)‖ := by rw [sub_sub_cancel, norm_pow, hnT]
        _ ≤ _ := norm_sub_le _ _
    linarith
  have hl0 : 0 < ‖l‖ := norm_pos_iff.2 ((hfast _ hTn).lead_ne_zero le_rfl)
  have h4 : 1 ≤ T ^ W.n * ‖l‖ := by
    have h5 : T ^ W.n * ‖l‖ = ∏ j ∈ Finset.range W.n, T * ‖rr (seq W.cII) j (T : ℂ)‖ := by
      rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, hl, lead, norm_prod]
      simp only [norm_neg]
    rw [h5]
    refine Finset.one_le_prod₀ fun j hj => ?_
    have hθT : θ ≤ T := by
      rw [hθ, div_le_iff₀ (by positivity)]
      calc 12 * W.K ^ 13 * T = T * (12 * W.K ^ 13) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (num_mul_pow_le hK2 4 (by norm_num) (by norm_num)) hT0.le
    exact ((hfast _ hTn).large j (Finset.mem_range.1 hj)).trans (mul_le_mul_of_nonneg_right hθT (norm_nonneg _))
  rw [norm_div, le_div_iff₀ hl0] at h2
  calc T ^ W.s ≤ T ^ W.s * (T ^ W.n * ‖l‖) := le_mul_of_one_le_right hTs.le h4
    _ = 2 * (T ^ W.n * (T ^ W.s / 2 * ‖l‖)) := by ring
    _ ≤ _ := by gcongr

/-- **Lemma 4.3**: a lower bound for `x ^ s` after the operator, at a small radius. -/
theorem op_pow_lower {t₀ T a : ℝ} (ht₀ : 0 < t₀) (hT : W.K ^ 103 * W.hi ≤ T) (h₀ : Regular W.Z (W.c / 2) t₀)
    (hreg : Regular W.Z (W.c / 2) T) (ha : 1 ≤ a) (htT : t₀ ≤ T) (hTa : T ≤ a * t₀) {x : ℂ} (hx : ‖x‖ = t₀) :
    t₀ ^ W.s ≤ 2 * a ^ W.n * (8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (8 * W.K ^ 13) ^ (W.n ^ 2)
      * (t₀ ^ W.n * ‖op (seq W.cII) W.n (fun y => y ^ W.s) x‖) := by
  have hK := W.K_pos
  have hK1 := W.one_le_K
  have hc := W.c_pos
  have hc2 := W.c_le_half
  have hT0 : 0 < T := ht₀.trans_le htT
  have hnT : ‖(T : ℂ)‖ = T := by rw [Complex.norm_real, Real.norm_of_nonneg hT0.le]
  have hx' : |‖x‖ - t₀| ≤ W.c / 2 * t₀ := by rw [hx, sub_self, abs_zero]; positivity
  have hT' : |‖(T : ℂ)‖ - T| ≤ W.c / 2 * T := by rw [hnT, sub_self, abs_zero]; positivity
  have hxZ := notMem_Z_of_regular ht₀ h₀ hx'
  have hTZ := notMem_Z_of_regular hT0 hreg hT'
  have hK13 : (1 : ℝ) ≤ W.K ^ 13 := one_le_pow₀ hK1
  have hQ : ‖W.Q.eval (T : ℂ)‖ ≤ (8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * ‖W.Q.eval x‖ := by
    refine (h₀.norm_eval_le ht₀ (half_pos hc) (by linarith) (U := W.Q) (fun z hz => W.mem_Z_of_root_Q hz) hx' (a := a)
      (by linarith) (by rw [hnT]; exact hTa)).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    have h1 : (a + 3) / (W.c / 2) ≤ 8 * a * W.K ^ 13 := by
      have h2 : (a + 3) / (W.c / 2) = 2 * (a + 3) * W.K ^ 13 := by rw [Win.c]; field_simp
      rw [h2]
      exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    calc ((a + 3) / (W.c / 2)) ^ W.Q.natDegree ≤ (8 * a * W.K ^ 13) ^ W.Q.natDegree := pow_le_pow_left₀ (by positivity) h1 _
      _ ≤ _ := pow_le_pow_right₀ (by nlinarith) W.natDegree_Q_le
  have hP : ‖W.P.eval x‖ ≤ (8 * W.K ^ 13) ^ (W.n ^ 2) * ‖W.P.eval (T : ℂ)‖ := by
    refine (hreg.norm_eval_le hT0 (half_pos hc) (by linarith) (U := W.P) (fun z hz => W.P_roots hz) hT' (a := 1)
      (by norm_num) (by rw [hx, one_mul]; exact htT)).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    have h2 : (1 + 3) / (W.c / 2) = 8 * W.K ^ 13 := by rw [Win.c]; field_simp; norm_num
    rw [h2]
    exact pow_le_pow_right₀ (by linarith) W.natDegree_P_le
  have hPT : 0 < ‖W.P.eval (T : ℂ)‖ := norm_pos_iff.2 (W.P_eval_ne_zero hTZ)
  set vT := ‖op (seq W.cII) W.n (fun y => y ^ W.s) (T : ℂ)‖ with hvT
  set vx := ‖op (seq W.cII) W.n (fun y => y ^ W.s) x‖ with hvx
  have hvx0 : 0 ≤ vx := norm_nonneg _
  have h1 : vT ≤ (8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (8 * W.K ^ 13) ^ (W.n ^ 2) * vx := by
    rw [← P_mul_op_pow hTZ, ← P_mul_op_pow hxZ, norm_mul, norm_mul] at hQ
    refine le_of_mul_le_mul_left ?_ hPT
    calc ‖W.P.eval (T : ℂ)‖ * vT ≤ (8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (‖W.P.eval x‖ * vx) := hQ
      _ ≤ (8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * ((8 * W.K ^ 13) ^ (W.n ^ 2) * ‖W.P.eval (T : ℂ)‖ * vx) := by gcongr
      _ = _ := by ring
  calc t₀ ^ W.s ≤ T ^ W.s := pow_le_pow_left₀ ht₀.le htT _
    _ ≤ 2 * (T ^ W.n * vT) := op_pow_large hT hreg
    _ ≤ 2 * ((a * t₀) ^ W.n * ((8 * a * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (8 * W.K ^ 13) ^ (W.n ^ 2) * vx)) := by gcongr
    _ = _ := by rw [mul_pow a t₀]; ring

end Win

end GaussianCount
