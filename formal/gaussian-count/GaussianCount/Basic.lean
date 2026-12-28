module

public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Terms, Wronskians and the operators that annihilate the terms

A term is a product `f * exp q` with polynomials `f` and `q` in one variable.  A finite list of terms is
given by a sequence `t : ℕ → Term` and a length `n`; the values `t i` with `n ≤ i` are not used.
-/

@[expose] public section

open Polynomial

namespace GaussianCount

/-- The function `coef * exp expo`. -/
structure Term where
  /-- the polynomial factor -/
  coef : ℂ[X]
  /-- the exponent -/
  expo : ℂ[X]

/-- The function on `ℂ` that belongs to a term. -/
noncomputable def Term.fn (a : Term) (x : ℂ) : ℂ := a.coef.eval x * Complex.exp (a.expo.eval x)

/-- The polynomial `p` for which the derivative of order `i` of `a.fn` is `p * exp a.expo`. -/
noncomputable def Term.pre (a : Term) : ℕ → ℂ[X]
  | 0 => a.coef
  | i + 1 => derivative (a.pre i) + derivative a.expo * a.pre i

/-- The Wronskian determinant of the first `n` terms is this polynomial times the exponential functions
of the terms. -/
noncomputable def wr (t : ℕ → Term) (n : ℕ) : ℂ[X] :=
  (Matrix.of fun i j : Fin n => (t j).pre i).det

/-- The coefficient `r_i` of the factor with the number `i` (the first one has the number `0`). -/
noncomputable def rr (t : ℕ → Term) (i : ℕ) (x : ℂ) : ℂ :=
  (derivative (t i).expo).eval x + (derivative (wr t (i + 1))).eval x / (wr t (i + 1)).eval x
    - (derivative (wr t i)).eval x / (wr t i).eval x

/-- The operator `∂ - r`. -/
noncomputable def step (r u : ℂ → ℂ) (x : ℂ) : ℂ := deriv u x - r x * u x

/-- The operator `(∂ - r_{n-1}) ⋯ (∂ - r_0)`.  It annihilates the first `n` terms. -/
noncomputable def op (t : ℕ → Term) : ℕ → (ℂ → ℂ) → ℂ → ℂ
  | 0, u => u
  | n + 1, u => step (rr t n) (op t n u)

/-- The points at which none of the first `n + 1` Wronskians vanishes. -/
def good (t : ℕ → Term) (n : ℕ) : Set ℂ := {x | ∀ i ≤ n, (wr t i).eval x ≠ 0}

@[simp] lemma wr_zero (t : ℕ → Term) : wr t 0 = 1 := Matrix.det_isEmpty

@[simp] lemma op_zero (t : ℕ → Term) (u : ℂ → ℂ) : op t 0 u = u := rfl

lemma op_succ (t : ℕ → Term) (n : ℕ) (u : ℂ → ℂ) : op t (n + 1) u = step (rr t n) (op t n u) := rfl

lemma good_anti (t : ℕ → Term) {m n : ℕ} (h : m ≤ n) : good t n ⊆ good t m :=
  fun _ hx i hi => hx i (hi.trans h)

end GaussianCount
