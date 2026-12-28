module

public import Mathlib.Algebra.Polynomial.Splits
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Radii that keep a distance from finitely many points, and values of polynomials at such radii (Section 2.3)
-/

@[expose] public section

open Set MeasureTheory Polynomial

namespace GaussianCount

/-- The circle of radius `t` keeps the relative distance `2c` from the circles through the points of `Z`. -/
def Regular (Z : Finset ℂ) (c t : ℝ) : Prop := ∀ z ∈ Z, 2 * c * t ≤ |t - ‖z‖|

lemma volume_not_regular_le (Z : Finset ℂ) {c a : ℝ} (hc : 0 ≤ c) :
    volume {t ∈ Icc a (2 * a) | ¬ Regular Z c t} ≤ ENNReal.ofReal (8 * c * a * Z.card) := by
  have hsub : {t ∈ Icc a (2 * a) | ¬ Regular Z c t} ⊆ ⋃ z ∈ Z, Ioo (‖z‖ - 4 * c * a) (‖z‖ + 4 * c * a) := by
    rintro t ⟨ht, hreg⟩
    unfold Regular at hreg
    push Not at hreg
    obtain ⟨z, hz, h⟩ := hreg
    rw [abs_lt] at h
    have h1 : 2 * c * t ≤ 4 * c * a := by nlinarith [ht.2]
    exact mem_biUnion hz ⟨by linarith [h.1], by linarith [h.2]⟩
  calc volume {t ∈ Icc a (2 * a) | ¬ Regular Z c t}
      ≤ volume (⋃ z ∈ Z, Ioo (‖z‖ - 4 * c * a) (‖z‖ + 4 * c * a)) := measure_mono hsub
    _ ≤ ∑ z ∈ Z, volume (Ioo (‖z‖ - 4 * c * a) (‖z‖ + 4 * c * a)) := measure_biUnion_finset_le _ _
    _ = ∑ _z ∈ Z, ENNReal.ofReal (8 * c * a) := by
        refine Finset.sum_congr rfl fun z _ => ?_
        rw [Real.volume_Ioo]
        congr 1
        ring
    _ = ENNReal.ofReal (8 * c * a * Z.card) := by
        rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
        congr 1
        ring

/-- Every interval `[a, b]` with `6a ≤ 5b` contains a regular number. -/
lemma exists_regular {Z : Finset ℂ} {c : ℝ} (hc : 0 ≤ c) (hcZ : 100 * c * Z.card ≤ 1) {a b : ℝ} (ha : 0 < a)
    (hab : 6 * a ≤ 5 * b) : ∃ t ∈ Icc a b, Regular Z c t := by
  by_contra hcon
  push Not at hcon
  have h1 : Icc a (6 / 5 * a) ⊆ {t ∈ Icc a (2 * a) | ¬ Regular Z c t} := fun t ht =>
    ⟨⟨ht.1, by linarith [ht.2]⟩, hcon t ⟨ht.1, by linarith [ht.2]⟩⟩
  have h2 := (measure_mono h1).trans (volume_not_regular_le Z hc)
  rw [Real.volume_Icc, ENNReal.ofReal_le_ofReal_iff (by positivity)] at h2
  nlinarith

/-- The regular numbers for two finite sets fill a large part of `[a, 2a]`. -/
lemma volume_regular_ge {Z W : Finset ℂ} {c w : ℝ} (hc : 0 ≤ c) (hcZ : 100 * c * Z.card ≤ 1) (hw : 0 ≤ w)
    (hwW : 16 * w * W.card ≤ 1) {a : ℝ} (ha : 0 < a) :
    ENNReal.ofReal (2 / 5 * a) ≤ volume {t ∈ Icc a (2 * a) | Regular Z c t ∧ Regular W w t} := by
  have h1 : Icc a (2 * a) ⊆ {t ∈ Icc a (2 * a) | Regular Z c t ∧ Regular W w t} ∪
      ({t ∈ Icc a (2 * a) | ¬ Regular Z c t} ∪ {t ∈ Icc a (2 * a) | ¬ Regular W w t}) := by
    intro t ht
    by_cases h : Regular Z c t
    · by_cases h' : Regular W w t
      · exact Or.inl ⟨ht, h, h'⟩
      · exact Or.inr (Or.inr ⟨ht, h'⟩)
    · exact Or.inr (Or.inl ⟨ht, h⟩)
  have h2 : ENNReal.ofReal a ≤ volume {t ∈ Icc a (2 * a) | Regular Z c t ∧ Regular W w t}
      + ENNReal.ofReal (3 / 5 * a) := by
    calc ENNReal.ofReal a = volume (Icc a (2 * a)) := by rw [Real.volume_Icc]; congr 1; ring
      _ ≤ _ := measure_mono h1
      _ ≤ _ := measure_union_le _ _
      _ ≤ volume {t ∈ Icc a (2 * a) | Regular Z c t ∧ Regular W w t}
          + (ENNReal.ofReal (8 * c * a * Z.card) + ENNReal.ofReal (8 * w * a * W.card)) :=
        add_le_add le_rfl ((measure_union_le _ _).trans
          (add_le_add (volume_not_regular_le Z hc) (volume_not_regular_le W hw)))
      _ ≤ _ := by
          rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
          exact add_le_add le_rfl (ENNReal.ofReal_le_ofReal (by nlinarith))
  have h3 : ENNReal.ofReal a = ENNReal.ofReal (2 / 5 * a) + ENNReal.ofReal (3 / 5 * a) := by
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 1
    ring
  rw [h3] at h2
  exact (ENNReal.add_le_add_iff_right ENNReal.ofReal_ne_top).1 h2

/-- A point near a regular circle keeps the distance `c t` from `Z`. -/
lemma Regular.dist_le {Z : Finset ℂ} {c t : ℝ} (h : Regular Z c t) {x : ℂ} (hx : |‖x‖ - t| ≤ c * t) {z : ℂ} (hz : z ∈ Z) :
    c * t ≤ ‖x - z‖ := by
  have h1 := h z hz
  have h2 := abs_norm_sub_norm_le x z
  have h3 : |t - ‖z‖| ≤ |‖x‖ - ‖z‖| + |‖x‖ - t| := by
    calc |t - ‖z‖| = |(‖x‖ - ‖z‖) - (‖x‖ - t)| := by congr 1; ring
      _ ≤ _ := abs_sub _ _
  linarith

/-- Values of a polynomial at two points whose distances from the roots are comparable. -/
lemma norm_eval_le_of_roots {U : ℂ[X]} {x X : ℂ} {q : ℝ} (h : ∀ z ∈ U.roots, ‖X - z‖ ≤ q * ‖x - z‖) :
    ‖U.eval X‖ ≤ q ^ U.natDegree * ‖U.eval x‖ := by
  have hs : U.Splits := IsAlgClosed.splits U
  have hn : ∀ y : ℂ, ‖(U.roots.map fun z => y - z).prod‖ = (U.roots.map fun z => ‖y - z‖).prod := fun y => by
    have h1 := Multiset.prod_hom (U.roots.map fun z => y - z) (normHom : ℂ →*₀ ℝ)
    rw [Multiset.map_map] at h1
    exact h1.symm
  rw [hs.eval_eq_prod_roots, hs.eval_eq_prod_roots, norm_mul, norm_mul, hn, hn, hs.natDegree_eq_card_roots]
  have h1 : (U.roots.map fun z => ‖X - z‖).prod ≤ (U.roots.map fun z => q * ‖x - z‖).prod :=
    Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _) h
  rw [Multiset.prod_map_mul, Multiset.map_const', Multiset.prod_replicate] at h1
  calc ‖U.leadingCoeff‖ * (U.roots.map fun z => ‖X - z‖).prod
      ≤ ‖U.leadingCoeff‖ * (q ^ U.roots.card * (U.roots.map fun z => ‖x - z‖).prod) :=
        mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    _ = _ := by ring

/-- Formula (2.9): the values of a polynomial whose roots belong to `Z`. -/
lemma Regular.norm_eval_le {Z : Finset ℂ} {c t : ℝ} (h : Regular Z c t) (ht : 0 < t) (hc : 0 < c) (hc1 : c ≤ 1) {U : ℂ[X]}
    (hU : ∀ z ∈ U.roots, z ∈ Z) {x X : ℂ} (hx : |‖x‖ - t| ≤ c * t) {a : ℝ} (ha : 0 ≤ a) (hX : ‖X‖ ≤ a * t) :
    ‖U.eval X‖ ≤ ((a + 3) / c) ^ U.natDegree * ‖U.eval x‖ := by
  refine norm_eval_le_of_roots fun z hz => ?_
  have h1 := h.dist_le hx (hU z hz)
  have h2 : ‖X - z‖ ≤ ‖X‖ + ‖x‖ + ‖x - z‖ := by
    calc ‖X - z‖ = ‖X - x + (x - z)‖ := by congr 1; ring
      _ ≤ ‖X - x‖ + ‖x - z‖ := norm_add_le _ _
      _ ≤ _ := add_le_add (norm_sub_le _ _) le_rfl
  have h3 : ‖x‖ ≤ 2 * t := by
    have := (abs_le.1 hx).2
    nlinarith
  have h4 : (a + 2) * t ≤ (a + 2) / c * ‖x - z‖ := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hc]
    nlinarith
  have h5 : ‖x - z‖ ≤ 1 / c * ‖x - z‖ := by
    have : (1 : ℝ) ≤ 1 / c := (one_le_div hc).2 hc1
    nlinarith [norm_nonneg (x - z)]
  calc ‖X - z‖ ≤ (a + 2) * t + ‖x - z‖ := by linarith
    _ ≤ (a + 2) / c * ‖x - z‖ + 1 / c * ‖x - z‖ := add_le_add h4 h5
    _ = (a + 3) / c * ‖x - z‖ := by ring

/-- The logarithmic derivative of a polynomial away from its roots. -/
lemma norm_logDeriv_le {U : ℂ[X]} {x : ℂ} {r : ℝ} (hr : 0 < r) (h : ∀ z ∈ U.roots, r ≤ ‖x - z‖) :
    ‖(derivative U).eval x / U.eval x‖ ≤ U.natDegree / r := by
  rcases eq_or_ne U 0 with rfl | hU
  · simp
  have hs : U.Splits := IsAlgClosed.splits U
  have hx : U.eval x ≠ 0 := fun h0 => by
    have := h x ((mem_roots hU).2 h0)
    rw [sub_self, norm_zero] at this
    linarith
  rw [hs.eval_derivative_div_eval_of_ne_zero hx, hs.natDegree_eq_card_roots]
  refine (norm_multiset_sum_le _).trans ?_
  rw [Multiset.map_map]
  have h1 : (U.roots.map ((fun y : ℂ => ‖y‖) ∘ fun z => 1 / (x - z))).sum ≤ (U.roots.map fun _ => 1 / r).sum := by
    refine Multiset.sum_map_le_sum_map _ _ fun z hz => ?_
    simp only [Function.comp_apply, norm_div, norm_one]
    exact one_div_le_one_div_of_le hr (h z hz)
  refine h1.trans (le_of_eq ?_)
  rw [Multiset.map_const', Multiset.sum_replicate, nsmul_eq_mul, mul_one_div]

end GaussianCount
