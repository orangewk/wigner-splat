module

public import GaussianLimits.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
public import Mathlib.Analysis.Calculus.FDeriv.Pi
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Complex.OperatorNorm

/-!
# Derivatives of sums of exponentials of polynomials
-/

@[expose] public section

open Filter Topology MvPolynomial
open scoped ContDiff

namespace GaussianLimits

variable {d : ℕ} {ι : Type*}

/-- Prefactors of the derivative in the direction of the `i`th coordinate. -/
noncomputable def dPre (i : Fin d) (P p : ι → MvPolynomial (Fin d) ℂ) : ι → MvPolynomial (Fin d) ℂ :=
  fun j => pderiv i (P j) + pderiv i (p j) * P j

/-- `toC` as a real linear map. -/
noncomputable def toCL (d : ℕ) : (Fin d → ℝ) →L[ℝ] (Fin d → ℂ) :=
  ContinuousLinearMap.pi fun i => Complex.ofRealCLM.comp (ContinuousLinearMap.proj i)

@[simp] lemma toCL_apply (x : Fin d → ℝ) : toCL d x = toC x := rfl

lemma hasFDerivAt_eval (p : MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ) :
    HasFDerivAt (fun z => eval z p)
      (∑ i, eval z (pderiv i p) • (ContinuousLinearMap.proj i : (Fin d → ℂ) →L[ℂ] ℂ)) z := by
  induction p using MvPolynomial.induction_on with
  | C a =>
    simp only [eval_C]
    convert hasFDerivAt_const (𝕜 := ℂ) (E := Fin d → ℂ) a z using 1
    apply ContinuousLinearMap.ext
    intro v
    simp [sum_apply, smul_apply]
  | add p q hp hq =>
    simp only [map_add]
    convert hp.fun_add hq using 1
    apply ContinuousLinearMap.ext
    intro v
    simp only [sum_apply, smul_apply, add_apply, smul_eq_mul, add_mul, Finset.sum_add_distrib]
  | mul_X p i hp =>
    have h := hp.mul (hasFDerivAt_apply (𝕜 := ℂ) i z)
    have e : (fun z : Fin d → ℂ => eval z (p * X i)) = fun z => eval z p * z i := by
      ext z; simp
    rw [e]
    convert h using 1
    apply ContinuousLinearMap.ext
    intro v
    simp only [sum_apply, smul_apply,
      ContinuousLinearMap.proj_apply, add_apply, smul_eq_mul, pderiv_mul,
      map_add, map_mul, eval_X, add_mul, Finset.sum_add_distrib, Finset.mul_sum]
    rw [add_comm]
    congr 1
    · rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj
        rw [pderiv_X_of_ne hj.symm]; simp
      · simp
    · exact Finset.sum_congr rfl fun j _ => by ring

lemma contDiff_eval (Q : MvPolynomial (Fin d) ℂ) : ContDiff ℂ ∞ fun z : Fin d → ℂ => eval z Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => simpa using contDiff_const
  | add p q hp hq => simpa using hp.add hq
  | mul_X p i hp =>
    simp only [map_mul, eval_X]
    exact hp.mul (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin d => ℂ) i).contDiff

lemma hasFDerivAt_expSum (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ) :
    HasFDerivAt (expSum S P p)
      (∑ i, expSum S (dPre i P p) p z • (ContinuousLinearMap.proj i : (Fin d → ℂ) →L[ℂ] ℂ)) z := by
  have h : HasFDerivAt (expSum S P p)
      (∑ j ∈ S, (eval z (P j) • (Complex.exp (eval z (p j)) •
        ∑ i, eval z (pderiv i (p j)) • (ContinuousLinearMap.proj i : (Fin d → ℂ) →L[ℂ] ℂ)) +
        Complex.exp (eval z (p j)) •
          ∑ i, eval z (pderiv i (P j)) • (ContinuousLinearMap.proj i : (Fin d → ℂ) →L[ℂ] ℂ))) z :=
    HasFDerivAt.fun_sum fun j _ => (hasFDerivAt_eval (P j) z).mul (hasFDerivAt_eval (p j) z).cexp
  convert h using 1
  apply ContinuousLinearMap.ext
  intro v
  simp only [expSum, dPre, sum_apply, smul_apply,
    ContinuousLinearMap.proj_apply, add_apply, smul_eq_mul, Finset.mul_sum,
    Finset.sum_mul, map_add, map_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

lemma differentiable_expSum (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) :
    Differentiable ℂ (expSum S P p) := fun z => (hasFDerivAt_expSum S P p z).differentiableAt

lemma continuous_expSum (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) :
    Continuous (expSum S P p) := (differentiable_expSum S P p).continuous

/-- The partial derivatives on `ℝ^d`. -/
lemma hasFDerivAt_expSum_toC (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (x : Fin d → ℝ) :
    HasFDerivAt (fun x => expSum S P p (toC x))
      (((∑ i, expSum S (dPre i P p) p (toC x) •
        (ContinuousLinearMap.proj i : (Fin d → ℂ) →L[ℂ] ℂ)).restrictScalars ℝ).comp (toCL d)) x :=
  ((hasFDerivAt_expSum S P p (toC x)).restrictScalars ℝ).comp x (toCL d).hasFDerivAt

lemma fderiv_expSum_toC (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (x : Fin d → ℝ) (i : Fin d) :
    fderiv ℝ (fun x => expSum S P p (toC x)) x (Pi.single i 1) = expSum S (dPre i P p) p (toC x) := by
  rw [(hasFDerivAt_expSum_toC S P p x).fderiv]
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars', toCL_apply,
    sum_apply, smul_apply, ContinuousLinearMap.proj_apply,
    smul_eq_mul]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Pi.single_eq_of_ne hj]
  · simp

end GaussianLimits
