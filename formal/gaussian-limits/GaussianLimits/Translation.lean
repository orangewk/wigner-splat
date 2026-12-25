module

public import GaussianLimits.Basic
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Topology.Algebra.Polynomial

/-!
# Translations

Translates of a square integrable function tend to zero in the sense of distributions.  Nonzero polynomials
do not have this property.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial

namespace GaussianLimits

variable {d : ℕ}

/-- If `f` is square integrable and `|v n| → ∞`, the translates `f (x + v n)`, multiplied by functions of absolute
value at most one, tend to zero in the sense of distributions. -/
theorem tendsto_integral_translate {f : (Fin d → ℝ) → ℂ} (hf : MemLp f 2 volume) {v : ℕ → Fin d → ℝ}
    (hv : Tendsto (fun n => ‖v n‖) atTop atTop) {ψ : ℕ → (Fin d → ℝ) → ℂ} (hψ : ∀ n x, ‖ψ n x‖ ≤ 1)
    {φ : (Fin d → ℝ) → ℂ} (hφ : Continuous φ) (hφc : HasCompactSupport φ) :
    Tendsto (fun n => ∫ x, ψ n x * f (x + v n) * φ x) atTop (𝓝 0) := by
  set K := tsupport φ with hK
  have hKc : IsCompact K := hφc
  have hKm : MeasurableSet K := (isClosed_tsupport φ).measurableSet
  have hf2 : Integrable fun y => ‖f y‖ ^ 2 := hf.integrable_norm_pow two_ne_zero
  have hmass : Tendsto (fun n => ∫ y, K.indicator (fun _ => (1 : ℝ)) (y - v n) * ‖f y‖ ^ 2) atTop (𝓝 0) := by
    have h0 : (0 : ℝ) = ∫ _ : Fin d → ℝ, (0 : ℝ) := by simp
    rw [h0]
    refine tendsto_integral_of_dominated_convergence (fun y => ‖f y‖ ^ 2) (fun n => ?_) hf2 (fun n => ?_) ?_
    · exact ((measurable_const.indicator hKm).comp (measurable_id.sub_const _)).aestronglyMeasurable.mul
        hf2.aestronglyMeasurable
    · refine Eventually.of_forall fun y => ?_
      by_cases h : y - v n ∈ K <;> simp [h]
    · refine Eventually.of_forall fun y => ?_
      obtain ⟨R, hR⟩ := hKc.isBounded.subset_closedBall 0
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [hv.eventually_gt_atTop (R + ‖y‖)] with n hn
      have h1 : y - v n ∉ K := fun h => by
        have h2 := mem_closedBall_zero_iff.1 (hR h)
        have h3 : ‖v n‖ ≤ ‖y‖ + ‖y - v n‖ := by
          calc ‖v n‖ = ‖y - (y - v n)‖ := by congr 1; abel
            _ ≤ ‖y‖ + ‖y - v n‖ := norm_sub_le _ _
        linarith
      simp [h1]
  have hφ2 : MemLp φ 2 volume := hφ.memLp_of_hasCompactSupport hφc
  have hb : ∀ n, ‖∫ x, ψ n x * f (x + v n) * φ x‖ ≤
      (∫ y, K.indicator (fun _ => (1 : ℝ)) (y - v n) * ‖f y‖ ^ 2) ^ (1 / 2 : ℝ) *
        (∫ x, ‖φ x‖ ^ (2 : ℝ)) ^ (1 / 2 : ℝ) := by
    intro n
    have hft : MemLp (fun x => f (x + v n)) 2 volume :=
      hf.comp_measurePreserving (measurePreserving_add_right volume (v n))
    set g : (Fin d → ℝ) → ℂ := K.indicator fun x => f (x + v n) with hg
    have hgm : MemLp g 2 volume := hft.indicator hKm.nullMeasurableSet
    have h1 : ‖∫ x, ψ n x * f (x + v n) * φ x‖ ≤ ∫ x, ‖g x‖ * ‖φ x‖ := by
      refine (norm_integral_le_integral_norm _).trans (integral_mono_of_nonneg
        (Eventually.of_forall fun x => norm_nonneg _) (hgm.norm.integrable_mul hφ2.norm)
        (Eventually.of_forall fun x => ?_))
      dsimp only
      rw [norm_mul, norm_mul]
      by_cases hx : x ∈ K
      · rw [hg, Set.indicator_of_mem hx]
        gcongr
        exact mul_le_of_le_one_left (norm_nonneg _) (hψ n x)
      · rw [image_eq_zero_of_notMem_tsupport hx]
        simp
    have h2 := integral_mul_norm_le_Lp_mul_Lq (μ := volume) Real.HolderConjugate.two_two (f := g) (g := φ)
      (by simpa using hgm) (by simpa using hφ2)
    refine h1.trans (h2.trans_eq ?_)
    congr 2
    rw [← integral_add_right_eq_self
      (fun y => K.indicator (fun _ => (1 : ℝ)) (y - v n) * ‖f y‖ ^ 2) (v n)]
    congr 1
    ext x
    rw [add_sub_cancel_right, Real.rpow_two]
    by_cases hx : x ∈ K <;> simp [hg, hx]
  refine squeeze_zero_norm hb ?_
  have h3 := (hmass.rpow_const (p := (1 / 2 : ℝ)) (Or.inr (by norm_num))).mul_const
    ((∫ x, ‖φ x‖ ^ (2 : ℝ)) ^ (1 / 2 : ℝ))
  have h4 : (0 : ℝ) ^ (1 / 2 : ℝ) = 0 := Real.zero_rpow (by norm_num)
  rwa [h4, zero_mul] at h3

/-- A polynomial in one variable that tends to zero along a sequence that tends to infinity is zero. -/
lemma polynomial_eq_zero_of_tendsto {r : Polynomial ℂ} {t : ℕ → ℂ} (ht : Tendsto (fun n => ‖t n‖) atTop atTop)
    (h : Tendsto (fun n => r.eval (t n)) atTop (𝓝 0)) : r = 0 := by
  by_cases hd : 0 < r.degree
  · exact absurd h.norm (not_tendsto_nhds_of_tendsto_atTop (r.tendsto_norm_atTop hd ht) _)
  · have hC := Polynomial.eq_C_of_degree_le_zero (not_lt.1 hd)
    rw [hC] at h ⊢
    simp only [Polynomial.eval_C] at h
    rw [tendsto_nhds_unique tendsto_const_nhds h, map_zero]

/-- The polynomial `z ↦ Q (z + v)`. -/
noncomputable def shift (v : Fin d → ℂ) (Q : MvPolynomial (Fin d) ℂ) : MvPolynomial (Fin d) ℂ :=
  eval₂ C (fun i => X i + C (v i)) Q

lemma eval_shift (v z : Fin d → ℂ) (Q : MvPolynomial (Fin d) ℂ) : eval z (shift v Q) = eval (z + v) Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => simp [shift]
  | add p q hp hq =>
    simp only [shift, eval₂_add, map_add] at *
    rw [hp, hq]
  | mul_X p i hp =>
    simp only [shift, eval₂_mul, eval₂_X, map_mul, map_add, eval_X, eval_C, Pi.add_apply] at *
    rw [hp]

lemma totalDegree_shift_le (v : Fin d → ℂ) (Q : MvPolynomial (Fin d) ℂ) :
    (shift v Q).totalDegree ≤ Q.totalDegree := by
  rw [shift, eval₂_eq']
  refine totalDegree_finsetSum_le fun α hα => (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C, zero_add]
  refine (totalDegree_finsetProd _ _).trans ?_
  calc ∑ i, ((X i + C (v i) : MvPolynomial (Fin d) ℂ) ^ α i).totalDegree ≤ ∑ i, α i := by
        refine Finset.sum_le_sum fun i _ => (totalDegree_pow _ _).trans ?_
        have h1 : (X i + C (v i) : MvPolynomial (Fin d) ℂ).totalDegree ≤ 1 :=
          (totalDegree_add _ _).trans (by simp)
        calc α i * _ ≤ α i * 1 := Nat.mul_le_mul_left _ h1
          _ = α i := mul_one _
    _ = α.degree := (Finsupp.degree_eq_sum α).symm
    _ ≤ Q.totalDegree := degree_le_totalDegree hα

end GaussianLimits
