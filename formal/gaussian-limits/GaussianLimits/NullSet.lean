module

public import GaussianLimits.Independence
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# The zeros of a nonzero polynomial have measure zero
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial

namespace GaussianLimits

variable {d : ℕ}

/-- The restriction of a polynomial to the line `t ↦ x + t y`. -/
lemma exists_polynomial_line (Q : MvPolynomial (Fin d) ℂ) (x y : Fin d → ℝ) :
    ∃ r : Polynomial ℂ, ∀ t : ℝ, r.eval (t : ℂ) = eval (toC (x + t • y)) Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => exact ⟨Polynomial.C a, fun t => by simp⟩
  | add p q hp hq =>
    obtain ⟨r, hr⟩ := hp
    obtain ⟨r', hr'⟩ := hq
    exact ⟨r + r', fun t => by rw [Polynomial.eval_add, hr, hr', map_add]⟩
  | mul_X p i hp =>
    obtain ⟨r, hr⟩ := hp
    refine ⟨r * (Polynomial.C (x i : ℂ) + Polynomial.X * Polynomial.C (y i : ℂ)), fun t => ?_⟩
    rw [Polynomial.eval_mul, hr, map_mul, eval_X]
    simp [mul_comm (t : ℂ)]

/-- The value of a nonzero polynomial is different from zero at almost every point of `ℝ^d`. -/
theorem ae_eval_toC_ne_zero {Q : MvPolynomial (Fin d) ℂ} (hQ : Q ≠ 0) :
    ∀ᵐ x : Fin d → ℝ, eval (toC x) Q ≠ 0 := by
  obtain ⟨x₀, h0⟩ : ∃ x₀ : Fin d → ℝ, eval (toC x₀) Q ≠ 0 := by
    by_contra h
    push Not at h
    exact hQ (eq_zero_of_eval_toC_eq_zero isOpen_univ ⟨0, trivial⟩ fun x _ => h x)
  have hline : ∀ y : Fin d → ℝ, ∀ᵐ t : ℝ, eval (toC (x₀ + t • y)) Q ≠ 0 := by
    intro y
    obtain ⟨r, hr⟩ := exists_polynomial_line Q x₀ y
    have hr0 : r ≠ 0 := by
      rintro rfl
      have := hr 0
      rw [Polynomial.eval_zero, zero_smul, add_zero] at this
      exact h0 this.symm
    have hfin : {t : ℝ | eval (toC (x₀ + t • y)) Q = 0}.Finite := by
      refine (r.roots.toFinset.finite_toSet.preimage Complex.ofReal_injective.injOn).subset fun t ht => ?_
      simp only [Set.mem_preimage, Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hr0,
        Polynomial.IsRoot.def, hr t]
      exact ht
    rw [ae_iff]
    simpa only [not_not] using hfin.measure_zero volume
  have hcont : Continuous fun q : ℝ × (Fin d → ℝ) => eval (toC (x₀ + q.1 • q.2)) Q :=
    (MvPolynomial.continuous_eval Q).comp
      (continuous_toC.comp (continuous_const.add (continuous_fst.smul continuous_snd)))
  have hmeas : MeasurableSet {q : ℝ × (Fin d → ℝ) | eval (toC (x₀ + q.1 • q.2)) Q ≠ 0} :=
    (isOpen_ne_fun hcont continuous_const).measurableSet
  have hprod : ∀ᵐ t : ℝ, ∀ᵐ y : Fin d → ℝ, eval (toC (x₀ + t • y)) Q ≠ 0 :=
    (Measure.ae_ae_comm (p := fun (t : ℝ) (y : Fin d → ℝ) => eval (toC (x₀ + t • y)) Q ≠ 0) hmeas).2
      (Eventually.of_forall hline)
  obtain ⟨t, ht, ht0⟩ := (hprod.and (Measure.ae_ne volume (0 : ℝ))).exists
  rw [ae_iff] at ht ⊢
  simp only [not_not] at ht ⊢
  have h1 : {y : Fin d → ℝ | eval (toC (x₀ + t • y)) Q = 0} =
      (t • ·) ⁻¹' ((x₀ + ·) ⁻¹' {x | eval (toC x) Q = 0}) := rfl
  rw [h1, Measure.addHaar_preimage_smul _ ht0, measure_preimage_add] at ht
  simpa [ht0] using ht

end GaussianLimits
