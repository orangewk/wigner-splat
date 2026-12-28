module

public import GaussianCount.Small
public import GaussianCount.TwoConstants

/-!
# From the positive half axis to the whole disc

The steps "From large to small scales" and "The largest scale" in the proof of Proposition 5.2.
-/

@[expose] public section

open Polynomial Set Metric MeasureTheory

namespace GaussianCount

/-! ### Upper bounds of a polynomial on discs -/

/-- An upper bound of `|U|` on the disc of radius `ρ`. -/
noncomputable def polyBound (U : ℂ[X]) (ρ : ℝ) : ℝ := ‖U.leadingCoeff‖ * (U.roots.map fun z => ρ + ‖z‖).prod

lemma norm_eval_eq (U : ℂ[X]) (x : ℂ) : ‖U.eval x‖ = ‖U.leadingCoeff‖ * (U.roots.map fun z => ‖x - z‖).prod := by
  have h1 := Multiset.prod_hom (U.roots.map fun z => x - z) (normHom : ℂ →*₀ ℝ)
  rw [Multiset.map_map] at h1
  rw [(IsAlgClosed.splits U).eval_eq_prod_roots, norm_mul]
  exact congrArg _ h1.symm

lemma norm_eval_le_polyBound (U : ℂ[X]) {x : ℂ} {ρ : ℝ} (hx : ‖x‖ ≤ ρ) : ‖U.eval x‖ ≤ polyBound U ρ := by
  rw [norm_eval_eq]
  exact mul_le_mul_of_nonneg_left (Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _)
    fun z _ => (norm_sub_le _ _).trans (add_le_add hx le_rfl)) (norm_nonneg _)

lemma polyBound_le_of (U : ℂ[X]) {f : ℂ → ℝ} {ρ q : ℝ} (hρ : 0 ≤ ρ) (h : ∀ z ∈ U.roots, ρ + ‖z‖ ≤ q * f z) :
    polyBound U ρ ≤ q ^ U.natDegree * (‖U.leadingCoeff‖ * (U.roots.map f).prod) := by
  have h1 : (U.roots.map fun z => ρ + ‖z‖).prod ≤ (U.roots.map fun z => q * f z).prod :=
    Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => by positivity) h
  rw [Multiset.prod_map_mul, Multiset.map_const', Multiset.prod_replicate,
    ← (IsAlgClosed.splits U).natDegree_eq_card_roots] at h1
  calc polyBound U ρ ≤ ‖U.leadingCoeff‖ * (q ^ U.natDegree * (U.roots.map f).prod) := mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    _ = _ := by ring

lemma polyBound_mul_le (U : ℂ[X]) {b ρ : ℝ} (hb : 1 ≤ b) (hρ : 0 ≤ ρ) :
    polyBound U (b * ρ) ≤ b ^ U.natDegree * polyBound U ρ :=
  polyBound_le_of U (f := fun z => ρ + ‖z‖) (by positivity) fun z _ => by nlinarith [norm_nonneg z]

lemma polyBound_mono (U : ℂ[X]) {ρ ρ' : ℝ} (hρ : 0 ≤ ρ) (h : ρ ≤ ρ') : polyBound U ρ ≤ polyBound U ρ' := by
  have h1 := polyBound_le_of U (f := fun z => ρ' + ‖z‖) (q := 1) hρ fun z _ => by linarith
  rwa [one_pow, one_mul] at h1

lemma polyBound_nonneg (U : ℂ[X]) {ρ : ℝ} (hρ : 0 ≤ ρ) : 0 ≤ polyBound U ρ :=
  (norm_nonneg _).trans (norm_eval_le_polyBound U (x := 0) (by rwa [norm_zero]))

lemma polyBound_pos {U : ℂ[X]} (hU : U ≠ 0) {ρ : ℝ} (hρ : 0 < ρ) : 0 < polyBound U ρ := by
  refine mul_pos (norm_pos_iff.2 (leadingCoeff_ne_zero.2 hU)) (Multiset.prod_pos fun a ha => ?_)
  obtain ⟨z, -, rfl⟩ := Multiset.mem_map.1 ha
  positivity

lemma Regular.polyBound_le {Z : Finset ℂ} {c t : ℝ} (h : Regular Z c t) (ht : 0 < t) (hc : 0 < c) (hc1 : c ≤ 1) {U : ℂ[X]}
    (hU : ∀ z ∈ U.roots, z ∈ Z) {x : ℂ} (hx : |‖x‖ - t| ≤ c * t) : polyBound U t ≤ (4 / c) ^ U.natDegree * ‖U.eval x‖ := by
  rw [norm_eval_eq]
  refine polyBound_le_of U ht.le fun z hz => ?_
  have h1 := h.dist_le hx (hU z hz)
  have h2 : ‖z‖ ≤ ‖x‖ + ‖x - z‖ := by
    calc ‖z‖ = ‖x - (x - z)‖ := by rw [sub_sub_cancel]
      _ ≤ _ := norm_sub_le _ _
  have h3 : ‖x‖ ≤ 2 * t := by
    have := (abs_le.1 hx).2
    nlinarith
  rw [div_mul_eq_mul_div, le_div_iff₀ hc]
  nlinarith [norm_nonneg (x - z), norm_nonneg z]

/-! ### Regular radii -/

lemma Regular.half {Z : Finset ℂ} {c t : ℝ} (h : Regular Z c t) (hc : 0 ≤ c) (ht : 0 ≤ t) : Regular Z (c / 2) t := fun z hz => by
  have := h z hz
  nlinarith [mul_nonneg hc ht]

lemma Regular.near {Z : Finset ℂ} {c t τ : ℝ} (h : Regular Z c t) (hc : 0 ≤ c) (ht : 0 ≤ t) (hτ : τ ≤ c) {y : ℝ}
    (hy1 : (1 - τ) * t ≤ y) (hy2 : y ≤ t) : Regular Z (c / 2) y := fun z hz => by
  have h1 := h z hz
  have h2 : |t - ‖z‖| ≤ |y - ‖z‖| + (t - y) := by
    calc |t - ‖z‖| = |(y - ‖z‖) + (t - y)| := by congr 1; ring
      _ ≤ |y - ‖z‖| + |t - y| := abs_add_le _ _
      _ = _ := by rw [abs_of_nonneg (sub_nonneg.2 hy2)]
  nlinarith [mul_le_mul_of_nonneg_right hτ ht, mul_le_mul_of_nonneg_left hy2 hc]

namespace Win

variable {W : Win}

/-- `v` is small at the points of `[T₀, T₁]` that are regular for `Z` and for `X`. -/
def SmallOn (W : Win) (X : Finset ℂ) (u : ℂ → ℂ) (T₀ T₁ η : ℝ) : Prop :=
  ∀ t : ℝ, T₀ ≤ t → t ≤ T₁ → Regular W.Z (W.c / 2) t → Regular X (W.w / 2) t →
    ‖op (seq W.cII) W.n u (t : ℂ)‖ * t ^ W.n ≤ t ^ W.s * η

/-- The factor by which the bounds of `P v` at the radius `ρ` differ from those of `v`. -/
noncomputable def size (W : Win) (ρ : ℝ) : ℝ := (2 * ρ) ^ W.s / ρ ^ W.n * polyBound W.P (2 * ρ)

lemma size_pos (W : Win) {ρ : ℝ} (hρ : 0 < ρ) : 0 < W.size ρ := by
  have := polyBound_pos W.P_ne_zero (ρ := 2 * ρ) (by positivity)
  unfold size
  positivity

lemma size_mul_le (W : Win) {ρ : ℝ} (hρ : 0 < ρ) : W.size (8 * ρ) ≤ 8 ^ (W.n ^ 2 + W.s) * W.size ρ := by
  have h1 : polyBound W.P (2 * (8 * ρ)) ≤ 8 ^ (W.n ^ 2) * polyBound W.P (2 * ρ) := by
    rw [show 2 * (8 * ρ) = 8 * (2 * ρ) by ring]
    refine (polyBound_mul_le W.P (by norm_num) (by positivity)).trans (mul_le_mul_of_nonneg_right ?_
      (polyBound_nonneg _ (by positivity)))
    exact pow_le_pow_right₀ (by norm_num) W.natDegree_P_le
  have h2 : (2 * (8 * ρ)) ^ W.s / (8 * ρ) ^ W.n ≤ 8 ^ W.s * ((2 * ρ) ^ W.s / ρ ^ W.n) := by
    calc (2 * (8 * ρ)) ^ W.s / (8 * ρ) ^ W.n ≤ (2 * (8 * ρ)) ^ W.s / ρ ^ W.n := by
          gcongr
          linarith
      _ = _ := by rw [show 2 * (8 * ρ) = 8 * (2 * ρ) by ring, mul_pow 8 (2 * ρ)]; ring
  have h3 := polyBound_nonneg W.P (ρ := 2 * (8 * ρ)) (by positivity)
  calc W.size (8 * ρ) ≤ 8 ^ W.s * ((2 * ρ) ^ W.s / ρ ^ W.n) * (8 ^ (W.n ^ 2) * polyBound W.P (2 * ρ)) := by
        unfold size
        gcongr
    _ = _ := by rw [size, pow_add]; ring

/-- At the regular points `P v` is small. -/
lemma norm_le_size {X : Finset ℂ} {u : ℂ → ℂ} {Ψ : ℂ → ℂ}
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {T₀ T₁ η : ℝ} (hη : 0 ≤ η)
    (hsm : W.SmallOn X u T₀ T₁ η) {ρ t : ℝ} (hρ : 0 < ρ) (h1 : ρ ≤ t) (h2 : t ≤ 2 * ρ) (h3 : T₀ ≤ t) (h4 : t ≤ T₁)
    (hZ : Regular W.Z (W.c / 2) t) (hX : Regular X (W.w / 2) t) : ‖Ψ (t : ℂ)‖ ≤ W.size ρ * η := by
  have ht : 0 < t := hρ.trans_le h1
  have hnt : ‖(t : ℂ)‖ = t := by rw [Complex.norm_real, Real.norm_of_nonneg ht.le]
  have hZ' : (t : ℂ) ∉ W.Z := notMem_Z_of_regular ht hZ (by rw [hnt, sub_self, abs_zero]; have := W.c_pos; positivity)
  have h5 := hsm t h3 h4 hZ hX
  have h6 : ‖op (seq W.cII) W.n u (t : ℂ)‖ ≤ (2 * ρ) ^ W.s / ρ ^ W.n * η := by
    rw [← le_div_iff₀ (by positivity)] at h5
    calc _ ≤ t ^ W.s * η / t ^ W.n := h5
      _ ≤ (2 * ρ) ^ W.s * η / ρ ^ W.n := by gcongr
      _ = _ := by ring
  rw [hΨP _ (W.good_n hZ'), norm_mul]
  calc _ ≤ polyBound W.P (2 * ρ) * ((2 * ρ) ^ W.s / ρ ^ W.n * η) :=
        mul_le_mul (norm_eval_le_polyBound _ (by rw [hnt]; exact h2)) h6 (norm_nonneg _) (polyBound_nonneg _ (by positivity))
    _ = _ := by rw [size]; ring

/-- The bound at the largest radius. -/
theorem bound_top {X : Finset ℂ} (hX : 16 * W.w * X.card ≤ 1) {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ)
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {T₀ T₁ η : ℝ} (hT₀ : 0 < T₀)
    (hT₁ : 5 * T₁ ≤ W.hi) (hη : 0 ≤ η) (hsm : W.SmallOn X u T₀ T₁ η) {ρ : ℝ} (hρ : 2 * T₀ ≤ ρ) (hρ1 : 2 * ρ ≤ T₁) {x : ℂ}
    (hx : ‖x‖ ≤ ρ) : ‖Ψ x‖ ≤ Real.exp (W.K ^ 27) * (W.size ρ * η) := by
  have hK := W.K_pos
  have hρ0 : 0 < ρ := by linarith
  obtain ⟨t, ⟨ht1, ht2⟩, htZ, htX⟩ : {t ∈ Icc ρ (2 * ρ) | Regular W.Z W.c t ∧ Regular X W.w t}.Nonempty := by
    refine nonempty_of_measure_ne_zero (μ := volume) (ne_of_gt (lt_of_lt_of_le ?_
      (volume_regular_ge W.c_pos.le W.mul_c_mul_card_le W.w_pos.le hX hρ0)))
    rw [ENNReal.ofReal_pos]
    positivity
  have ht : 0 < t := hρ0.trans_le ht1
  set m : ℝ := 2 ^ W.n * ((2 * ρ) ^ W.s / ρ ^ W.n) * η with hm
  have hm0 : 0 ≤ m := by positivity
  have hv : ∀ y : ℝ, (1 - W.τ) * t ≤ y → y ≤ t → ‖op (seq W.cII) W.n u (y : ℂ)‖ ≤ m := by
    intro y hy1 hy2
    have h1 : t / 2 ≤ y := by nlinarith [W.τ_le_half]
    have hy0 : 0 < y := by linarith
    have h2 := hsm y (by linarith) (by linarith) (htZ.near W.c_pos.le ht.le W.τ_le_c hy1 hy2)
      (htX.near W.w_pos.le ht.le (W.τ_le_w_half.trans (by linarith [W.w_pos])) hy1 hy2)
    rw [← le_div_iff₀ (by positivity)] at h2
    calc _ ≤ y ^ W.s * η / y ^ W.n := h2
      _ ≤ (2 * ρ) ^ W.s * η / (ρ / 2) ^ W.n := by
        gcongr
        · linarith
        · linarith
      _ = m := by rw [hm, div_pow]; field_simp
  have hcirc : ∀ y : ℂ, ‖y‖ = t → ‖Ψ y‖ ≤ Real.exp (W.K ^ 27) * (W.size ρ * η) := by
    intro y hy
    have hyZ : y ∉ W.Z := notMem_Z_of_dist (mul_pos W.c_pos ht) fun z hz =>
      htZ.dist_le (by rw [hy, sub_self, abs_zero]; have := W.c_pos; positivity) hz
    have h1 := growth_slow hu ht (by linarith) le_rfl (by linarith) htZ htZ hm0 hv hy
    have h2 : ‖W.P.eval y‖ ≤ polyBound W.P (2 * ρ) := norm_eval_le_polyBound _ (by rw [hy]; exact ht2)
    have h3 := polyBound_nonneg W.P (ρ := 2 * ρ) (by positivity)
    have h4 : (2 : ℝ) ^ W.n ≤ Real.exp W.K := by
      calc (2 : ℝ) ^ W.n ≤ Real.exp 1 ^ W.n := pow_le_pow_left₀ (by norm_num) (by linarith [Real.add_one_le_exp (1 : ℝ)]) _
        _ = Real.exp W.n := by rw [← Real.exp_nat_mul, mul_one]
        _ ≤ _ := Real.exp_le_exp.2 W.n_le
    have h5 : Real.exp (W.K ^ 26) * Real.exp W.K ≤ Real.exp (W.K ^ 27) := by
      rw [← Real.exp_add]
      refine Real.exp_le_exp.2 ?_
      have h6 : W.K ≤ W.K ^ 26 := le_self_pow₀ W.one_le_K (by norm_num)
      have h7 := num_mul_pow_le W.two_le_K (a := 2) 1 (by norm_num) (p := 26) (q := 27) (by norm_num)
      linarith
    rw [hΨP _ (W.good_n hyZ), norm_mul]
    calc _ ≤ polyBound W.P (2 * ρ) * (Real.exp (W.K ^ 26) * m) := mul_le_mul h2 h1 (norm_nonneg _) h3
      _ = Real.exp (W.K ^ 26) * 2 ^ W.n * (W.size ρ * η) := by rw [hm, size]; ring
      _ ≤ Real.exp (W.K ^ 26) * Real.exp W.K * (W.size ρ * η) := by
        have := W.size_pos hρ0
        gcongr
      _ ≤ _ := by
        have := W.size_pos hρ0
        gcongr
  refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := ball (0 : ℂ) t) isBounded_ball hΨ.diffContOnCl (fun y hy => ?_) ?_
  · rw [frontier_ball _ ht.ne', mem_sphere_zero_iff_norm] at hy
    exact hcirc y hy
  · rw [closure_ball _ ht.ne', mem_closedBall_zero_iff]
    exact hx.trans ht1

/-- From large to small scales, by repeated use of the two-constants theorem: this takes the place of formula (5.5). -/
theorem bound_propagate {χ C : ℝ} (hχ : χ ∈ Ioo (0 : ℝ) 1) (hC : 1 ≤ C)
    (htwo : ∀ {ρ : ℝ}, 0 < ρ → ∀ {Ψ : ℂ → ℂ}, Differentiable ℂ Ψ → ∀ {M η : ℝ}, 0 < η → η ≤ M → ∀ {E : Set ℝ},
      E ⊆ Icc ρ (2 * ρ) → ENNReal.ofReal (2 / 5 * ρ) ≤ volume E → (∀ x, ‖x‖ ≤ 8 * ρ → ‖Ψ x‖ ≤ M) →
      (∀ t ∈ E, ‖Ψ (t : ℂ)‖ ≤ η) → ∀ x, ‖x‖ ≤ ρ → ‖Ψ x‖ ≤ C * (η ^ χ * M ^ (1 - χ)))
    {X : Finset ℂ} (hX : 16 * W.w * X.card ≤ 1) {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ)
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {T₀ T₁ η : ℝ} (hT₀ : 0 < T₀)
    (hT₁ : 5 * T₁ ≤ W.hi) (hη : 0 < η) (hsm : W.SmallOn X u T₀ T₁ η) (k : ℕ) :
    ∀ {ρ : ℝ}, 2 * T₀ ≤ ρ → 2 * (8 ^ k * ρ) ≤ T₁ → ∀ x : ℂ, ‖x‖ ≤ ρ →
      ‖Ψ x‖ ≤ (C * 8 ^ (W.n ^ 2 + W.s)) ^ (1 / χ) * Real.exp (W.K ^ 27 * (1 - χ) ^ k) * (W.size ρ * η) := by
  set G : ℝ := 8 ^ (W.n ^ 2 + W.s) with hG
  have hG1 : 1 ≤ G := one_le_pow₀ (by norm_num)
  set H : ℝ := C * G with hH
  have hH1 : 1 ≤ H := by nlinarith
  have hH0 : 0 < H := by linarith
  have hHχ : 1 ≤ H ^ (1 / χ) := Real.one_le_rpow hH1 (one_div_nonneg.2 hχ.1.le)
  have h1χ : 0 < 1 - χ := by linarith [hχ.2]
  induction k with
  | zero =>
    intro ρ hρ hρ1 x hx
    rw [pow_zero, one_mul] at hρ1
    have h1 := bound_top hX hu hΨ hΨP hT₀ hT₁ hη.le hsm hρ hρ1 hx
    have h2 := W.size_pos (ρ := ρ) (by linarith)
    rw [pow_zero, mul_one]
    calc ‖Ψ x‖ ≤ 1 * Real.exp (W.K ^ 27) * (W.size ρ * η) := by rw [one_mul]; exact h1
      _ ≤ _ := by gcongr
  | succ k ih =>
    intro ρ hρ hρ1 x hx
    have hρ0 : 0 < ρ := by linarith
    have h8 : (1 : ℝ) ≤ 8 ^ (k + 1) := one_le_pow₀ (by norm_num)
    have hρT : 2 * ρ ≤ T₁ := by nlinarith
    set e : ℝ := Real.exp (W.K ^ 27 * (1 - χ) ^ k) with he
    have he1 : 1 ≤ e := Real.one_le_exp (by have := W.K_pos; positivity)
    set η₀ : ℝ := W.size ρ * η with hη₀
    have hη₀0 : 0 < η₀ := mul_pos (W.size_pos hρ0) hη
    set B : ℝ := H ^ (1 / χ) * e * G with hB
    have hB1 : 1 ≤ B := by
      have h1 : 1 ≤ H ^ (1 / χ) * e := one_le_mul_of_one_le_of_one_le hHχ he1
      exact one_le_mul_of_one_le_of_one_le h1 hG1
    have hB0 : 0 < B := by linarith
    have hM : ∀ y : ℂ, ‖y‖ ≤ 8 * ρ → ‖Ψ y‖ ≤ B * η₀ := by
      intro y hy
      have h1 := ih (ρ := 8 * ρ) (by linarith) (by
        calc 2 * (8 ^ k * (8 * ρ)) = 2 * (8 ^ (k + 1) * ρ) := by ring
          _ ≤ T₁ := hρ1) y hy
      have h2 := W.size_mul_le hρ0
      calc ‖Ψ y‖ ≤ H ^ (1 / χ) * e * (W.size (8 * ρ) * η) := h1
        _ ≤ H ^ (1 / χ) * e * (G * W.size ρ * η) := by gcongr
        _ = _ := by rw [hB, hη₀]; ring
    have h1 := htwo hρ0 hΨ hη₀0 (le_mul_of_one_le_left hη₀0.le hB1)
      (E := {t ∈ Icc ρ (2 * ρ) | Regular W.Z W.c t ∧ Regular X W.w t}) (fun t ht => ht.1)
      (volume_regular_ge W.c_pos.le W.mul_c_mul_card_le W.w_pos.le hX hρ0) hM (fun t ht => by
        have ht0 : 0 ≤ t := hρ0.le.trans ht.1.1
        exact norm_le_size hΨP hη.le hsm hρ0 ht.1.1 ht.1.2 (by linarith [ht.1.1]) (ht.1.2.trans hρT)
          (ht.2.1.half W.c_pos.le ht0) (ht.2.2.half W.w_pos.le ht0)) x hx
    refine h1.trans ?_
    have h2 : η₀ ^ χ * (B * η₀) ^ (1 - χ) = B ^ (1 - χ) * η₀ := by
      rw [Real.mul_rpow hB0.le hη₀0.le, mul_left_comm, ← Real.rpow_add hη₀0, add_sub_cancel, Real.rpow_one]
    have h3 : B ^ (1 - χ) ≤ H ^ (1 / χ * (1 - χ)) * Real.exp (W.K ^ 27 * (1 - χ) ^ (k + 1)) * G := by
      have he2 : e ^ (1 - χ) = Real.exp (W.K ^ 27 * (1 - χ) ^ (k + 1)) := by rw [he, ← Real.exp_mul]; congr 1; ring
      rw [hB, Real.mul_rpow (by positivity) (by positivity), Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hH0.le,
        he2]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      calc G ^ (1 - χ) ≤ G ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hG1 (by linarith [hχ.1])
        _ = G := Real.rpow_one _
    have h4 : H * H ^ (1 / χ * (1 - χ)) = H ^ (1 / χ) := by
      have h5 : 1 / χ = 1 + 1 / χ * (1 - χ) := by
        have := hχ.1.ne'
        field_simp
        ring
      conv_rhs => rw [h5, Real.rpow_add hH0, Real.rpow_one]
    rw [h2]
    calc C * (B ^ (1 - χ) * η₀) ≤ C * (H ^ (1 / χ * (1 - χ)) * Real.exp (W.K ^ 27 * (1 - χ) ^ (k + 1)) * G * η₀) := by gcongr
      _ = H * H ^ (1 / χ * (1 - χ)) * Real.exp (W.K ^ 27 * (1 - χ) ^ (k + 1)) * η₀ := by rw [hH]; ring
      _ = _ := by rw [h4]

/-- The bound at a small radius, on the whole circle. -/
theorem bound_bottom {χ C : ℝ} (hχ : χ ∈ Ioo (0 : ℝ) 1) (hC : 1 ≤ C)
    (htwo : ∀ {ρ : ℝ}, 0 < ρ → ∀ {Ψ : ℂ → ℂ}, Differentiable ℂ Ψ → ∀ {M η : ℝ}, 0 < η → η ≤ M → ∀ {E : Set ℝ},
      E ⊆ Icc ρ (2 * ρ) → ENNReal.ofReal (2 / 5 * ρ) ≤ volume E → (∀ x, ‖x‖ ≤ 8 * ρ → ‖Ψ x‖ ≤ M) →
      (∀ t ∈ E, ‖Ψ (t : ℂ)‖ ≤ η) → ∀ x, ‖x‖ ≤ ρ → ‖Ψ x‖ ≤ C * (η ^ χ * M ^ (1 - χ)))
    {X : Finset ℂ} (hX : 16 * W.w * X.card ≤ 1) {u : ℂ → ℂ} (hu : W.IsSlow u) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ)
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n u x) {T₀ T₁ η : ℝ} (hT₀ : 0 < T₀)
    (hT₁ : 5 * T₁ ≤ W.hi) (hη : 0 < η) (hsm : W.SmallOn X u T₀ T₁ η) {k : ℕ} (hk : W.K ^ 27 * (1 - χ) ^ k ≤ 1)
    (hkT : 2 * (8 ^ k * (2 * T₀)) ≤ T₁) {t : ℝ} (ht1 : T₀ ≤ t) (ht2 : t ≤ 2 * T₀) (htZ : Regular W.Z (W.c / 2) t) {x : ℂ}
    (hx : ‖x‖ = t) :
    ‖op (seq W.cII) W.n u x‖ * t ^ W.n
      ≤ 3 * 4 ^ W.s * (32 * W.K ^ 13) ^ (W.n ^ 2) * (C * 8 ^ (W.n ^ 2 + W.s)) ^ (1 / χ) * (t ^ W.s * η) := by
  have hK := W.K_pos
  have hc := W.c_pos
  have hc2 := W.c_le_half
  have ht0 : 0 < t := hT₀.trans_le ht1
  have hx' : |‖x‖ - t| ≤ W.c / 2 * t := by rw [hx, sub_self, abs_zero]; positivity
  have hxZ := notMem_Z_of_regular ht0 htZ hx'
  have hP : 0 < ‖W.P.eval x‖ := norm_pos_iff.2 (W.P_eval_ne_zero hxZ)
  have h1 := bound_propagate hχ hC htwo hX hu hΨ hΨP hT₀ hT₁ hη hsm k (ρ := 2 * T₀) le_rfl hkT x (by rw [hx]; exact ht2)
  set J : ℝ := (C * 8 ^ (W.n ^ 2 + W.s)) ^ (1 / χ) with hJ
  have hJ0 : 0 ≤ J := by have : 0 ≤ C := by linarith
                         positivity
  have h2 : Real.exp (W.K ^ 27 * (1 - χ) ^ k) ≤ 3 := (Real.exp_le_exp.2 hk).trans (by linarith [Real.exp_one_lt_d9])
  have h3 : polyBound W.P (2 * (2 * T₀)) ≤ (32 * W.K ^ 13) ^ (W.n ^ 2) * ‖W.P.eval x‖ := by
    have h4 : 1 ≤ 32 * W.K ^ 13 := by nlinarith [one_le_pow₀ W.one_le_K (n := 13)]
    calc polyBound W.P (2 * (2 * T₀)) ≤ polyBound W.P (4 * t) := polyBound_mono _ (by positivity) (by linarith)
      _ ≤ 4 ^ W.P.natDegree * polyBound W.P t := polyBound_mul_le _ (by norm_num) ht0.le
      _ ≤ 4 ^ W.P.natDegree * ((4 / (W.c / 2)) ^ W.P.natDegree * ‖W.P.eval x‖) :=
        mul_le_mul_of_nonneg_left (htZ.polyBound_le ht0 (half_pos hc) (by linarith) (fun z hz => W.P_roots hz) hx') (by positivity)
      _ = (32 * W.K ^ 13) ^ W.P.natDegree * ‖W.P.eval x‖ := by
        rw [← mul_assoc, ← mul_pow]
        congr 2
        rw [Win.c]
        field_simp
        norm_num
      _ ≤ _ := mul_le_mul_of_nonneg_right (pow_le_pow_right₀ h4 W.natDegree_P_le) hP.le
  rw [hΨP _ (W.good_n hxZ), norm_mul] at h1
  set v := ‖op (seq W.cII) W.n u x‖ with hv
  refine le_of_mul_le_mul_left ?_ hP
  calc ‖W.P.eval x‖ * (v * t ^ W.n) = ‖W.P.eval x‖ * v * t ^ W.n := by ring
    _ ≤ J * Real.exp (W.K ^ 27 * (1 - χ) ^ k) * (W.size (2 * T₀) * η) * t ^ W.n := by gcongr
    _ ≤ J * 3 * (((4 * t) ^ W.s / t ^ W.n * ((32 * W.K ^ 13) ^ (W.n ^ 2) * ‖W.P.eval x‖)) * η) * t ^ W.n := by
      have h5 := polyBound_nonneg W.P (ρ := 2 * (2 * T₀)) (by positivity)
      have h6 : (2 * (2 * T₀)) ^ W.s / (2 * T₀) ^ W.n ≤ (4 * t) ^ W.s / t ^ W.n :=
        div_le_div₀ (by positivity) (pow_le_pow_left₀ (by positivity) (by linarith) _) (by positivity)
          (pow_le_pow_left₀ ht0.le ht2 _)
      unfold size
      gcongr
    _ = _ := by rw [mul_pow 4 t]; field_simp

end Win

end GaussianCount
