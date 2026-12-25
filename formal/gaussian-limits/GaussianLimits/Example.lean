module

public import GaussianLimits.MainGaussian

/-!
# The hypotheses of the theorem on Gaussians can be satisfied

The constant sequence with the single Gaussian `exp (-x² / 2)` satisfies the hypotheses of
`limit_of_gaussian_sums`.  So the theorem is not vacuous.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix

namespace GaussianLimits

theorem exists_gaussian_sums_with_limit :
    ∃ (c : ℕ → Fin 1 → ℂ) (A : ℕ → Fin 1 → Matrix (Fin 1) (Fin 1) ℂ) (b : ℕ → Fin 1 → Fin 1 → ℂ)
      (f : (Fin 1 → ℝ) → ℂ), (∀ n j, IsGaussianMatrix (A n j)) ∧ MemLp f 2 volume ∧ (∀ x, f x ≠ 0) ∧
      ∀ h : (Fin 1 → ℝ) → ℂ, MemLp h 2 volume →
        Tendsto (fun n => ∫ x, (∑ j, c n j * gaussian (A n j) (b n j) x) * h x) atTop
          (𝓝 (∫ x, f x * h x)) := by
  have hA : IsGaussianMatrix (-1 : Matrix (Fin 1) (Fin 1) ℂ) := by
    refine ⟨by simp [IsSymm], fun x hx => ?_⟩
    have hx0 : x 0 ≠ 0 := fun h => hx (by ext i; fin_cases i; exact h)
    have h1 : x ⬝ᵥ (-1 : Matrix (Fin 1) (Fin 1) ℂ).map Complex.re *ᵥ x = -(x 0 * x 0) := by
      simp [dotProduct, mulVec]
    rw [h1]
    linarith [mul_self_pos.2 hx0]
  let F := schwartzOfEntire (expSum {(0 : Fin 1)} (fun _ => 1) (fun _ => quad (-1) 0)) (contDiff_expSum _ _ _)
    (exists_strip_bound_expSum _ _ _ fun j _ => ⟨_, _, hA, rfl⟩)
  have hF : ∀ x, F x = gaussian (-1) 0 x := fun x => by
    rw [schwartzOfEntire_apply, expSum, Finset.sum_singleton, gaussian_eq, map_one, one_mul]
  have hF' : (fun x => F x) = gaussian (-1 : Matrix (Fin 1) (Fin 1) ℂ) 0 := funext hF
  have hm : MemLp (gaussian (-1 : Matrix (Fin 1) (Fin 1) ℂ) 0) 2 volume := by
    rw [← hF']
    exact F.memLp 2 volume
  exact ⟨fun _ _ => 1, fun _ _ => -1, fun _ _ => 0, gaussian (-1) 0, fun _ _ => hA, hm,
    fun x => Complex.exp_ne_zero _, fun h _ => by simp⟩

end GaussianLimits
