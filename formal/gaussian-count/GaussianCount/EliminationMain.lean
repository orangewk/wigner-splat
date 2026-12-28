module

public import GaussianCount.Elimination

/-!
# Lemma 4.2 of the paper

`elimination`: the value at `x₀` of the function `v = (∂ - r_{n-1}) ⋯ (∂ - r_0) u` is bounded by the integral of `‖w‖`
over a short interval around `x₀`, if all operators together give the same function for `u` and `w`, the first `n`
coefficients are bounded, the others are large, and `v` is almost constant near `x₀`.
-/

@[expose] public section

open Set Metric MeasureTheory

namespace GaussianCount

lemma pow_sub_one_le {q : ℝ} (hq : 0 ≤ q) {m : ℕ} (h : m * q ≤ 1 / 200) : (1 + q) ^ m ≤ 1 + 1 / 100 := by
  have h1 : (1 + q) ^ m ≤ Real.exp (m * q) := by
    rw [Real.exp_nat_mul]
    exact pow_le_pow_left₀ (by linarith) (by linarith [Real.add_one_le_exp q]) m
  have h2 : Real.exp (m * q) ≤ Real.exp (1 / 200) := Real.exp_le_exp.2 h
  have h3 : Real.exp (1 / 200) ≤ 1 + 1 / 100 := by
    have h4 := Real.exp_bound' (x := 1 / 200) (by norm_num) (by norm_num) (n := 2) (by norm_num)
    refine h4.trans ?_
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

theorem elimination {r : ℕ → ℂ → ℂ} {n m : ℕ} {θ η B x₀ ρ : ℝ} (hρ : 0 < ρ) (hη : 0 ≤ η) (hθ : 0 ≤ θ) (hB : 0 ≤ B)
    (hfast : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), FastAt (fun i => r (n + i)) m θ η z)
    (hact : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), ∀ i < n, AnalyticAt ℂ (r i) z ∧ ‖r i z‖ ≤ B)
    (hsmall : m * (θ * (m * η) + θ * (2 * (n + m + 1) ^ 2 / ρ)) ≤ 1 / 200) {u w : ℂ → ℂ}
    (hu : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), AnalyticAt ℂ u z) (hw : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), AnalyticAt ℂ w z)
    (huw : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), iter r (n + m) w z = iter r (n + m) u z)
    (hv : ∀ z ∈ ball (x₀ : ℂ) (2 * ρ), ‖iter r n u z - iter r n u x₀‖ ≤ 14 / 100 * ‖iter r n u x₀‖) :
    ‖iter r n u x₀‖ ≤ 40 * (n + m + 1) / ρ * (B + 2 * (n + m + 1) ^ 2 / ρ) ^ n * ∫ x in (x₀ - ρ)..(x₀ + ρ), ‖w x‖ := by
  set N : ℕ := n + m + 1 with hN
  have hN0 : 0 < N := Nat.succ_pos _
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN0
  have hNr : ((n : ℝ) + m + 1) = N := by rw [hN]; push_cast; ring
  rw [hNr] at hsmall ⊢
  set U : Set ℂ := ball (x₀ : ℂ) (2 * ρ) with hU
  set l := lead (fun i => r (n + i)) m with hl
  set v := iter r n u with hvdef
  set V := ‖v x₀‖ with hV
  have hUo : IsOpen U := isOpen_ball
  have hr : ∀ i < n + m, AnalyticOnNhd ℂ (r i) U := by
    intro i hi z hz
    rcases lt_or_ge i n with h | h
    · exact (hact z hz i h).1
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
      exact (hfast z hz).analytic k (by omega)
  have hlan : AnalyticOnNhd ℂ l U := fun z hz => (hfast z hz).analyticAt_lead le_rfl
  have hl0 : ∀ z ∈ U, l z ≠ 0 := fun z hz => (hfast z hz).lead_ne_zero le_rfl
  have hvan : AnalyticOnNhd ℂ v U := analyticOnNhd_iter (fun i hi => hr i (by omega)) hu
  set b : ℂ → ℂ := fun z => (ρ : ℂ) ^ 2 - (z - x₀) ^ 2 with hb
  have hban : AnalyticOnNhd ℂ b U := fun z _ => by rw [hb]; fun_prop
  set φ : ℂ → ℂ := fun z => bump x₀ ρ N z / l z with hφ
  have hφeq : ∀ z ∈ U, φ z = b z ^ (1 + (n + m)) * (l z)⁻¹ := fun z _ => by
    rw [hφ]
    simp only [bump, hN, hb, div_eq_mul_inv]
    rw [add_comm 1 (n + m)]
  have hφan : AnalyticOnNhd ℂ φ U := fun z hz => by
    have h1 : AnalyticAt ℂ (bump x₀ ρ N) z := by unfold bump; fun_prop
    exact h1.div (hlan z hz) (hl0 z hz)
  have hIcc : ∀ x ∈ uIcc (x₀ - ρ) (x₀ + ρ), x ∈ Icc (x₀ - ρ) (x₀ + ρ) := fun x hx => by
    rwa [uIcc_of_le (by linarith)] at hx
  have hIU : ∀ x ∈ uIcc (x₀ - ρ) (x₀ + ρ), (x : ℂ) ∈ U := by
    intro x hx
    have hx' := hIcc x hx
    rw [hU, mem_ball, dist_eq_norm, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
    exact (abs_le.2 ⟨by linarith [hx'.1], by linarith [hx'.2]⟩ : |x - x₀| ≤ ρ).trans_lt (by linarith)
  -- the boundary terms vanish
  have hbd : ∀ j < n + m, adj r (n + m) φ j ((x₀ - ρ : ℝ) : ℂ) = 0 ∧ adj r (n + m) φ j ((x₀ + ρ : ℝ) : ℂ) = 0 := by
    intro j hj
    obtain ⟨k', -, h⟩ := adj_eq_pow_mul hUo hr hban (hlan.inv hl0) hφeq j hj.le
    have h1 : b ((x₀ - ρ : ℝ) : ℂ) = 0 := by rw [hb]; push_cast; ring
    have h2 : b ((x₀ + ρ : ℝ) : ℂ) = 0 := by rw [hb]; push_cast; ring
    have h3 : 1 + (n + m - j) ≠ 0 := by omega
    exact ⟨by rw [h _ (hIU _ left_mem_uIcc), h1, zero_pow h3, zero_mul], by rw [h _ (hIU _ right_mem_uIcc), h2, zero_pow h3, zero_mul]⟩
  have hint := integral_adj hr hφan hw hIU hbd (n + m) le_rfl
  rw [Nat.sub_self] at hint
  -- the bound for the transposed operators
  set J : Set ℂ := (fun x : ℝ => (x : ℂ)) '' Icc (x₀ - ρ) (x₀ + ρ) with hJ
  set Δ : ℝ := ρ / (2 * N) with hΔ
  have hΔ0 : 0 < Δ := by positivity
  have hΔρ : Δ < ρ := div_lt_self hρ (by linarith)
  have hΔN : Δ ≤ ρ / N := div_le_div_of_nonneg_left hρ.le (by positivity) (by linarith)
  have hJU : ∀ z ∈ nb J Δ, z ∈ U := by
    rintro z ⟨y, ⟨x, hx, rfl⟩, hz⟩
    rw [hU, mem_ball, dist_eq_norm]
    have h1 : ‖(x : ℂ) - x₀‖ ≤ ρ := by
      rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
      exact abs_le.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩
    calc ‖z - x₀‖ = ‖(z - x) + (x - x₀)‖ := by congr 1; ring
      _ ≤ ‖z - x‖ + ‖(x : ℂ) - x₀‖ := norm_add_le _ _
      _ < 2 * ρ := by linarith
  -- the number of operators divided by the width of the neighbourhood
  have hcount : ∀ k : ℕ, k ≤ N → (k : ℝ) / Δ ≤ 2 * N ^ 2 / ρ := by
    intro k hk
    have hk' : (k : ℝ) ≤ N := by exact_mod_cast hk
    rw [hΔ, div_div_eq_mul_div]
    exact div_le_div_of_nonneg_right (by nlinarith) hρ.le
  have hmq : ∀ k : ℕ, k ≤ N → (1 + θ * (m * η) + θ * (k / Δ)) ^ m ≤ 1 + 1 / 100 := by
    intro k hk
    rw [add_assoc]
    refine pow_sub_one_le (by positivity) (le_trans ?_ hsmall)
    exact mul_le_mul_of_nonneg_left (add_le_add le_rfl (mul_le_mul_of_nonneg_left (hcount k hk) hθ)) (Nat.cast_nonneg m)
  have hV0 : 0 ≤ V := norm_nonneg _
  -- the left-hand side
  set β : ℝ → ℝ := fun x => (ρ ^ 2 - (x - x₀) ^ 2) ^ N with hβ
  have hβ0 : ∀ x ∈ Icc (x₀ - ρ) (x₀ + ρ), 0 ≤ β x := fun x hx => bump_nonneg N hx
  set H : ℂ → ℂ := fun z => iter (fun i => r (n + i)) m v z / l z with hH
  have hHan : AnalyticOnNhd ℂ H U :=
    (analyticOnNhd_iter (fun i hi => hr (n + i) (by omega)) hvan).div hlan hl0
  have hvle : ∀ z ∈ U, ‖v z‖ ≤ 114 / 100 * V := fun z hz => by
    calc ‖v z‖ = ‖(v z - v x₀) + v x₀‖ := by congr 1; ring
      _ ≤ 14 / 100 * V + V := (norm_add_le _ _).trans (add_le_add (hv z hz) le_rfl)
      _ = _ := by ring
  have hHv : ∀ x ∈ Icc (x₀ - ρ) (x₀ + ρ), ‖H x - v x₀‖ ≤ 16 / 100 * V := by
    intro x hx
    have hxJ : (x : ℂ) ∈ J := ⟨x, hx, rfl⟩
    have h1 := iter_fast (J := J) hΔ0 hη hθ (v := v) (fun z hz => hfast z (hJU z hz)) (fun z hz => hvan z (hJU z hz))
      (fun z hz => hvle z (hJU z hz)) hxJ
    have h2 := hv x (hJU x (subset_nb hΔ0.le hxJ))
    calc ‖H x - v x₀‖ = ‖(H x - v x) + (v x - v x₀)‖ := by congr 1; ring
      _ ≤ (1 / 100) * (114 / 100 * V) + 14 / 100 * V := by
          refine (norm_add_le _ _).trans (add_le_add (h1.trans ?_) h2)
          exact mul_le_mul_of_nonneg_right (by linarith [hmq m (by omega)]) (by positivity)
      _ ≤ _ := by nlinarith
  have hcont : ∀ {f : ℂ → ℂ}, AnalyticOnNhd ℂ f U → ContinuousOn (fun x : ℝ => f x) (uIcc (x₀ - ρ) (x₀ + ρ)) := fun hf x hx =>
    ((hf x (hIU x hx)).continuousAt.comp Complex.continuous_ofReal.continuousAt).continuousWithinAt
  have hβc : Continuous β := by rw [hβ]; fun_prop
  have hle : x₀ - ρ ≤ x₀ + ρ := by linarith
  set I : ℝ := ∫ x in (x₀ - ρ)..(x₀ + ρ), β x with hI
  have hIge : 3 / 4 * ρ ^ (2 * N) * (ρ / N) ≤ I := integral_bump_ge hρ x₀ hN0
  have hI0 : 0 < I := lt_of_lt_of_le (by positivity) hIge
  have hlhs : ∫ x in (x₀ - ρ)..(x₀ + ρ), φ x * iter r (n + m) w x = ∫ x in (x₀ - ρ)..(x₀ + ρ), (β x : ℂ) * H x := by
    refine intervalIntegral.integral_congr fun x hx => ?_
    rw [huw x (hIU x hx), iter_add, hφ, hH, ← hvdef]
    simp only
    rw [bump_ofReal]
    ring
  have hlow : 84 / 100 * V * I ≤ ‖∫ x in (x₀ - ρ)..(x₀ + ρ), (β x : ℂ) * H x‖ := by
    have i1 : IntervalIntegrable (fun x : ℝ => (β x : ℂ) * H x) volume (x₀ - ρ) (x₀ + ρ) :=
      ((Complex.continuous_ofReal.comp hβc).continuousOn.mul (hcont hHan)).intervalIntegrable
    have i2 : IntervalIntegrable (fun x : ℝ => (β x : ℂ) * v x₀) volume (x₀ - ρ) (x₀ + ρ) :=
      ((Complex.continuous_ofReal.comp hβc).mul continuous_const).intervalIntegrable _ _
    have h1 : ∫ x in (x₀ - ρ)..(x₀ + ρ), (β x : ℂ) * v x₀ = (I : ℂ) * v x₀ := by
      rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_ofReal]
    have h2 : ‖∫ x in (x₀ - ρ)..(x₀ + ρ), ((β x : ℂ) * H x - (β x : ℂ) * v x₀)‖ ≤ ∫ x in (x₀ - ρ)..(x₀ + ρ), β x * (16 / 100 * V) := by
      refine intervalIntegral.norm_integral_le_of_norm_le hle ?_ ((hβc.mul continuous_const).intervalIntegrable _ _)
      refine Filter.Eventually.of_forall fun x hx => ?_
      have hx' : x ∈ Icc (x₀ - ρ) (x₀ + ρ) := ⟨hx.1.le, hx.2⟩
      rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hβ0 x hx')]
      exact mul_le_mul_of_nonneg_left (hHv x hx') (hβ0 x hx')
    rw [intervalIntegral.integral_sub i1 i2, h1, intervalIntegral.integral_mul_const, ← hI] at h2
    have h3 : ‖(I : ℂ) * v x₀‖ = I * V := by rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hI0.le]
    have h4 := norm_sub_norm_le ((I : ℂ) * v x₀) (∫ x in (x₀ - ρ)..(x₀ + ρ), (β x : ℂ) * H x)
    rw [norm_sub_rev, h3] at h4
    nlinarith
  -- the right-hand side
  set Q : ℝ := (B + 2 * N ^ 2 / ρ) ^ n with hQ
  have hQ0 : 0 ≤ Q := by positivity
  have hadj : ∀ x ∈ Icc (x₀ - ρ) (x₀ + ρ), ‖adj r (n + m) φ (n + m) x‖ ≤ (1 + 1 / 100) * Q * (21 * ρ ^ (2 * N)) := by
    intro x hx
    refine (norm_adj_le (J := J) hΔ0 hη hθ hB (fun z hz => hfast z (hJU z hz)) (fun z hz => hact z (hJU z hz))
      (fun z hz => hφan z (hJU z hz)) (G := 21 * ρ ^ (2 * N)) (fun z hz => ?_) ⟨x, hx, rfl⟩).trans ?_
    · have h1 : φ z * l z = bump x₀ ρ N z := div_mul_cancel₀ _ (hl0 z (hJU z hz))
      rw [h1]
      obtain ⟨y, ⟨x', hx', rfl⟩, hz'⟩ := hz
      exact norm_bump_le hρ hN0 hx' (hz'.trans hΔN)
    · refine mul_le_mul_of_nonneg_right (mul_le_mul (hmq _ (by omega)) ?_ (by positivity) (by norm_num)) (by positivity)
      exact pow_le_pow_left₀ (by positivity) (add_le_add le_rfl (hcount _ (by omega))) n
  have hup : ‖∫ x in (x₀ - ρ)..(x₀ + ρ), adj r (n + m) φ (n + m) x * iter r 0 w x‖
      ≤ (1 + 1 / 100) * Q * (21 * ρ ^ (2 * N)) * ∫ x in (x₀ - ρ)..(x₀ + ρ), ‖w x‖ := by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.norm_integral_le_of_norm_le hle ?_ (((hcont hw).norm.intervalIntegrable).const_mul _)
    refine Filter.Eventually.of_forall fun x hx => ?_
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right (hadj x ⟨hx.1.le, hx.2⟩) (norm_nonneg _)
  rw [← hint, hlhs] at hup
  set K : ℝ := ∫ x in (x₀ - ρ)..(x₀ + ρ), ‖w x‖ with hK
  have hK0 : 0 ≤ K := intervalIntegral.integral_nonneg hle fun x _ => norm_nonneg _
  have h1 := hlow.trans hup
  have h2 : 84 / 100 * V * (3 / 4 * ρ ^ (2 * N) * (ρ / N)) ≤ 84 / 100 * V * I := mul_le_mul_of_nonneg_left hIge (by positivity)
  have h3 : ρ ^ (2 * N) * (63 / 100 * V * (ρ / N)) ≤ ρ ^ (2 * N) * (2121 / 100 * (Q * K)) := by nlinarith
  have h4 := le_of_mul_le_mul_left h3 (by positivity)
  rw [mul_div_assoc', div_le_iff₀ (by positivity)] at h4
  have h5 : V ≤ 2121 / 63 * (Q * K) * N / ρ := by
    rw [le_div_iff₀ hρ]
    linarith
  refine h5.trans ?_
  have h6 : 40 * (N : ℝ) / ρ * Q * K = 40 * (Q * K) * N / ρ := by ring
  rw [h6]
  refine div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right ?_ (by positivity)) hρ.le
  exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity)

end GaussianCount
