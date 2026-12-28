module

public import GaussianCount.Initial
public import GaussianCount.Paths

/-!
# Growth of slow functions (Lemma 3.1 of the paper)

`growth`: a solution `g 0` of a system `g_i' = g_{i+1} + r_i g_i`, `g_N = 0`, is bounded on the circle of radius `t` by
its maximum on a short segment that ends at a point of the circle of radius `ρ`, if `ρ ≤ t ≤ 6ρ`, the two circles keep
a distance from the finite set `Z`, and the `r_i` are bounded away from `Z`.
-/

@[expose] public section

open Set

namespace GaussianCount

variable {Z : Finset ℂ} {N : ℕ} {r g : ℕ → ℂ → ℂ} {ρ t S c τ m : ℝ}

/-- The values of all components at the end point `ρ e` of the segment. -/
lemma vec_start (hN : 0 < N) (hρ : 0 < ρ)
    (hsys : ∀ x : ℂ, ‖x‖ ≤ 6 * ρ → (∀ z ∈ Z, c * ρ ≤ ‖x - z‖) → SysAt N r g ρ S x)
    (hρZ : ∀ z ∈ Z, 2 * c * ρ ≤ |ρ - ‖z‖|) (hτ : 0 < τ) (hτc : τ ≤ c) (hτ1 : τ ≤ 1)
    (hτS : 2 * (2 * N : ℝ) ^ N * (τ * S) * Real.exp (2 * N + 1) ≤ 1) {e : ℂ} (he : ‖e‖ = 1)
    (hm : ∀ y : ℝ, (1 - τ) * ρ ≤ y → y ≤ ρ → ‖g 0 (y * e)‖ ≤ m) :
    ‖vec N g ρ (ρ * e)‖ ≤ (N : ℝ) ^ N * τ⁻¹ ^ N * (2 * (2 * N : ℝ) ^ N * m) := by
  have hm0 : 0 ≤ m := (norm_nonneg _).trans (hm ρ (by nlinarith) le_rfl)
  set w : ℂ := ((-(ρ * τ) : ℝ) : ℂ) * e with hw
  have hwn : ‖w‖ = ρ * τ := by
    rw [hw, norm_mul, he, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_neg, abs_of_pos (by positivity)]
  set y : ℝ → ℂ := fun s => ((ρ * (1 - τ * s) : ℝ) : ℂ) * e with hy
  have hyd : ∀ s, HasDerivAt y w s := by
    intro s
    have h1 := ((((hasDerivAt_id s).const_mul τ).const_sub 1).const_mul ρ).ofReal_comp.mul_const e
    refine h1.congr_deriv ?_
    rw [hw]
    push_cast
    ring
  have hyn : ∀ s ∈ Icc (0 : ℝ) 1, ‖y s‖ = ρ * (1 - τ * s) := by
    intro s hs
    rw [hy]
    simp only
    rw [norm_mul, he, mul_one, Complex.norm_real, Real.norm_of_nonneg]
    exact mul_nonneg hρ.le (by nlinarith [hs.1, hs.2])
  have hyS : ∀ s ∈ Icc (0 : ℝ) 1, SysAt N r g ρ S (y s) := by
    intro s hs
    have hs1 := mul_nonneg (mul_nonneg hρ.le hτ.le) hs.1
    refine hsys _ (by rw [hyn s hs]; nlinarith) fun z hz => ?_
    have h1 := abs_norm_sub_norm_le (y s) z
    have h2 := hρZ z hz
    have h3 : |ρ - ‖z‖| ≤ |‖y s‖ - ‖z‖| + ρ * τ * s := by
      calc |ρ - ‖z‖| = |(‖y s‖ - ‖z‖) + ρ * τ * s| := by rw [hyn s hs]; congr 1; ring
        _ ≤ |‖y s‖ - ‖z‖| + |ρ * τ * s| := abs_add_le _ _
        _ = _ := by rw [abs_of_nonneg hs1]
    have h4 : ρ * τ * s ≤ c * ρ := by
      calc ρ * τ * s ≤ ρ * τ * 1 := mul_le_mul_of_nonneg_left hs.2 (by positivity)
        _ ≤ c * ρ := by nlinarith
    linarith
  set a : ℕ → ℝ → ℂ := fun i s => w ^ i / (i.factorial : ℂ) * g i (y s) with ha
  have hf : ∀ i : ℕ, (i.factorial : ℂ) ≠ 0 := fun i => Nat.cast_ne_zero.2 (Nat.factorial_ne_zero i)
  have h := initial_values (N := N) (a := a) (b := fun i s => w * r i (y s)) (η := τ * S) (m := m) hN ?_ ?_ ?_ hτS ?_
  · rw [pi_norm_le_iff_of_nonneg (by positivity)]
    intro i
    have h1 := h i i.2
    have hy0 : y 0 = ρ * e := by simp [hy]
    simp only [ha, hy0, norm_mul, norm_div, norm_pow, hwn, Complex.norm_natCast] at h1
    have hfi : (0 : ℝ) < (i : ℕ).factorial := Nat.cast_pos.2 (Nat.factorial_pos i)
    rw [vec, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ.le]
    calc ρ ^ (i : ℕ) * ‖g i (ρ * e)‖
        = ((i : ℕ).factorial : ℝ) * τ⁻¹ ^ (i : ℕ) * ((ρ * τ) ^ (i : ℕ) / (i : ℕ).factorial * ‖g i (ρ * e)‖) := by
          rw [mul_pow, inv_pow]
          field_simp
      _ ≤ (N : ℝ) ^ N * τ⁻¹ ^ N * (2 * (2 * N : ℝ) ^ N * m) := by
          refine mul_le_mul (mul_le_mul ?_ ?_ (by positivity) (by positivity)) h1 (by positivity) (by positivity)
          · calc ((i : ℕ).factorial : ℝ) ≤ (N.factorial : ℝ) := by exact_mod_cast Nat.factorial_le i.2.le
              _ ≤ (N : ℝ) ^ N := by exact_mod_cast Nat.factorial_le_pow N
          · exact pow_le_pow_right₀ (one_le_inv₀ hτ |>.2 hτ1) i.2.le
  · intro i hi s hs
    have h1 := (((hyS s hs).deriv i hi).scomp s (hyd s)).const_mul (w ^ i / (i.factorial : ℂ))
    refine h1.congr_deriv ?_
    simp only [ha, smul_eq_mul, Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    have h2 : (i : ℂ) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero i
    have h3 := hf i
    field_simp
    ring
  · intro s hs
    simp only [ha, (hyS s hs).last, mul_zero]
  · intro i hi s hs
    rw [norm_mul, hwn]
    calc ρ * τ * ‖r i (y s)‖ ≤ ρ * τ * (S / ρ) := mul_le_mul_of_nonneg_left ((hyS s hs).bound i hi) (by positivity)
      _ = τ * S := by field_simp
  · intro s hs
    simp only [ha, pow_zero, Nat.factorial_zero, Nat.cast_one, div_one, one_mul, hy]
    refine hm _ ?_ ?_
    · nlinarith [mul_nonneg (mul_nonneg hρ.le hτ.le) (sub_nonneg.2 hs.2)]
    · nlinarith [mul_nonneg (mul_nonneg hρ.le hτ.le) hs.1]

/-- **Lemma 3.1.** -/
theorem growth (hN : 0 < N) (hρ : 0 < ρ) (hS : 0 ≤ S) (h1 : ρ ≤ t) (h2 : t ≤ 6 * ρ) (hc : 0 < c)
    (hcZ : 4 * ((Z.card : ℝ) + 1) * c ≤ 1)
    (hsys : ∀ x : ℂ, ‖x‖ ≤ 6 * ρ → (∀ z ∈ Z, c * ρ ≤ ‖x - z‖) → SysAt N r g ρ S x)
    (hρZ : ∀ z ∈ Z, 2 * c * ρ ≤ |ρ - ‖z‖|) (htZ : ∀ z ∈ Z, 2 * c * t ≤ |t - ‖z‖|)
    (hτ : 0 < τ) (hτc : τ ≤ c)
    (hτS : 2 * (2 * N : ℝ) ^ N * (τ * S) * Real.exp (2 * N + 1) ≤ 1) {e : ℂ} (he : ‖e‖ = 1)
    (hm : ∀ y : ℝ, (1 - τ) * ρ ≤ y → y ≤ ρ → ‖g 0 (y * e)‖ ≤ m) {x : ℂ} (hx : ‖x‖ = t) :
    ‖g 0 x‖ ≤ Real.exp (53 * (1 + S)) * ((N : ℝ) ^ N * τ⁻¹ ^ N * (2 * (2 * N : ℝ) ^ N * m)) := by
  have ht : 0 < t := hρ.trans_le h1
  have hcρ : 0 < c * ρ := by positivity
  have hZ1 : (1 : ℝ) ≤ (Z.card : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) Z.card]
  have hc1 : c ≤ 1 := by nlinarith
  have hstart := vec_start hN hρ hsys hρZ hτ hτc (hτc.trans hc1) hτS he hm
  obtain ⟨u, hu, huZ⟩ := exists_direction Z hρ
  have hcirc : ∀ R : ℝ, ρ ≤ R → R ≤ 6 * ρ → (∀ z ∈ Z, 2 * c * R ≤ |R - ‖z‖|) → ∀ y : ℂ, ‖y‖ = R → SysAt N r g ρ S y := by
    intro R hR hR' hRZ y hy
    refine hsys y (hy.le.trans hR') fun z hz => ?_
    have h3 := abs_norm_sub_norm_le y z
    rw [hy] at h3
    have h4 := hRZ z hz
    nlinarith
  have hray : ∀ a : ℝ, ρ ≤ a → a ≤ t → SysAt N r g ρ S (a * u) := by
    intro a ha hat
    refine hsys _ ?_ fun z hz => (le_trans ?_ (huZ z hz a ha))
    · rw [norm_mul, hu, mul_one, Complex.norm_real, Real.norm_of_nonneg (hρ.le.trans ha)]
      exact hat.trans h2
    · rw [le_div_iff₀ (by positivity)]
      nlinarith
  have hnρ : ∀ v : ℂ, ‖v‖ = 1 → ‖(ρ : ℂ) * v‖ = ρ := fun v hv => by
    rw [norm_mul, hv, mul_one, Complex.norm_real, Real.norm_of_nonneg hρ.le]
  have hnt : ‖(t : ℂ) * u‖ = t := by rw [norm_mul, hu, mul_one, Complex.norm_real, Real.norm_of_nonneg ht.le]
  have a1 := vec_arc (N := N) (r := r) (g := g) hρ hS hρ (by linarith) (hnρ e he) (hnρ u hu) (hcirc ρ le_rfl (by linarith) hρZ)
  have a2 := vec_ray (N := N) (r := r) (g := g) hρ hS h1 h2 hu hray
  have a3 := vec_arc (N := N) (r := r) (g := g) hρ hS ht h2 hnt hx (hcirc t h1 h2 htZ)
  have h0 : ‖g 0 x‖ ≤ ‖vec N g ρ x‖ := by
    have := norm_le_pi_norm (vec N g ρ x) ⟨0, hN⟩
    simpa [vec] using this
  calc ‖g 0 x‖ ≤ ‖vec N g ρ x‖ := h0
    _ ≤ Real.exp (24 * (1 + S)) * (Real.exp (5 * (1 + S)) * (Real.exp (24 * (1 + S)) * ‖vec N g ρ (ρ * e)‖)) :=
        a3.trans (mul_le_mul_of_nonneg_left (a2.trans (mul_le_mul_of_nonneg_left a1 (Real.exp_pos _).le)) (Real.exp_pos _).le)
    _ = Real.exp (53 * (1 + S)) * ‖vec N g ρ (ρ * e)‖ := by
        rw [← mul_assoc, ← mul_assoc, ← Real.exp_add, ← Real.exp_add]
        congr 2
        ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hstart (Real.exp_pos _).le

end GaussianCount
