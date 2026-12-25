module

public import GaussianLimits.ExpApprox
public import Mathlib.Data.Matrix.Mul
public import Mathlib.LinearAlgebra.Matrix.Symmetric
public import Mathlib.Topology.Instances.Matrix

/-!
# Gaussians

Quadratic polynomials without constant term, their limits, and the decrease of Gaussians in complex
neighbourhoods of `ℝ^d` of bounded width.
-/

@[expose] public section

open Filter Topology MvPolynomial Matrix

namespace GaussianLimits

variable {d : ℕ}

/-- The function `x ↦ exp (½ xᵀ A x + bᵀ x)` on `ℝ^d`. -/
noncomputable def gaussian (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (x : Fin d → ℝ) : ℂ :=
  Complex.exp (1 / 2 * (toC x ⬝ᵥ A *ᵥ toC x) + b ⬝ᵥ toC x)

/-- `A` is symmetric and its real part is negative definite.  Then `gaussian A b` is called a Gaussian. -/
structure IsGaussianMatrix (A : Matrix (Fin d) (Fin d) ℂ) : Prop where
  symm : A.IsSymm
  neg : ∀ x : Fin d → ℝ, x ≠ 0 → x ⬝ᵥ A.map Complex.re *ᵥ x < 0

/-- The polynomial `½ xᵀ A x + bᵀ x`. -/
noncomputable def quad (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) : MvPolynomial (Fin d) ℂ :=
  C (1 / 2) * ∑ i, ∑ j, C (A i j) * (X i * X j) + ∑ i, C (b i) * X i

lemma eval_quad (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (z : Fin d → ℂ) :
    eval z (quad A b) = 1 / 2 * (z ⬝ᵥ A *ᵥ z) + b ⬝ᵥ z := by
  simp only [quad, map_add, map_mul, eval_C, map_sum, eval_X, dotProduct, mulVec, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

lemma gaussian_eq (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (x : Fin d → ℝ) :
    gaussian A b x = Complex.exp (eval (toC x) (quad A b)) := by rw [gaussian, eval_quad]

lemma constantCoeff_quad (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) : constantCoeff (quad A b) = 0 := by
  simp [quad]

lemma totalDegree_quad_le (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) : (quad A b).totalDegree ≤ 2 := by
  have h1 : ∀ i j : Fin d, (C (A i j) * (X i * X j) : MvPolynomial (Fin d) ℂ).totalDegree ≤ 2 := by
    intro i j
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C, zero_add]
    exact (totalDegree_mul _ _).trans (by simp)
  have h2 : ∀ i : Fin d, (C (b i) * X i : MvPolynomial (Fin d) ℂ).totalDegree ≤ 2 := by
    intro i
    refine (totalDegree_mul _ _).trans ?_
    simp
  refine (totalDegree_add _ _).trans (max_le ?_ ?_)
  · refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C, zero_add]
    exact totalDegree_finsetSum_le fun i _ => totalDegree_finsetSum_le fun j _ => h1 i j
  · exact totalDegree_finsetSum_le fun i _ => h2 i

/-- Polarization. -/
lemma eval_add_quad {A : Matrix (Fin d) (Fin d) ℂ} (hA : A.IsSymm) (b : Fin d → ℂ) (y z : Fin d → ℂ) :
    eval (y + z) (quad A b) = eval y (quad A b) + eval z (quad A b) + y ⬝ᵥ A *ᵥ z := by
  have h : z ⬝ᵥ A *ᵥ y = y ⬝ᵥ A *ᵥ z := by
    rw [dotProduct_mulVec, ← mulVec_transpose, hA.eq, dotProduct_comm]
  simp only [eval_quad, mulVec_add, dotProduct_add, add_dotProduct, h]
  ring

lemma matrix_apply_eq {A : Matrix (Fin d) (Fin d) ℂ} (hA : A.IsSymm) (b : Fin d → ℂ) (i j : Fin d) :
    A i j = eval (Pi.single i 1 + Pi.single j 1) (quad A b) - eval (Pi.single i 1) (quad A b)
      - eval (Pi.single j 1) (quad A b) := by
  have h : (Pi.single i 1 : Fin d → ℂ) ⬝ᵥ A *ᵥ Pi.single j 1 = A i j := by simp
  rw [eval_add_quad hA, h]
  ring

/-- The matrix is determined by the polynomial. -/
lemma matrix_eq_of_quad_eq {A A' : Matrix (Fin d) (Fin d) ℂ} (hA : A.IsSymm) (hA' : A'.IsSymm)
    {b b' : Fin d → ℂ} (h : quad A b = quad A' b') : A = A' := by
  ext i j
  rw [matrix_apply_eq hA b, matrix_apply_eq hA' b', h]

lemma re_dotProduct_mulVec (A : Matrix (Fin d) (Fin d) ℂ) (x y : Fin d → ℝ) :
    (toC x ⬝ᵥ A *ᵥ toC y).re = x ⬝ᵥ A.map Complex.re *ᵥ y := by
  simp [dotProduct, mulVec, Finset.mul_sum, Complex.re_sum]

/-! ### Limits of quadratic polynomials -/

lemma tendsto_eval {N : ℕ} {T : ℕ → MvPolynomial (Fin d) ℂ} {T' : MvPolynomial (Fin d) ℂ}
    (hT : ∀ n, (T n).totalDegree ≤ N) (h : ∀ α, Tendsto (fun n => (T n).coeff α) atTop (𝓝 (T'.coeff α)))
    (z : Fin d → ℂ) : Tendsto (fun n => eval z (T n)) atTop (𝓝 (eval z T')) := by
  have h1 : ∀ p : MvPolynomial (Fin d) ℂ, p.totalDegree ≤ N →
      eval z p = ∑ α ∈ monos d N, p.coeff α * ∏ i, z i ^ α i := by
    intro p hp
    rw [eval_eq', Finset.sum_subset (support_subset_monos hp) fun α _ h => by
      rw [notMem_support_iff.1 h, zero_mul]]
  rw [h1 T' (coeffNorm_sub_tendsto hT h).1]
  simp only [fun n => h1 (T n) (hT n)]
  exact tendsto_finsetSum _ fun α _ => (h α).mul_const _

/-- A limit of polynomials `½ xᵀ A x + bᵀ x` has the same form, and the parameters converge. -/
lemma exists_eq_quad_of_tendsto {A : ℕ → Matrix (Fin d) (Fin d) ℂ} {b : ℕ → Fin d → ℂ}
    (hA : ∀ n, (A n).IsSymm) {q : MvPolynomial (Fin d) ℂ}
    (h : ∀ α, Tendsto (fun n => (quad (A n) (b n)).coeff α) atTop (𝓝 (q.coeff α))) :
    ∃ (A' : Matrix (Fin d) (Fin d) ℂ) (b' : Fin d → ℂ), A'.IsSymm ∧ q = quad A' b' ∧
      Tendsto A atTop (𝓝 A') ∧ Tendsto b atTop (𝓝 b') := by
  have hev := tendsto_eval (fun n => totalDegree_quad_le (A n) (b n)) h
  let e : Fin d → Fin d → ℂ := fun i => Pi.single i 1
  let A' : Matrix (Fin d) (Fin d) ℂ := Matrix.of fun i j => eval (e i + e j) q - eval (e i) q - eval (e j) q
  let b' : Fin d → ℂ := fun i => eval (e i) q - 1 / 2 * A' i i
  have hAe : ∀ n i j, A n i j =
      eval (e i + e j) (quad (A n) (b n)) - eval (e i) (quad (A n) (b n)) - eval (e j) (quad (A n) (b n)) :=
    fun n i j => matrix_apply_eq (hA n) (b n) i j
  have hbe : ∀ n i, b n i = eval (e i) (quad (A n) (b n)) - 1 / 2 * A n i i := by
    intro n i
    rw [eval_quad]
    simp [e]
  have hA' : Tendsto A atTop (𝓝 A') := by
    refine tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => ?_
    simp only [fun n => hAe n i j]
    exact ((hev _).sub (hev _)).sub (hev _)
  have hb' : Tendsto b atTop (𝓝 b') := by
    refine tendsto_pi_nhds.2 fun i => ?_
    simp only [fun n => hbe n i]
    exact (hev _).sub (((tendsto_pi_nhds.1 ((tendsto_pi_nhds.1 hA') i)) i).const_mul _)
  refine ⟨A', b', ?_, ?_, hA', hb'⟩
  · ext i j
    simp only [transpose_apply, A', of_apply, add_comm (e i) (e j)]
    ring
  · refine MvPolynomial.funext fun z => tendsto_nhds_unique (hev z) ?_
    simp only [eval_quad]
    refine Tendsto.add (Tendsto.const_mul _ ?_) ?_
    · have hc : Continuous fun B : Matrix (Fin d) (Fin d) ℂ => z ⬝ᵥ B *ᵥ z :=
        continuous_const.dotProduct (continuous_id.matrix_mulVec continuous_const)
      exact (hc.tendsto A').comp hA'
    · have hc : Continuous fun c : Fin d → ℂ => c ⬝ᵥ z := continuous_id.dotProduct continuous_const
      exact (hc.tendsto b').comp hb'

lemma dotProduct_mulVec_nonpos_of_tendsto {A : ℕ → Matrix (Fin d) (Fin d) ℂ} {A' : Matrix (Fin d) (Fin d) ℂ}
    (hA : ∀ n, IsGaussianMatrix (A n)) (h : Tendsto A atTop (𝓝 A')) (x : Fin d → ℝ) :
    x ⬝ᵥ A'.map Complex.re *ᵥ x ≤ 0 := by
  have hc : Continuous fun B : Matrix (Fin d) (Fin d) ℂ => (toC x ⬝ᵥ B *ᵥ toC x).re :=
    Complex.continuous_re.comp (continuous_const.dotProduct (continuous_id.matrix_mulVec continuous_const))
  rw [← re_dotProduct_mulVec]
  refine le_of_tendsto ((hc.tendsto A').comp h) (Eventually.of_forall fun n => ?_)
  change (toC x ⬝ᵥ A n *ᵥ toC x).re ≤ 0
  rw [re_dotProduct_mulVec]
  by_cases hx : x = 0
  · simp [hx]
  · exact ((hA n).neg x hx).le

/-! ### Decrease in strips -/

lemma norm_dotProduct_le (b z : Fin d → ℂ) : ‖b ⬝ᵥ z‖ ≤ (∑ i, ‖b i‖) * ‖z‖ := by
  rw [dotProduct, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (norm_le_pi_norm z i) (norm_nonneg _)

lemma norm_dotProduct_mulVec_le (A : Matrix (Fin d) (Fin d) ℂ) (y z : Fin d → ℂ) :
    ‖y ⬝ᵥ A *ᵥ z‖ ≤ (∑ i, ∑ j, ‖A i j‖) * ‖y‖ * ‖z‖ := by
  rw [dotProduct, Finset.sum_mul, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul]
  have h1 : ‖(A *ᵥ z) i‖ ≤ (∑ j, ‖A i j‖) * ‖z‖ := norm_dotProduct_le (A i) z
  calc ‖y i‖ * ‖(A *ᵥ z) i‖ ≤ ‖y‖ * ((∑ j, ‖A i j‖) * ‖z‖) :=
        mul_le_mul (norm_le_pi_norm y i) h1 (norm_nonneg _) (norm_nonneg _)
    _ = (∑ j, ‖A i j‖) * ‖y‖ * ‖z‖ := by ring

lemma exists_dotProduct_mulVec_le {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) :
    ∃ c : ℝ, 0 < c ∧ ∀ x : Fin d → ℝ, x ⬝ᵥ A.map Complex.re *ᵥ x ≤ -c * ‖x‖ ^ 2 := by
  have hc : Continuous fun x : Fin d → ℝ => x ⬝ᵥ A.map Complex.re *ᵥ x :=
    continuous_id.dotProduct (continuous_const.matrix_mulVec continuous_id)
  rcases (Metric.sphere (0 : Fin d → ℝ) 1).eq_empty_or_nonempty with h0 | h0
  · refine ⟨1, one_pos, fun x => ?_⟩
    have hx : x = 0 := by
      by_contra hx
      have : ‖x‖⁻¹ • x ∈ Metric.sphere (0 : Fin d → ℝ) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hx)]
      rw [h0] at this
      exact this
    simp [hx]
  · obtain ⟨u, hu, hmax⟩ := (isCompact_sphere (0 : Fin d → ℝ) 1).exists_isMaxOn h0 hc.continuousOn
    have hu0 : u ≠ 0 := by
      rintro rfl
      simp at hu
    refine ⟨-(u ⬝ᵥ A.map Complex.re *ᵥ u), neg_pos.2 (hA.neg u hu0), fun x => ?_⟩
    by_cases hx : x = 0
    · simp [hx]
    have hx' : ‖x‖ ≠ 0 := norm_ne_zero_iff.2 hx
    have h1 : ‖x‖⁻¹ • x ∈ Metric.sphere (0 : Fin d → ℝ) 1 := by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hx']
    have h2 : (‖x‖⁻¹ • x) ⬝ᵥ A.map Complex.re *ᵥ (‖x‖⁻¹ • x) ≤ u ⬝ᵥ A.map Complex.re *ᵥ u := hmax h1
    rw [mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul] at h2
    have h3 : x ⬝ᵥ A.map Complex.re *ᵥ x =
        ‖x‖ ^ 2 * (‖x‖⁻¹ * (‖x‖⁻¹ * (x ⬝ᵥ A.map Complex.re *ᵥ x))) := by field_simp
    rw [h3, neg_neg, mul_comm (u ⬝ᵥ _)]
    exact mul_le_mul_of_nonneg_left h2 (by positivity)

/-- In a strip around `ℝ^d` the real part of the exponent is at most `K - κ |x|²`. -/
lemma exists_re_eval_quad_le {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (b : Fin d → ℂ) (l : ℕ) :
    ∃ κ : ℝ, 0 < κ ∧ ∃ K : ℝ, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l →
      (eval w (quad A b)).re ≤ K - κ * ‖x‖ ^ 2 := by
  obtain ⟨c, hc, hcA⟩ := exists_dotProduct_mulVec_le hA
  set S := ∑ i, ∑ j, ‖A i j‖ with hS
  set B := ∑ i, ‖b i‖ with hB
  have hS0 : 0 ≤ S := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => norm_nonneg _
  have hB0 : 0 ≤ B := Finset.sum_nonneg fun i _ => norm_nonneg _
  set D := B + S * l with hD
  refine ⟨c / 4, by positivity, D ^ 2 / c + (1 / 2 * (S * l * l) + B * l), fun x w hw => ?_⟩
  set h := w - toC x with hh
  have hw' : w = toC x + h := by rw [hh]; abel
  have h1 : (eval (toC x) (quad A b)).re ≤ -(c / 2) * ‖x‖ ^ 2 + B * ‖x‖ := by
    have e : (eval (toC x) (quad A b)).re = 1 / 2 * (toC x ⬝ᵥ A *ᵥ toC x).re + (b ⬝ᵥ toC x).re := by
      rw [eval_quad, Complex.add_re, Complex.mul_re]
      norm_num
    rw [e, re_dotProduct_mulVec]
    have h2 := (Complex.re_le_norm _).trans (norm_dotProduct_le b (toC x))
    rw [norm_toC] at h2
    linarith [hcA x]
  have h2 : (eval h (quad A b)).re ≤ 1 / 2 * (S * l * l) + B * l := by
    refine (Complex.re_le_norm _).trans ?_
    rw [eval_quad]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [norm_mul]
      have h3 := norm_dotProduct_mulVec_le A h h
      have h4 : S * ‖h‖ * ‖h‖ ≤ S * l * l := by gcongr
      have h5 : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
      rw [h5]
      linarith
    · exact (norm_dotProduct_le b h).trans (by gcongr)
  have h3 : (toC x ⬝ᵥ A *ᵥ h).re ≤ S * l * ‖x‖ := by
    refine ((Complex.re_le_norm _).trans (norm_dotProduct_mulVec_le A (toC x) h)).trans ?_
    rw [norm_toC]
    calc S * ‖x‖ * ‖h‖ ≤ S * ‖x‖ * l := by gcongr
      _ = S * l * ‖x‖ := by ring
  have h4 : D * ‖x‖ ≤ c / 4 * ‖x‖ ^ 2 + D ^ 2 / c := by
    have h5 : 0 ≤ (c * ‖x‖ - 2 * D) ^ 2 / (4 * c) := by positivity
    have h6 : (c * ‖x‖ - 2 * D) ^ 2 / (4 * c) = c / 4 * ‖x‖ ^ 2 - D * ‖x‖ + D ^ 2 / c := by
      field_simp
      ring
    linarith
  rw [hw', eval_add_quad hA.symm, Complex.add_re, Complex.add_re]
  have h7 : D * ‖x‖ = B * ‖x‖ + S * l * ‖x‖ := by rw [hD]; ring
  linarith

lemma exists_pow_mul_exp_le (N : ℕ) {κ : ℝ} (hκ : 0 < κ) {a : ℝ} (ha : 0 ≤ a) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ t : ℝ, 0 ≤ t → (a + t) ^ N * Real.exp (-κ * t ^ 2) ≤ B := by
  refine ⟨N.factorial * Real.exp (a + 1 / (4 * κ)), by positivity, fun t ht => ?_⟩
  have h1 : (a + t) ^ N ≤ N.factorial * Real.exp (a + t) := by
    have h2 := Real.pow_div_factorial_le_exp (a + t) (by positivity) N
    rwa [div_le_iff₀ (by positivity), mul_comm] at h2
  have h3 : a + t + -κ * t ^ 2 ≤ a + 1 / (4 * κ) := by
    have h4 : 0 ≤ (2 * κ * t - 1) ^ 2 / (4 * κ) := by positivity
    have h5 : (2 * κ * t - 1) ^ 2 / (4 * κ) = κ * t ^ 2 - t + 1 / (4 * κ) := by
      field_simp
      ring
    linarith
  calc (a + t) ^ N * Real.exp (-κ * t ^ 2) ≤ N.factorial * Real.exp (a + t) * Real.exp (-κ * t ^ 2) := by gcongr
    _ = N.factorial * Real.exp (a + t + -κ * t ^ 2) := by rw [mul_assoc, ← Real.exp_add]
    _ ≤ N.factorial * Real.exp (a + 1 / (4 * κ)) := by gcongr

/-- Convergence with weights in strips. -/
theorem exists_strip_tendsto {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (b : Fin d → ℂ)
    {G : ℕ → (Fin d → ℂ) → ℂ} {G' : (Fin d → ℂ) → ℂ} (h : TendstoExp 2 G G') (k l : ℕ) :
    ∃ ε : ℕ → ℝ, Tendsto ε atTop (𝓝 0) ∧ ∀ᶠ n in atTop, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l →
      ‖x‖ ^ k * ‖Complex.exp (eval w (quad A b)) * G n w - Complex.exp (eval w (quad A b)) * G' w‖ ≤ ε n := by
  obtain ⟨M, ε, h0, hε, hb⟩ := h
  obtain ⟨κ, hκ, K, hK⟩ := exists_re_eval_quad_le hA b l
  set a : ℝ := 1 + l with ha
  have ha1 : 0 ≤ a := by positivity
  obtain ⟨B, hB0, hB⟩ := exists_pow_mul_exp_le (k + M) (half_pos hκ) ha1
  refine ⟨fun n => ε n * (Real.exp (K + κ / 2 * a ^ 2) * B), by simpa using hε.mul_const _, ?_⟩
  filter_upwards [hε.eventually (gt_mem_nhds (show (0 : ℝ) < κ / 4 by positivity))] with n hn x w hw
  set t := ‖x‖ with ht
  have ht0 : 0 ≤ t := norm_nonneg x
  have hεn := h0 n
  have hw1 : 1 + ‖w‖ ≤ a + t := by
    have h1 : ‖w‖ ≤ ‖w - toC x‖ + ‖toC x‖ := by
      calc ‖w‖ = ‖(w - toC x) + toC x‖ := by rw [sub_add_cancel]
        _ ≤ _ := norm_add_le _ _
    rw [norm_toC] at h1
    rw [ha]
    linarith
  have h1 : ‖G n w - G' w‖ ≤ ε n * (a + t) ^ M * Real.exp (κ / 2 * a ^ 2 + κ / 2 * t ^ 2) := by
    refine (hb n w).trans ?_
    have h2 : ε n * (1 + ‖w‖) ^ 2 ≤ κ / 2 * a ^ 2 + κ / 2 * t ^ 2 := by
      calc ε n * (1 + ‖w‖) ^ 2 ≤ κ / 4 * (a + t) ^ 2 := by gcongr
        _ ≤ κ / 2 * a ^ 2 + κ / 2 * t ^ 2 := by nlinarith [sq_nonneg (a - t)]
    gcongr
  have h3 : ‖Complex.exp (eval w (quad A b))‖ ≤ Real.exp (K - κ * t ^ 2) := by
    rw [Complex.norm_exp]
    exact Real.exp_le_exp.2 (hK x w hw)
  have h4 : t ^ k ≤ (a + t) ^ k := by gcongr; linarith
  rw [← mul_sub, norm_mul]
  calc t ^ k * (‖Complex.exp (eval w (quad A b))‖ * ‖G n w - G' w‖)
      ≤ (a + t) ^ k * (Real.exp (K - κ * t ^ 2) *
          (ε n * (a + t) ^ M * Real.exp (κ / 2 * a ^ 2 + κ / 2 * t ^ 2))) := by gcongr
    _ = ε n * (Real.exp (K + κ / 2 * a ^ 2) * ((a + t) ^ (k + M) * Real.exp (-(κ / 2) * t ^ 2))) := by
        have e : Real.exp (K - κ * t ^ 2) * Real.exp (κ / 2 * a ^ 2 + κ / 2 * t ^ 2) =
            Real.exp (K + κ / 2 * a ^ 2) * Real.exp (-(κ / 2) * t ^ 2) := by
          rw [← Real.exp_add, ← Real.exp_add]
          congr 1
          ring
        calc _ = ε n * ((a + t) ^ k * (a + t) ^ M) *
              (Real.exp (K - κ * t ^ 2) * Real.exp (κ / 2 * a ^ 2 + κ / 2 * t ^ 2)) := by ring
          _ = _ := by rw [e, ← pow_add]; ring
    _ ≤ ε n * (Real.exp (K + κ / 2 * a ^ 2) * B) := by
        gcongr
        exact hB t ht0

/-- The product of a polynomial and a Gaussian decreases rapidly in strips. -/
theorem exists_strip_bound {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (b : Fin d → ℂ)
    (Q : MvPolynomial (Fin d) ℂ) (k l : ℕ) :
    ∃ B : ℝ, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l →
      ‖x‖ ^ k * ‖eval w Q * Complex.exp (eval w (quad A b))‖ ≤ B := by
  obtain ⟨κ, hκ, K, hK⟩ := exists_re_eval_quad_le hA b l
  obtain ⟨C₀, hC₀, hev⟩ := exists_norm_eval_le d Q.totalDegree
  set M := Q.totalDegree with hM
  set a : ℝ := 1 + l with ha
  have ha1 : 0 ≤ a := by positivity
  obtain ⟨B, hB0, hB⟩ := exists_pow_mul_exp_le (k + M) hκ ha1
  have hQ0 := coeffNorm_nonneg Q
  refine ⟨C₀ * coeffNorm Q * (Real.exp K * B), fun x w hw => ?_⟩
  set t := ‖x‖ with ht
  have ht0 : 0 ≤ t := norm_nonneg x
  have hw1 : 1 + ‖w‖ ≤ a + t := by
    have h1 : ‖w‖ ≤ ‖w - toC x‖ + ‖toC x‖ := by
      calc ‖w‖ = ‖(w - toC x) + toC x‖ := by rw [sub_add_cancel]
        _ ≤ _ := norm_add_le _ _
    rw [norm_toC] at h1
    rw [ha]
    linarith
  have h1 : ‖eval w Q‖ ≤ C₀ * coeffNorm Q * (a + t) ^ M := (hev Q le_rfl w).trans (by gcongr)
  have h3 : ‖Complex.exp (eval w (quad A b))‖ ≤ Real.exp (K - κ * t ^ 2) := by
    rw [Complex.norm_exp]
    exact Real.exp_le_exp.2 (hK x w hw)
  have h4 : t ^ k ≤ (a + t) ^ k := by gcongr; linarith
  rw [norm_mul]
  calc t ^ k * (‖eval w Q‖ * ‖Complex.exp (eval w (quad A b))‖)
      ≤ (a + t) ^ k * (C₀ * coeffNorm Q * (a + t) ^ M * Real.exp (K - κ * t ^ 2)) := by gcongr
    _ = C₀ * coeffNorm Q * (Real.exp K * ((a + t) ^ (k + M) * Real.exp (-κ * t ^ 2))) := by
        have e : Real.exp (K - κ * t ^ 2) = Real.exp K * Real.exp (-κ * t ^ 2) := by
          rw [← Real.exp_add]
          congr 1
          ring
        rw [e, pow_add]
        ring
    _ ≤ C₀ * coeffNorm Q * (Real.exp K * B) := by
        gcongr
        exact hB t ht0

end GaussianLimits
