module

public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.LinearAlgebra.Matrix.Symmetric
public import Mathlib.MeasureTheory.Function.LpSeminorm.Defs
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-!
# Definitions that the main theorems rely on
-/

@[expose] public section

open MeasureTheory Matrix Polynomial

namespace GaussianCount

/-- The function `f` has a jump of order `s` at `x₀`, with the constants `γ`, `δ`, `C₀`, the polynomial `p` and the
coefficients `aR` on the right and `aL` on the left (formula (1.1) of the paper): for almost all `x` with
`0 < ± x < δ` one has `|f (x₀ + x) - p x - a x ^ s| ≤ C₀ |x| ^ (s + γ)`, where `a = aR` for `x > 0` and `a = aL` for
`x < 0`.  The conditions `0 < γ ≤ 1`, `0 < δ ≤ 1`, `0 ≤ C₀` and `aR ≠ aL` are hypotheses of the theorems. -/
structure HasJump (f : ℝ → ℂ) (x₀ : ℝ) (s : ℕ) (γ δ C₀ : ℝ) (p : ℂ[X]) (aR aL : ℂ) : Prop where
  degree_lt : p.degree < s
  right : ∀ᵐ x : ℝ, 0 < x → x < δ → ‖f (x₀ + x) - p.eval (x : ℂ) - aR * (x : ℂ) ^ s‖ ≤ C₀ * |x| ^ ((s : ℝ) + γ)
  left : ∀ᵐ x : ℝ, -δ < x → x < 0 → ‖f (x₀ + x) - p.eval (x : ℂ) - aL * (x : ℂ) ^ s‖ ≤ C₀ * |x| ^ ((s : ℝ) + γ)

/-- The space `ℝ^d` with the Euclidean norm. -/
abbrev Rd (d : ℕ) : Type := EuclideanSpace ℝ (Fin d)

variable {d : ℕ}

/-- The function `x ↦ exp (½ xᵀ A x + bᵀ x)` on `ℝ^d`. -/
noncomputable def gaussian (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (x : Rd d) : ℂ :=
  Complex.exp (1 / 2 * ((fun i => (x i : ℂ)) ⬝ᵥ A *ᵥ fun i => (x i : ℂ)) + b ⬝ᵥ fun i => (x i : ℂ))

/-- `A` is symmetric and its real part is negative definite.  Then `gaussian A b` is called a Gaussian. -/
structure IsGaussianMatrix (A : Matrix (Fin d) (Fin d) ℂ) : Prop where
  symm : A.IsSymm
  neg : ∀ x : Fin d → ℝ, x ≠ 0 → x ⬝ᵥ A.map Complex.re *ᵥ x < 0

/-- There is a sum `F` of `k` multiples of Gaussians on `ℝ^d` with `‖f - F‖ ≤ ε ‖f‖` in `L²(ℝ^d)`.
The number `N_ε(f)` of the paper is the least such `k`. -/
def Approx (f : Rd d → ℂ) (ε : ℝ) (k : ℕ) : Prop :=
  ∃ (c : Fin k → ℂ) (A : Fin k → Matrix (Fin d) (Fin d) ℂ) (b : Fin k → Fin d → ℂ), (∀ j, IsGaussianMatrix (A j)) ∧
    eLpNorm (fun x => f x - ∑ j, c j * gaussian (A j) (b j) x) 2 volume ≤ ENNReal.ofReal ε * eLpNorm f 2 volume

/-- The same for functions on `ℝ`: there is a sum `F` of `k` multiples of Gaussians `x ↦ exp (a x² / 2 + b x)`,
`Re a < 0`, with `‖f - F‖ ≤ ε ‖f‖` in `L²(ℝ)`. -/
def ApproxReal (f : ℝ → ℂ) (ε : ℝ) (k : ℕ) : Prop :=
  ∃ c a b : Fin k → ℂ, (∀ j, (a j).re < 0) ∧
    eLpNorm (fun x : ℝ => f x - ∑ j, c j * Complex.exp (a j * (x : ℂ) ^ 2 / 2 + b j * x)) 2 volume
      ≤ ENNReal.ofReal ε * eLpNorm f 2 volume

end GaussianCount
