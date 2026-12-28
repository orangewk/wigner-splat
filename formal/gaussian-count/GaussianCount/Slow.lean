module

public import GaussianCount.Growth
public import GaussianCount.Lists
public import GaussianCount.ZerosScaled
public import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# Growth of the functions that belong to the slow terms (Lemmas 3.1 and 3.2 for the list (I))
-/

@[expose] public section

open Polynomial Set Metric

namespace GaussianCount

lemma num_mul_pow_le {K : ℝ} (hK : 2 ≤ K) {a : ℝ} (i : ℕ) (ha : a ≤ 2 ^ i) {p q : ℕ} (h : p + i ≤ q) :
    a * K ^ p ≤ K ^ q := by
  have hK0 : 0 < K := by linarith
  calc a * K ^ p ≤ 2 ^ i * K ^ p := mul_le_mul_of_nonneg_right ha (by positivity)
    _ ≤ K ^ i * K ^ p := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) hK i) (by positivity)
    _ = K ^ (i + p) := (pow_add _ _ _).symm
    _ ≤ K ^ q := pow_le_pow_right₀ (by linarith) (by omega)

lemma pow_le_exp {K : ℝ} (hK : 0 ≤ K) (p : ℕ) : K ^ p ≤ Real.exp (p * K) := by
  rw [Real.exp_nat_mul]
  exact pow_le_pow_left₀ hK (by linarith [Real.add_one_le_exp K]) p

/-- The operator annihilates the linear combinations of the terms. -/
lemma op_sum_fn_eq_zero {ι : Type*} {t : ℕ → Term} {n : ℕ} (T : Finset ι) (a : ι → ℂ) (τ : ι → Term)
    (h : ∀ i ∈ T, ∃ j < n, t j = τ i) {x : ℂ} (hx : x ∈ good t n) :
    op t n (fun y => ∑ i ∈ T, a i * (τ i).fn y) x = 0 := by
  classical
  have hd : ∀ i, Differentiable ℂ (τ i).fn := fun i =>
    (τ i).coef.differentiable.mul (Complex.differentiable_exp.comp (τ i).expo.differentiable)
  have han : ∀ {u : ℂ → ℂ}, Differentiable ℂ u → AnalyticOnNhd ℂ u (good t n) := fun hu y _ => hu.analyticAt y
  induction T using Finset.induction_on with
  | empty =>
    have h1 := op_linear (t := t) (n := n) (han (differentiable_const (0 : ℂ))) (han (differentiable_const (0 : ℂ))) 0 0 hx
    simpa using h1
  | insert i T hi ih =>
    have h1 := op_linear (t := t) (n := n) (han (hd i))
      (han (Differentiable.fun_sum (u := T) fun j _ => (hd j).const_mul (a j))) (a i) 1 hx
    have h2 : op t n (τ i).fn x = 0 := by
      obtain ⟨j, hj, hτ⟩ := h i (Finset.mem_insert_self _ _)
      rw [← hτ]
      exact op_fn_eq_zero hj hx
    rw [h2, ih fun j hj => h j (Finset.mem_insert_of_mem hj), mul_zero, mul_zero, add_zero] at h1
    rw [← h1]
    congr 1
    ext y
    rw [Finset.sum_insert hi, one_mul]

namespace Win

variable (W : Win)

/-- The number `κ` as a real number. -/
noncomputable def K : ℝ := W.κ

/-- The relative distance from the points of `Z`. -/
noncomputable def c : ℝ := (W.K ^ 13)⁻¹

/-- The relative length of the segment on which the size of a function is measured. -/
noncomputable def τ : ℝ := (W.K ^ (6 * W.κ + 68))⁻¹

/-- The relative distance from the zeros of the functions `Ψ`. -/
noncomputable def w : ℝ := (W.K ^ 35)⁻¹

lemma two_le_K : 2 ≤ W.K := by unfold K; exact_mod_cast W.two_le
lemma K_pos : 0 < W.K := by linarith [W.two_le_K]
lemma one_le_K : 1 ≤ W.K := by linarith [W.two_le_K]
lemma c_pos : 0 < W.c := inv_pos.2 (pow_pos W.K_pos _)
lemma τ_pos : 0 < W.τ := inv_pos.2 (pow_pos W.K_pos _)
lemma w_pos : 0 < W.w := inv_pos.2 (pow_pos W.K_pos _)

lemma inv_pow_le_half {p : ℕ} (hp : 1 ≤ p) : (W.K ^ p)⁻¹ ≤ 1 / 2 := by
  rw [inv_le_comm₀ (pow_pos W.K_pos _) (by norm_num)]
  calc (1 / 2 : ℝ)⁻¹ = 2 := by norm_num
    _ ≤ W.K := W.two_le_K
    _ ≤ W.K ^ p := le_self_pow₀ W.one_le_K (by omega)

lemma c_le_half : W.c ≤ 1 / 2 := W.inv_pow_le_half (by norm_num)
lemma w_le_half : W.w ≤ 1 / 2 := W.inv_pow_le_half (by norm_num)

lemma τ_le_c_half : W.τ ≤ W.c / 2 := by
  have h1 := W.K_pos
  rw [τ, c, inv_le_comm₀ (by positivity) (by positivity), inv_div, div_inv_eq_mul]
  exact num_mul_pow_le W.two_le_K 1 (by norm_num) (by omega)

lemma τ_le_w_half : W.τ ≤ W.w / 2 := by
  have h1 := W.K_pos
  rw [τ, w, inv_le_comm₀ (by positivity) (by positivity), inv_div, div_inv_eq_mul]
  exact num_mul_pow_le W.two_le_K 1 (by norm_num) (by omega)

lemma τ_le_c : W.τ ≤ W.c := by linarith [W.τ_le_c_half, W.c_pos]
lemma τ_le_half : W.τ ≤ 1 / 2 := W.τ_le_c.trans W.c_le_half

lemma card_Z_le_real : (W.Z.card : ℝ) ≤ 8 * W.K ^ 3 := by unfold K; exact_mod_cast W.card_Z_le

lemma four_mul_card_mul_c_le : 4 * ((W.Z.card : ℝ) + 1) * W.c ≤ 1 := by
  have h1 := W.K_pos
  rw [c, mul_inv_le_iff₀ (by positivity), one_mul]
  have h2 : (1 : ℝ) ≤ W.K ^ 3 := one_le_pow₀ W.one_le_K
  calc 4 * ((W.Z.card : ℝ) + 1) ≤ 36 * W.K ^ 3 := by linarith [W.card_Z_le_real]
    _ ≤ _ := num_mul_pow_le W.two_le_K 6 (by norm_num) (by norm_num)

lemma mul_c_mul_card_le : 100 * W.c * W.Z.card ≤ 1 := by
  have h1 := W.K_pos
  rw [c, mul_right_comm, mul_inv_le_iff₀ (by positivity), one_mul]
  calc 100 * (W.Z.card : ℝ) ≤ 800 * W.K ^ 3 := by linarith [W.card_Z_le_real]
    _ ≤ _ := num_mul_pow_le W.two_le_K 10 (by norm_num) (by norm_num)

lemma N_le : (W.N : ℝ) ≤ W.K := by unfold K; exact_mod_cast (by have := W.length_cI_le; omega : W.N ≤ W.κ)
lemma n_le : (W.n : ℝ) ≤ W.K := by unfold K; exact_mod_cast (by have := W.n_lt; omega : W.n ≤ W.κ)
lemma m_le : (W.m : ℝ) ≤ W.K := by unfold K; exact_mod_cast (by have := W.length_cII_le; omega : W.m ≤ W.κ)

/-- A point outside of `Z` is good for the first `n` terms. -/
lemma good_n {x : ℂ} (hx : x ∉ W.Z) : x ∈ good (seq W.cII) W.n := good_anti _ (Nat.le_add_right _ _) (W.good_cII hx)

lemma P_eval_ne_zero {x : ℂ} (hx : x ∉ W.Z) : W.P.eval x ≠ 0 := W.good_n hx W.n le_rfl

lemma P_roots {z : ℂ} (hz : z ∈ W.P.roots) : z ∈ W.Z := W.mem_Z_of_root_cII (i := W.n) (Nat.le_add_right _ _) hz

variable {W}

lemma notMem_Z_of_dist {x : ℂ} {d : ℝ} (hd : 0 < d) (h : ∀ z ∈ W.Z, d ≤ ‖x - z‖) : x ∉ W.Z := fun hx => by
  have := h x hx
  rw [sub_self, norm_zero] at this
  linarith

/-- A linear combination of the terms of the list (I) after the active terms. -/
structure IsSlow (W : Win) (u : ℂ → ℂ) : Prop where
  differentiable : Differentiable ℂ u
  op_eq_zero : ∀ x ∈ good (seq W.cI) (W.n + W.N), op (seq W.cI) (W.n + W.N) u x = 0

/-- The coefficients that belong to monomials and slow terms are small. -/
lemma norm_rr_slow_le {i : ℕ} (hi : i < W.N) {ρ : ℝ} (hρ : 0 < ρ) (hρT : 5 * ρ ≤ W.hi) {x : ℂ} (hx : ‖x‖ ≤ 6 * ρ)
    (hZ : ∀ z ∈ W.Z, W.c * ρ ≤ ‖x - z‖) : ‖rr (seq W.cI) (W.n + i) x‖ ≤ W.K ^ 18 / ρ := by
  have hK := W.K_pos
  have hh : 0 < W.hi := W.lo_pos.trans_le W.lo_le
  have h1 := W.norm_rr_cI_sub_le (i := W.n + i) (by omega) (mul_pos W.c_pos hρ) hZ
  have h2 : ‖(derivative (seq W.cI (W.n + i)).expo).eval x‖ ≤ 1 / ρ := by
    rcases W.seq_cI_slow hi with ⟨b, h⟩ | ⟨j, hj, h⟩
    · rw [h]
      simp only [Code.term, derivative_zero, eval_zero, norm_zero]
      positivity
    · rw [h]
      have h3 : lam j W.hi < 1 := (W.mem_slow.1 hj).2
      have h4 := norm_derivative_le j (a := 2) hh (x := x) (by linarith)
      calc ‖(derivative (Code.term (.inl j)).expo).eval x‖ ≤ (1 + 2) * lam j W.hi / W.hi := h4
        _ ≤ (1 + 2) * 1 / W.hi := by gcongr
        _ ≤ 3 / (5 * ρ) := by rw [show (1 + 2) * (1 : ℝ) = 3 by norm_num]; gcongr
        _ ≤ 1 / ρ := by rw [div_le_div_iff₀ (by positivity) hρ]; linarith
  have h5 : 4 * (W.κ : ℝ) ^ 2 / (W.c * ρ) = 4 * W.K ^ 15 / ρ := by
    rw [c, K]
    have : (W.κ : ℝ) ≠ 0 := by have := W.K_pos; unfold K at this; exact this.ne'
    field_simp
  rw [h5] at h1
  have h6 : (1 : ℝ) ≤ W.K ^ 15 := one_le_pow₀ W.one_le_K
  calc ‖rr (seq W.cI) (W.n + i) x‖ = ‖(rr (seq W.cI) (W.n + i) x - (derivative (seq W.cI (W.n + i)).expo).eval x)
        + (derivative (seq W.cI (W.n + i)).expo).eval x‖ := by congr 1; ring
    _ ≤ 4 * W.K ^ 15 / ρ + 1 / ρ := (norm_add_le _ _).trans (add_le_add h1 h2)
    _ = (4 * W.K ^ 15 + 1) / ρ := by ring
    _ ≤ (8 * W.K ^ 15) / ρ := by gcongr; linarith
    _ ≤ _ := by gcongr; exact num_mul_pow_le W.two_le_K 3 (by norm_num) (by norm_num)

/-- **Lemma 3.1** for the terms of the list (I) after the active terms. -/
theorem growth_slow {u : ℂ → ℂ} (hu : W.IsSlow u) {ρ t m : ℝ} (hρ : 0 < ρ) (hρT : 5 * ρ ≤ W.hi) (h1 : ρ ≤ t) (h2 : t ≤ 6 * ρ)
    (hρZ : Regular W.Z W.c ρ) (htZ : Regular W.Z W.c t) (hm0 : 0 ≤ m)
    (hm : ∀ y : ℝ, (1 - W.τ) * ρ ≤ y → y ≤ ρ → ‖op (seq W.cII) W.n u (y : ℂ)‖ ≤ m) {x : ℂ} (hx : ‖x‖ = t) :
    ‖op (seq W.cII) W.n u x‖ ≤ Real.exp (W.K ^ 26) * m := by
  have hK := W.K_pos
  have hK1 := W.one_le_K
  have hK2 := W.two_le_K
  have hN1 : (1 : ℝ) ≤ W.N := by exact_mod_cast W.N_pos
  have hNN : W.N ≤ W.κ := by have := W.length_cI_le; omega
  have hκ : (W.κ : ℝ) = W.K := rfl
  have hsys : ∀ x : ℂ, ‖x‖ ≤ 6 * ρ → (∀ z ∈ W.Z, W.c * ρ ≤ ‖x - z‖) →
      SysAt W.N (fun i => rr (seq W.cI) (W.n + i)) (fun i => op (seq W.cI) (W.n + i) u) ρ (W.K ^ 18) x := by
    intro x hx hZ
    have hgood := W.good_cI (notMem_Z_of_dist (mul_pos W.c_pos hρ) hZ)
    refine ⟨fun i hi => ?_, hu.op_eq_zero x hgood, fun i hi => norm_rr_slow_le hi hρ hρT hx hZ⟩
    have han := (analyticOnNhd_op (t := seq W.cI) (n := W.n + i) fun y _ => hu.differentiable.analyticAt y) x
      (good_anti _ (by omega) hgood)
    refine han.differentiableAt.hasDerivAt.congr_deriv ?_
    change _ = deriv (op (seq W.cI) (W.n + i) u) x - rr (seq W.cI) (W.n + i) x * op (seq W.cI) (W.n + i) u x + _
    ring
  have hτS : 2 * (2 * W.N : ℝ) ^ W.N * (W.τ * W.K ^ 18) * Real.exp (2 * W.N + 1) ≤ 1 := by
    have e1 : (2 * W.N : ℝ) ^ W.N ≤ W.K ^ (2 * W.κ) := by
      calc (2 * W.N : ℝ) ^ W.N ≤ (W.K ^ 2) ^ W.N := pow_le_pow_left₀ (by positivity) (by nlinarith [W.N_le]) _
        _ = W.K ^ (2 * W.N) := (pow_mul _ _ _).symm
        _ ≤ _ := pow_le_pow_right₀ hK1 (by omega)
    have e2 : Real.exp (2 * W.N + 1) ≤ W.K ^ (4 * W.κ + 2) := by
      have e3 : Real.exp 1 ≤ W.K ^ 2 := by nlinarith [Real.exp_one_lt_d9]
      calc Real.exp (2 * W.N + 1) = Real.exp 1 ^ (2 * W.N + 1) := by
            rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
        _ ≤ (W.K ^ 2) ^ (2 * W.N + 1) := pow_le_pow_left₀ (Real.exp_pos _).le e3 _
        _ = W.K ^ (2 * (2 * W.N + 1)) := (pow_mul _ _ _).symm
        _ ≤ _ := pow_le_pow_right₀ hK1 (by omega)
    calc 2 * (2 * W.N : ℝ) ^ W.N * (W.τ * W.K ^ 18) * Real.exp (2 * W.N + 1)
        ≤ W.K * W.K ^ (2 * W.κ) * (W.τ * W.K ^ 18) * W.K ^ (4 * W.κ + 2) := by
          have := W.τ_pos
          gcongr
      _ = W.τ * W.K ^ (6 * W.κ + 21) := by ring
      _ ≤ W.τ * W.K ^ (6 * W.κ + 68) := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hK1 (by omega)) W.τ_pos.le
      _ = 1 := inv_mul_cancel₀ (by positivity)
  have hmain := growth (N := W.N) (r := fun i => rr (seq W.cI) (W.n + i)) (g := fun i => op (seq W.cI) (W.n + i) u)
    (S := W.K ^ 18) (Z := W.Z) W.N_pos hρ (by positivity) h1 h2 W.c_pos W.four_mul_card_mul_c_le hsys hρZ htZ W.τ_pos W.τ_le_c
    hτS (e := 1) norm_one (m := m) (fun y hy1 hy2 => by
      simp only [add_zero, mul_one]
      rw [W.op_cI_n]
      exact hm y hy1 hy2) hx
  simp only [add_zero] at hmain
  rw [W.op_cI_n] at hmain
  refine hmain.trans ?_
  have f1 : (W.N : ℝ) ^ W.N ≤ W.K ^ W.κ :=
    (pow_le_pow_left₀ (by positivity) W.N_le _).trans (pow_le_pow_right₀ hK1 hNN)
  have f2 : W.τ⁻¹ ^ W.N ≤ W.K ^ ((6 * W.κ + 68) * W.κ) := by
    rw [τ, inv_inv, ← pow_mul]
    exact pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ hNN)
  have f3 : (2 * W.N : ℝ) ^ W.N ≤ W.K ^ (2 * W.κ) := by
    calc (2 * W.N : ℝ) ^ W.N ≤ (W.K ^ 2) ^ W.N := pow_le_pow_left₀ (by positivity) (by nlinarith [W.N_le]) _
      _ = W.K ^ (2 * W.N) := (pow_mul _ _ _).symm
      _ ≤ _ := pow_le_pow_right₀ hK1 (by omega)
  have f4 : (W.N : ℝ) ^ W.N * W.τ⁻¹ ^ W.N * (2 * (2 * W.N : ℝ) ^ W.N * m)
      ≤ W.K ^ (W.κ + (6 * W.κ + 68) * W.κ + (2 * W.κ + 1)) * m := by
    calc _ ≤ W.K ^ W.κ * W.K ^ ((6 * W.κ + 68) * W.κ) * (W.K * W.K ^ (2 * W.κ) * m) := by
          have := W.τ_pos
          gcongr
      _ = _ := by rw [pow_add, pow_add, pow_succ]; ring
  have f5 : W.K ^ (W.κ + (6 * W.κ + 68) * W.κ + (2 * W.κ + 1)) ≤ Real.exp (43 * W.K ^ 3) := by
    refine (pow_le_exp hK.le _).trans (Real.exp_le_exp.2 ?_)
    push_cast
    rw [hκ]
    nlinarith [mul_nonneg (mul_nonneg hK.le hK.le) (by linarith : 0 ≤ W.K - 2), mul_nonneg hK.le (by linarith : 0 ≤ W.K - 2),
      pow_pos hK 2, pow_pos hK 3]
  calc _ ≤ Real.exp (53 * (1 + W.K ^ 18)) * (Real.exp (43 * W.K ^ 3) * m) :=
        mul_le_mul_of_nonneg_left (f4.trans (mul_le_mul_of_nonneg_right f5 hm0)) (Real.exp_pos _).le
    _ = Real.exp (53 * (1 + W.K ^ 18) + 43 * W.K ^ 3) * m := by rw [Real.exp_add, mul_assoc]
    _ ≤ _ := by
      refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hm0
      have g1 : (1 : ℝ) ≤ W.K ^ 18 := one_le_pow₀ hK1
      have g2 : W.K ^ 3 ≤ W.K ^ 18 := pow_le_pow_right₀ hK1 (by norm_num)
      calc 53 * (1 + W.K ^ 18) + 43 * W.K ^ 3 ≤ 149 * W.K ^ 18 := by linarith
        _ ≤ _ := num_mul_pow_le hK2 8 (by norm_num) (by norm_num)

/-- **Lemma 3.2 (a)**: the maximum of `P v` on the disc of radius `4 t` is at most a constant times the maximum on the disc
of radius `t`. -/
theorem doubling {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ)
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {t M : ℝ} (ht : 0 < t) (htT : 5 * t ≤ W.hi)
    (hM : ∀ y, ‖y‖ ≤ t → ‖Ψ y‖ ≤ M) {y : ℂ} (hy : ‖y‖ ≤ 4 * t) : ‖Ψ y‖ ≤ Real.exp (W.K ^ 27) * M := by
  have hK := W.K_pos
  have hK1 := W.one_le_K
  have hc := W.c_pos
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 (by rw [norm_zero]; exact ht.le))
  obtain ⟨ρ, hρ, hρZ⟩ := exists_regular W.c_pos.le W.mul_c_mul_card_le (a := 5 / 6 * t) (b := t) (by linarith) (by linarith)
  obtain ⟨t', ht', htZ⟩ := exists_regular W.c_pos.le W.mul_c_mul_card_le (a := 4 * t) (b := 5 * t) (by linarith) (by linarith)
  have hρ0 : 0 < ρ := lt_of_lt_of_le (by linarith) hρ.1
  have ht0 : 0 < t' := lt_of_lt_of_le (by linarith) ht'.1
  have hcirc : ∀ x : ℂ, ‖x‖ = t' → ‖Ψ x‖ ≤ Real.exp (W.K ^ 27) * M := by
    intro x hx
    have hxZ : x ∉ W.Z := notMem_Z_of_dist (mul_pos hc ht0) fun z hz =>
      htZ.dist_le (by rw [hx, sub_self, abs_zero]; positivity) hz
    have hPx : 0 < ‖W.P.eval x‖ := norm_pos_iff.2 (W.P_eval_ne_zero hxZ)
    set q : ℝ := ((6 + 3) / W.c) ^ W.P.natDegree with hq
    have hq0 : 0 < q := by positivity
    have hv : ‖op (seq W.cII) W.n u x‖ ≤ Real.exp (W.K ^ 26) * (q * M / ‖W.P.eval x‖) := by
      refine growth_slow hu hρ0 (by linarith [hρ.2]) (by linarith [hρ.2, ht'.1]) (by linarith [hρ.1, ht'.2]) hρZ htZ (by positivity)
        (fun y hy1 hy2 => ?_) hx
      have hy0 : 0 < y := lt_of_lt_of_le (mul_pos (by linarith [W.τ_le_half]) hρ0) hy1
      have hny : ‖(y : ℂ)‖ = y := by rw [Complex.norm_real, Real.norm_of_nonneg hy0.le]
      have hyρ : |‖(y : ℂ)‖ - ρ| ≤ W.c * ρ := by
        rw [hny, abs_sub_comm, abs_of_nonneg (by linarith)]
        nlinarith [mul_le_mul_of_nonneg_right W.τ_le_c hρ0.le]
      have hyZ : (y : ℂ) ∉ W.Z := notMem_Z_of_dist (mul_pos hc hρ0) fun z hz => hρZ.dist_le hyρ hz
      have hPy : 0 < ‖W.P.eval (y : ℂ)‖ := norm_pos_iff.2 (W.P_eval_ne_zero hyZ)
      have h1 := hρZ.norm_eval_le hρ0 hc (by linarith [W.c_le_half]) (U := W.P) (fun z hz => W.P_roots hz) hyρ (a := 6)
        (by norm_num) (X := x) (by rw [hx]; linarith [hρ.1, ht'.2])
      have h2 := hM (y : ℂ) (by rw [hny]; exact hy2.trans hρ.2)
      rw [hΨP _ (W.good_n hyZ), norm_mul] at h2
      rw [le_div_iff₀ hPx]
      calc ‖op (seq W.cII) W.n u (y : ℂ)‖ * ‖W.P.eval x‖ ≤ ‖op (seq W.cII) W.n u (y : ℂ)‖ * (q * ‖W.P.eval (y : ℂ)‖) :=
            mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
        _ = q * (‖W.P.eval (y : ℂ)‖ * ‖op (seq W.cII) W.n u (y : ℂ)‖) := by ring
        _ ≤ q * M := mul_le_mul_of_nonneg_left h2 hq0.le
    have hq1 : q ≤ Real.exp (17 * W.K ^ 3) := by
      have h1 : (6 + 3) / W.c ≤ W.K ^ 17 := by
        rw [c, div_inv_eq_mul]
        exact num_mul_pow_le W.two_le_K 4 (by norm_num) (by norm_num)
      have h2 : W.P.natDegree ≤ W.κ ^ 2 := W.natDegree_P_le.trans (Nat.pow_le_pow_left (by have := W.n_lt; omega) 2)
      calc q ≤ (W.K ^ 17) ^ W.P.natDegree := pow_le_pow_left₀ (by positivity) h1 _
        _ = W.K ^ (17 * W.P.natDegree) := (pow_mul _ _ _).symm
        _ ≤ W.K ^ (17 * W.κ ^ 2) := pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ h2)
        _ ≤ Real.exp ((17 * W.κ ^ 2 : ℕ) * W.K) := pow_le_exp hK.le _
        _ = _ := by congr 1; push_cast; rw [K]; ring
    rw [hΨP _ (W.good_n hxZ), norm_mul]
    calc ‖W.P.eval x‖ * ‖op (seq W.cII) W.n u x‖ ≤ ‖W.P.eval x‖ * (Real.exp (W.K ^ 26) * (q * M / ‖W.P.eval x‖)) :=
          mul_le_mul_of_nonneg_left hv hPx.le
      _ = Real.exp (W.K ^ 26) * q * M := by field_simp
      _ ≤ Real.exp (W.K ^ 26) * Real.exp (17 * W.K ^ 3) * M := by gcongr
      _ = Real.exp (W.K ^ 26 + 17 * W.K ^ 3) * M := by rw [Real.exp_add]
      _ ≤ _ := by
        refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hM0
        have g1 : 17 * W.K ^ 3 ≤ W.K ^ 26 := num_mul_pow_le W.two_le_K 5 (by norm_num) (by norm_num)
        calc W.K ^ 26 + 17 * W.K ^ 3 ≤ 2 * W.K ^ 26 := by linarith
          _ ≤ _ := num_mul_pow_le W.two_le_K 1 (by norm_num) (by norm_num)
  refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := ball (0 : ℂ) t') isBounded_ball hΨ.diffContOnCl (fun x hx => ?_) ?_
  · rw [frontier_ball _ ht0.ne', mem_sphere_zero_iff_norm] at hx
    exact hcirc x hx
  · rw [closure_ball _ ht0.ne', mem_closedBall_zero_iff]
    exact hy.trans ht'.1

/-- **Lemma 3.2 (b), (c)**: the logarithmic derivative of `P v`. -/
theorem exists_zeros_slow {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ)
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {T : ℝ} (hT : 0 < T) (hTT : 5 * T ≤ W.hi) :
    ∃ X : Finset ℂ, (X.card : ℝ) ≤ 7 * W.K ^ 27 ∧ ∀ (t : ℝ) (y : ℂ), 0 < t → t ≤ T → ‖y‖ ≤ 3 / 2 * T →
      (∀ z ∈ X, W.w / 2 * t ≤ ‖y - z‖) → ‖deriv Ψ y‖ ≤ 80 * W.K ^ 62 / t * ‖Ψ y‖ := by
  have hK := W.K_pos
  have hw := W.w_pos
  obtain ⟨y₁, hy₁, hmax⟩ := (isCompact_closedBall (0 : ℂ) T).exists_isMaxOn ⟨0, by simp [hT.le]⟩ hΨ.continuous.norm.continuousOn
  rw [mem_closedBall_zero_iff] at hy₁
  have hmax' : ∀ y : ℂ, ‖y‖ ≤ T → ‖Ψ y‖ ≤ ‖Ψ y₁‖ := fun y hy => hmax (mem_closedBall_zero_iff.2 hy)
  have hdoub : ∀ y : ℂ, ‖y‖ ≤ 4 * T → ‖Ψ y‖ ≤ Real.exp (W.K ^ 27) * ‖Ψ y₁‖ := fun y hy => doubling hu hΨ hΨP hT hTT hmax' hy
  by_cases h0 : Ψ y₁ = 0
  · refine ⟨∅, by simp; positivity, fun t y ht _ hy _ => ?_⟩
    have h1 : Ψ =ᶠ[nhds y] fun _ => 0 := by
      filter_upwards [isOpen_ball.mem_nhds (mem_ball_zero_iff.2 (by linarith : ‖y‖ < 4 * T))] with x hx
      have := hdoub x (mem_ball_zero_iff.1 hx).le
      rw [h0, norm_zero, mul_zero] at this
      exact norm_le_zero_iff.1 this
    rw [h1.deriv_eq, deriv_const, norm_zero]
    positivity
  · obtain ⟨X, hXc, hX, hlog⟩ := exists_zeros hΨ hT (one_le_pow₀ W.one_le_K) hy₁ h0 hdoub
    refine ⟨X, hXc, fun t y ht htT hy hdist => ?_⟩
    have hωT : W.w / 2 * t / T * T = W.w / 2 * t := div_mul_cancel₀ _ hT.ne'
    have h1 := (hlog y (W.w / 2 * t / T) hy (by positivity) (by
      rw [div_le_one hT]
      nlinarith [W.w_le_half]) fun z hz hz0 => by rw [hωT]; exact hdist z (hX z hz hz0)).2
    rw [hωT] at h1
    refine h1.trans (le_of_eq ?_)
    rw [w]
    field_simp
    ring

end Win

end GaussianCount
