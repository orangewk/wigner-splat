module

public import Mathlib.Algebra.Order.Ring.Pow
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The test function `(ρ² - (x - x₀)²) ^ N`

A lower bound for its integral over `[x₀ - ρ, x₀ + ρ]` and an upper bound in a complex neighbourhood.
-/

@[expose] public section

open Set MeasureTheory

namespace GaussianCount

/-- The function `z ↦ (ρ² - (z - x₀)²) ^ N`. -/
noncomputable def bump (x₀ ρ : ℝ) (N : ℕ) (z : ℂ) : ℂ := ((ρ : ℂ) ^ 2 - (z - x₀) ^ 2) ^ N

lemma bump_ofReal (x₀ ρ : ℝ) (N : ℕ) (x : ℝ) : bump x₀ ρ N x = (((ρ ^ 2 - (x - x₀) ^ 2) ^ N : ℝ) : ℂ) := by
  rw [bump]; push_cast; ring

lemma bump_nonneg {x₀ ρ : ℝ} (N : ℕ) {x : ℝ} (hx : x ∈ Icc (x₀ - ρ) (x₀ + ρ)) : 0 ≤ (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by
  refine pow_nonneg ?_ N
  have h1 : x - x₀ ≤ ρ := by linarith [hx.2]
  have h2 : -ρ ≤ x - x₀ := by linarith [hx.1]
  nlinarith

lemma integral_bump_ge {ρ : ℝ} (hρ : 0 < ρ) (x₀ : ℝ) {N : ℕ} (hN : 0 < N) :
    3 / 4 * ρ ^ (2 * N) * (ρ / N) ≤ ∫ x in (x₀ - ρ)..(x₀ + ρ), (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hcont : Continuous fun x : ℝ => (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by fun_prop
  set h : ℝ := ρ / (2 * N) with hh
  have hh0 : 0 < h := by positivity
  have hhρ : h ≤ ρ := div_le_self hρ.le (by linarith)
  have h1 : ∫ x in (x₀ - h)..(x₀ + h), (3 / 4 * ρ ^ (2 * N) : ℝ) ≤ ∫ x in (x₀ - h)..(x₀ + h), (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by
    refine intervalIntegral.integral_mono_on (by linarith) intervalIntegrable_const (hcont.intervalIntegrable _ _) fun x hx => ?_
    have h2 : (x - x₀) ^ 2 ≤ h ^ 2 := by
      have h3 : |x - x₀| ≤ h := abs_le.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩
      calc (x - x₀) ^ 2 = |x - x₀| ^ 2 := (sq_abs _).symm
        _ ≤ h ^ 2 := pow_le_pow_left₀ (abs_nonneg _) h3 2
    have h3 : h ^ 2 = ρ ^ 2 * (1 / (4 * N ^ 2)) := by rw [hh]; field_simp; ring
    have h4 : 1 / (4 * (N : ℝ) ^ 2) ≤ 1 / 4 := one_div_le_one_div_of_le (by norm_num) (by nlinarith)
    have h5 := one_add_mul_le_pow (a := -(1 / (4 * (N : ℝ) ^ 2))) (by linarith) N
    have h6 : (N : ℝ) * (1 / (4 * N ^ 2)) ≤ 1 / 4 := by
      rw [mul_one_div, div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    calc 3 / 4 * ρ ^ (2 * N) ≤ (1 + -(1 / (4 * (N : ℝ) ^ 2))) ^ N * ρ ^ (2 * N) :=
          mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      _ = (ρ ^ 2 - h ^ 2) ^ N := by rw [h3, pow_mul, ← mul_pow]; congr 1; ring
      _ ≤ (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by
          refine pow_le_pow_left₀ ?_ (by linarith) N
          nlinarith
  rw [intervalIntegral.integral_const, smul_eq_mul] at h1
  have h2 : ∫ x in (x₀ - h)..(x₀ + h), (ρ ^ 2 - (x - x₀) ^ 2) ^ N
      ≤ ∫ x in (x₀ - ρ)..(x₀ + ρ), (ρ ^ 2 - (x - x₀) ^ 2) ^ N := by
    refine intervalIntegral.integral_mono_interval (by linarith) (by linarith) (by linarith) ?_ (hcont.intervalIntegrable _ _)
    refine (ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun x hx => ?_)
    exact bump_nonneg N ⟨hx.1.le, hx.2⟩
  refine le_trans (le_of_eq ?_) (h1.trans h2)
  rw [hh]
  field_simp
  ring

lemma norm_bump_le {x₀ ρ : ℝ} (hρ : 0 < ρ) {N : ℕ} (hN : 0 < N) {z : ℂ} {y : ℝ} (hy : y ∈ Icc (x₀ - ρ) (x₀ + ρ))
    (hz : ‖z - y‖ ≤ ρ / N) : ‖bump x₀ ρ N z‖ ≤ 21 * ρ ^ (2 * N) := by
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hy1 : |y - x₀| ≤ ρ := abs_le.2 ⟨by linarith [hy.1], by linarith [hy.2]⟩
  have h1 : ‖(ρ : ℂ) ^ 2 - (z - x₀) ^ 2‖ ≤ ρ ^ 2 * (1 + 3 / N) := by
    have e1 : (ρ : ℂ) ^ 2 - (z - x₀) ^ 2 = ((ρ ^ 2 - (y - x₀) ^ 2 : ℝ) : ℂ) - (z - y) * (2 * ((y - x₀ : ℝ) : ℂ)) - (z - y) ^ 2 := by
      push_cast; ring
    have h2 : 0 ≤ ρ ^ 2 - (y - x₀) ^ 2 := by
      have := bump_nonneg 1 hy
      simpa using this
    rw [e1]
    calc _ ≤ ‖((ρ ^ 2 - (y - x₀) ^ 2 : ℝ) : ℂ)‖ + ‖(z - y) * (2 * ((y - x₀ : ℝ) : ℂ))‖ + ‖(z - y) ^ 2‖ :=
          (norm_sub_le _ _).trans (add_le_add (norm_sub_le _ _) le_rfl)
      _ = (ρ ^ 2 - (y - x₀) ^ 2) + ‖z - y‖ * (2 * |y - x₀|) + ‖z - y‖ ^ 2 := by
          rw [Complex.norm_real, Real.norm_of_nonneg h2, norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs, norm_pow,
            show ‖(2 : ℂ)‖ = 2 by norm_num]
      _ ≤ ρ ^ 2 + ρ / N * (2 * ρ) + ρ / N * ρ := by
          have h3 : ρ / N ≤ ρ := div_le_self hρ.le hN'
          have h4 : ‖z - y‖ * (2 * |y - x₀|) ≤ ρ / N * (2 * ρ) :=
            mul_le_mul hz (by linarith) (by positivity) (by positivity)
          have h5 : ‖z - y‖ ^ 2 ≤ ρ / N * ρ := by
            rw [pow_two]
            exact mul_le_mul hz (hz.trans h3) (norm_nonneg _) (by positivity)
          nlinarith [sq_nonneg (y - x₀)]
      _ = _ := by field_simp; ring
  have h2 : (1 + 3 / (N : ℝ)) ^ N ≤ 21 := by
    have h3 : 1 + 3 / (N : ℝ) ≤ Real.exp (3 / N) := by linarith [Real.add_one_le_exp (3 / (N : ℝ))]
    calc (1 + 3 / (N : ℝ)) ^ N ≤ Real.exp (3 / N) ^ N := pow_le_pow_left₀ (by positivity) h3 N
      _ = Real.exp 1 ^ 3 := by
          rw [← Real.exp_nat_mul, ← Real.exp_nat_mul]
          congr 1
          field_simp
          norm_num
      _ ≤ 2.7182818286 ^ 3 := pow_le_pow_left₀ (Real.exp_pos _).le Real.exp_one_lt_d9.le 3
      _ ≤ 21 := by norm_num
  rw [bump, norm_pow]
  calc _ ≤ (ρ ^ 2 * (1 + 3 / N)) ^ N := pow_le_pow_left₀ (norm_nonneg _) h1 N
    _ = (1 + 3 / (N : ℝ)) ^ N * ρ ^ (2 * N) := by rw [mul_pow, pow_mul]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right h2 (by positivity)

end GaussianCount
