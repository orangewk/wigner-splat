module

public import GaussianLimits.Annihilation
public import GaussianLimits.Calculus
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Algebra.Polynomial.Eval.Coeff
public import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# Restriction of polynomials to lines through the origin

`line r` is the polynomial `t ↦ r (t z)` in `t`; its coefficients are polynomials in `z`.
-/

@[expose] public section

open MvPolynomial Finset
open scoped Nat

namespace GaussianLimits

variable {d : ℕ}

/-- The polynomial `t ↦ r (t z)` in `t`, whose coefficients are polynomials in `z`. -/
noncomputable def line : MvPolynomial (Fin d) ℂ →ₐ[ℂ] Polynomial (MvPolynomial (Fin d) ℂ) :=
  aeval fun i => Polynomial.C (X i) * Polynomial.X

lemma line_X (i : Fin d) : line (X i : MvPolynomial (Fin d) ℂ) = Polynomial.C (X i) * Polynomial.X :=
  aeval_X _ i

lemma eval_map_line (r : MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ) (t : ℂ) :
    ((line r).map (eval z)).eval t = eval (t • z) r := by
  induction r using MvPolynomial.induction_on with
  | C a => simp [line, Polynomial.algebraMap_apply, MvPolynomial.algebraMap_eq]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    simp only [map_mul, Polynomial.map_mul, Polynomial.eval_mul, hp, line_X, Polynomial.map_C,
      Polynomial.map_X, Polynomial.eval_C, Polynomial.eval_X, eval_X, Pi.smul_apply, smul_eq_mul]
    ring

lemma line_monomial (α : Fin d →₀ ℕ) (a : ℂ) :
    line (monomial α a) = Polynomial.C (monomial α a) * Polynomial.X ^ α.degree := by
  rw [line, aeval_monomial, Finsupp.prod_fintype _ _ (fun i => by simp)]
  simp only [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, ← Finsupp.degree_eq_sum]
  rw [← mul_assoc]
  congr 1
  rw [monomial_eq, map_mul, Finsupp.prod_fintype _ _ (fun i => by simp), map_prod]
  simp [Polynomial.algebraMap_apply, MvPolynomial.algebraMap_eq]

lemma line_eq_sum {m : ℕ} {r : MvPolynomial (Fin d) ℂ} (hr : r.totalDegree ≤ m) :
    line r = ∑ α ∈ monos d m, Polynomial.C (monomial α (r.coeff α)) * Polynomial.X ^ α.degree := by
  conv_lhs => rw [r.as_sum]
  rw [map_sum, Finset.sum_subset (support_subset_monos hr) fun α _ h => by
    rw [notMem_support_iff.1 h]; simp]
  exact Finset.sum_congr rfl fun α _ => line_monomial α _

lemma natDegree_line_le {m : ℕ} {r : MvPolynomial (Fin d) ℂ} (hr : r.totalDegree ≤ m) :
    (line r).natDegree ≤ m := by
  rw [line_eq_sum hr]
  refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun α hα => ?_
  exact (Polynomial.natDegree_C_mul_X_pow_le _ _).trans (mem_monos.1 hα)

lemma coeff_line_zero (r : MvPolynomial (Fin d) ℂ) : (line r).coeff 0 = C (constantCoeff r) := by
  induction r using MvPolynomial.induction_on with
  | C a => simp [line, Polynomial.algebraMap_apply, MvPolynomial.algebraMap_eq]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp => simp [line_X, Polynomial.mul_coeff_zero]

/-! ### Homogeneity -/

/-- The coefficient of `t ^ i` is homogeneous of degree `i + e`. -/
def Hom (e : ℕ) (G : Polynomial (MvPolynomial (Fin d) ℂ)) : Prop :=
  ∀ i, (G.coeff i).IsHomogeneous (i + e)

lemma hom_line (r : MvPolynomial (Fin d) ℂ) : Hom 0 (line r) := by
  intro i
  rw [line_eq_sum le_rfl, Polynomial.finsetSum_coeff]
  refine IsHomogeneous.sum _ _ _ fun α _ => ?_
  rw [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
  by_cases h : i = α.degree
  · simpa [h] using isHomogeneous_monomial (r.coeff α) rfl
  · simpa [h] using isHomogeneous_zero (Fin d) ℂ (i + 0)

lemma Hom.add {e : ℕ} {G H : Polynomial (MvPolynomial (Fin d) ℂ)} (hG : Hom e G) (hH : Hom e H) :
    Hom e (G + H) := fun i => by
  rw [Polynomial.coeff_add]; exact (hG i).add (hH i)

lemma Hom.sub {e : ℕ} {G H : Polynomial (MvPolynomial (Fin d) ℂ)} (hG : Hom e G) (hH : Hom e H) :
    Hom e (G - H) := fun i => by
  rw [Polynomial.coeff_sub]; exact (hG i).sub (hH i)

lemma Hom.mul {e e' : ℕ} {G H : Polynomial (MvPolynomial (Fin d) ℂ)} (hG : Hom e G) (hH : Hom e' H) :
    Hom (e + e') (G * H) := fun i => by
  rw [Polynomial.coeff_mul]
  refine IsHomogeneous.sum _ _ _ fun x hx => ?_
  have h := (hG x.1).mul (hH x.2)
  have : x.1 + e + (x.2 + e') = i + (e + e') := by
    rw [← Finset.mem_antidiagonal.1 hx]; ring
  rwa [this] at h

lemma Hom.derivative {e : ℕ} {G : Polynomial (MvPolynomial (Fin d) ℂ)} (hG : Hom e G) :
    Hom (e + 1) (Polynomial.derivative G) := fun i => by
  rw [Polynomial.coeff_derivative]
  have h := (hG (i + 1)).mul (isHomogeneous_C (Fin d) ((i : ℂ) + 1))
  have e1 : i + 1 + e + 0 = i + (e + 1) := by ring
  rw [e1] at h
  simpa using h

lemma Hom.steps {ι : Type*} {p : ι → Polynomial (MvPolynomial (Fin d) ℂ)} (hp : ∀ i, Hom 0 (p i)) (i : ι)
    (l : List ι) : ∀ {e : ℕ} {a : Polynomial (MvPolynomial (Fin d) ℂ)}, Hom e a →
      Hom (e + l.length) (steps (fun _ => Polynomial.derivative) p i l a) := by
  induction l with
  | nil => exact fun h => h
  | cons j l ih =>
    intro e a ha
    rw [steps_cons, List.length_cons, show e + (l.length + 1) = e + 1 + l.length by ring]
    refine ih (Hom.add ha.derivative ?_)
    have := ((hp i).derivative.sub (hp j).derivative).mul ha
    rwa [show 0 + 1 + e = e + 1 by ring] at this

/-! ### Linearity of the steps -/

lemma steps_add {A ι : Type*} [CommRing A] {δ : ι → A → A} (hδ : ∀ j a b, δ j (a + b) = δ j a + δ j b)
    (p : ι → A) (i : ι) (l : List ι) : ∀ a b, steps δ p i l (a + b) = steps δ p i l a + steps δ p i l b := by
  induction l with
  | nil => exact fun _ _ => rfl
  | cons j l ih =>
    intro a b
    rw [steps_cons, steps_cons, steps_cons, ← ih]
    congr 1
    simp only [step, hδ]
    ring

lemma steps_smul {A ι : Type*} [CommRing A] [Algebra ℂ A] {δ : ι → A → A} (c : ℂ)
    (hδ : ∀ j a, δ j (c • a) = c • δ j a) (p : ι → A) (i : ι) (l : List ι) :
    ∀ a, steps δ p i l (c • a) = c • steps δ p i l a := by
  induction l with
  | nil => exact fun _ => rfl
  | cons j l ih =>
    intro a
    rw [steps_cons, steps_cons, ← ih]
    congr 1
    simp only [step, hδ, smul_add, mul_smul_comm]

/-! ### The derivative along the line -/

lemma exists_norm_derivative_line_le (d m : ℕ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ r : MvPolynomial (Fin d) ℂ,
    r.totalDegree ≤ m → ∀ (z : Fin d → ℂ) (t : ℝ), t ∈ Set.Icc (0 : ℝ) 1 →
      ‖(Polynomial.derivative ((line r).map (eval z))).eval (t : ℂ)‖ ≤ C * coeffNorm r * (1 + ‖z‖) ^ m := by
  refine ⟨(monos d m).card * m, by positivity, fun r hr z t ht => ?_⟩
  have h1 : (1 : ℝ) ≤ 1 + ‖z‖ := le_add_of_nonneg_right (norm_nonneg z)
  rw [line_eq_sum hr, Polynomial.map_sum, Polynomial.derivative_sum, Polynomial.eval_finsetSum]
  refine (norm_sum_le _ _).trans ?_
  rw [mul_assoc, mul_assoc, ← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun α hα => ?_
  have hα' := mem_monos.1 hα
  rw [Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, Polynomial.map_X,
    Polynomial.derivative_C_mul_X_pow, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
    Polynomial.eval_X, eval_monomial, Finsupp.prod_fintype _ _ (fun i => by simp)]
  rw [norm_mul, norm_mul, norm_mul, norm_prod, norm_pow, Complex.norm_natCast, Complex.norm_real,
    Real.norm_of_nonneg ht.1]
  have h2 : ∏ i, ‖z i ^ α i‖ ≤ (1 + ‖z‖) ^ m := by
    calc ∏ i, ‖z i ^ α i‖ ≤ ∏ i, (1 + ‖z‖) ^ α i := by
          refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i _ => ?_
          rw [norm_pow]
          exact pow_le_pow_left₀ (norm_nonneg _) ((norm_le_pi_norm z i).trans (by linarith)) _
      _ = (1 + ‖z‖) ^ α.degree := by rw [Finset.prod_pow_eq_pow_sum, Finsupp.degree_eq_sum]
      _ ≤ (1 + ‖z‖) ^ m := pow_le_pow_right₀ h1 hα'
  have h3 : (α.degree : ℝ) ≤ m := by exact_mod_cast hα'
  have h4 : t ^ (α.degree - 1) ≤ 1 := pow_le_one₀ ht.1 ht.2
  have h5 := norm_coeff_le r α
  have h6 := coeffNorm_nonneg r
  calc ‖r.coeff α‖ * (∏ i, ‖z i ^ α i‖) * α.degree * t ^ (α.degree - 1)
      ≤ coeffNorm r * (1 + ‖z‖) ^ m * m * 1 := by
        gcongr
        exact pow_nonneg ht.1 _
    _ = m * (coeffNorm r * (1 + ‖z‖) ^ m) := by ring

end GaussianLimits
