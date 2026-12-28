module

public import GaussianCount.Codes

/-!
# The size of an exponent at a given radius (Section 2.1)
-/

@[expose] public section

open Polynomial

namespace GaussianCount

/-- `λ_j(h) = max (h |α|, 2 h² |β|)` for `j = (α, β)`: the size of `h q_j'` on the disc of radius `h`. -/
noncomputable def lam (j : ℂ × ℂ) (h : ℝ) : ℝ := max (h * ‖j.1‖) (2 * h ^ 2 * ‖j.2‖)

lemma lam_nonneg (j : ℂ × ℂ) {h : ℝ} (hh : 0 ≤ h) : 0 ≤ lam j h := le_max_of_le_left (by positivity)

lemma lam_mono (j : ℂ × ℂ) {h h' : ℝ} (hh : 0 ≤ h) (hle : h ≤ h') : lam j h ≤ lam j h' := by
  refine max_le_max (mul_le_mul_of_nonneg_right hle (norm_nonneg _)) (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hh hle 2) (by norm_num)

lemma mul_lam_le (j : ℂ × ℂ) {a h : ℝ} (ha : 1 ≤ a) : a * lam j h ≤ lam j (a * h) := by
  rw [lam, lam, mul_max_of_nonneg _ _ (by linarith)]
  refine max_le_max (le_of_eq (by ring)) ?_
  have h1 : 0 ≤ 2 * h ^ 2 * ‖j.2‖ := by positivity
  calc a * (2 * h ^ 2 * ‖j.2‖) ≤ a ^ 2 * (2 * h ^ 2 * ‖j.2‖) := mul_le_mul_of_nonneg_right (by nlinarith) h1
    _ = _ := by ring

lemma lam_mul_le (j : ℂ × ℂ) {a h : ℝ} (ha : 1 ≤ a) (hh : 0 ≤ h) : lam j (a * h) ≤ a ^ 2 * lam j h := by
  rw [lam, lam, mul_max_of_nonneg _ _ (by positivity)]
  refine max_le_max ?_ (le_of_eq (by ring))
  have h1 : 0 ≤ h * ‖j.1‖ := by positivity
  calc a * h * ‖j.1‖ = a * (h * ‖j.1‖) := by ring
    _ ≤ a ^ 2 * (h * ‖j.1‖) := mul_le_mul_of_nonneg_right (by nlinarith) h1

/-- The derivative of the exponent on the disc of radius `a h`. -/
lemma norm_derivative_le (j : ℂ × ℂ) {a h : ℝ} (hh : 0 < h) {x : ℂ} (hx : ‖x‖ ≤ a * h) :
    ‖(derivative (quadPoly j)).eval x‖ ≤ (1 + a) * lam j h / h := by
  rw [le_div_iff₀ hh, eval_derivative_quadPoly]
  have h1 : h * ‖j.1‖ ≤ lam j h := le_max_left _ _
  have h2 : 2 * h ^ 2 * ‖j.2‖ ≤ lam j h := le_max_right _ _
  have ha : 0 ≤ a := by
    by_contra hneg
    nlinarith [norm_nonneg x]
  calc ‖j.1 + 2 * j.2 * x‖ * h ≤ (‖j.1‖ + 2 * ‖j.2‖ * ‖x‖) * h := by
        refine mul_le_mul_of_nonneg_right ((norm_add_le _ _).trans (le_of_eq ?_)) hh.le
        rw [norm_mul, norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num]
    _ ≤ (‖j.1‖ + 2 * ‖j.2‖ * (a * h)) * h := by gcongr
    _ = h * ‖j.1‖ + a * (2 * h ^ 2 * ‖j.2‖) := by ring
    _ ≤ lam j h + a * lam j h := add_le_add h1 (mul_le_mul_of_nonneg_left h2 ha)
    _ = _ := by ring

/-- The exponents that are neither small at the radius `b` nor large at the radius `a`.  With `a = T₀ / A` and
`b = 5 T₁` these are the active terms for the interval `[T₀, T₁]`. -/
noncomputable def active (S : Finset (ℂ × ℂ)) (a b : ℝ) : Finset (ℂ × ℂ) :=
  open Classical in S.filter fun j => lam j a ≤ 1 ∧ 1 ≤ lam j b

end GaussianCount
