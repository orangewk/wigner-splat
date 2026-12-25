module

public import GaussianLimits.Line
public import GaussianLimits.Perturbation
public import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# Sums with small exponents are close to polynomials

Let `u = ∑ j ∈ S, P j * exp (r j)` with polynomials `r j` without constant term.  The operators
`∂ - ∂ (r j)` along the lines through the origin, applied one after another, give functions whose values
at the origin are homogeneous polynomials.  Their sum with the weights `1 / l!` is the polynomial `T P`
of `exists_taylor`.
-/

@[expose] public section

open MvPolynomial Finset
open scoped Nat

namespace GaussianLimits

variable {d : ℕ} {ι : Type*}

/-- The prefactors after the first `l` operators of the list `L`, on the line `t ↦ t z`. -/
noncomputable def pre (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) (l : ℕ)
    (P : ι → MvPolynomial (Fin d) ℂ) (i : ι) : Polynomial (MvPolynomial (Fin d) ℂ) :=
  steps (fun _ => Polynomial.derivative) (fun i => line (r i)) i (L.take l) (line (P i))

/-- The value at the origin after the first `l` operators. -/
noncomputable def vCoeff (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) (l : ℕ)
    (P : ι → MvPolynomial (Fin d) ℂ) : MvPolynomial (Fin d) ℂ :=
  ∑ i ∈ S, (pre r L l P i).coeff 0

lemma vCoeff_add (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) (l : ℕ)
    (P Q : ι → MvPolynomial (Fin d) ℂ) :
    vCoeff S r L l (P + Q) = vCoeff S r L l P + vCoeff S r L l Q := by
  simp only [vCoeff, pre, Pi.add_apply, map_add, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [steps_add (fun _ a b => map_add _ a b), Polynomial.coeff_add]

lemma vCoeff_smul (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) (l : ℕ) (c : ℂ)
    (P : ι → MvPolynomial (Fin d) ℂ) :
    vCoeff S r L l (c • P) = c • vCoeff S r L l P := by
  simp only [vCoeff, pre, Pi.smul_apply, map_smul, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [steps_smul c (fun _ a => Polynomial.derivative_smul c a), Polynomial.coeff_smul]

lemma isHomogeneous_vCoeff (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) {l : ℕ}
    (hl : l ≤ L.length) (P : ι → MvPolynomial (Fin d) ℂ) : (vCoeff S r L l P).IsHomogeneous l := by
  refine IsHomogeneous.sum _ _ _ fun i _ => ?_
  have h := Hom.steps (p := fun i => line (r i)) (fun i => hom_line (r i)) i (L.take l) (hom_line (P i)) 0
  rwa [List.length_take, min_eq_left hl, zero_add, zero_add] at h

/-- The polynomial `T P`, as a linear map. -/
noncomputable def taylorMap (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι) :
    (ι → MvPolynomial (Fin d) ℂ) →ₗ[ℂ] MvPolynomial (Fin d) ℂ where
  toFun P := ∑ l ∈ range L.length, C (1 / (l ! : ℂ)) * vCoeff S r L l P
  map_add' P Q := by simp only [vCoeff_add, mul_add, Finset.sum_add_distrib]
  map_smul' c P := by simp only [vCoeff_smul, mul_smul_comm, Finset.smul_sum, RingHom.id_apply]

lemma taylorMap_apply (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι)
    (P : ι → MvPolynomial (Fin d) ℂ) :
    taylorMap S r L P = ∑ l ∈ range L.length, C (1 / (l ! : ℂ)) * vCoeff S r L l P := rfl

lemma coeff_taylorMap (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι)
    (P : ι → MvPolynomial (Fin d) ℂ) {α : Fin d →₀ ℕ} (hα : α.degree < L.length) :
    (taylorMap S r L P).coeff α = 1 / (α.degree ! : ℂ) * (vCoeff S r L α.degree P).coeff α := by
  rw [taylorMap_apply, coeff_sum, Finset.sum_eq_single α.degree]
  · rw [coeff_C_mul]
  · intro l hl hne
    rw [coeff_C_mul, (isHomogeneous_vCoeff S r L (Finset.mem_range.1 hl).le P).coeff_eq_zero hne.symm,
      mul_zero]
  · intro h
    exact absurd (Finset.mem_range.2 hα) h

lemma totalDegree_taylorMap_le (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι)
    (P : ι → MvPolynomial (Fin d) ℂ) : (taylorMap S r L P).totalDegree ≤ L.length := by
  rw [taylorMap_apply]
  refine (totalDegree_finsetSum _ _).trans (Finset.sup_le fun l hl => ?_)
  refine (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C, zero_add]
  have hl' := (Finset.mem_range.1 hl).le
  exact (isHomogeneous_vCoeff S r L hl' P).totalDegree_le.trans hl'

lemma coeffNorm_vCoeff_le (S : Finset ι) (r : ι → MvPolynomial (Fin d) ℂ) (L : List ι)
    (P : ι → MvPolynomial (Fin d) ℂ) {l : ℕ} (hl : l < L.length) :
    coeffNorm (vCoeff S r L l P) ≤ L.length ! * coeffNorm (taylorMap S r L P) := by
  have h0 := coeffNorm_nonneg (taylorMap S r L P)
  refine coeffNorm_le (by positivity) fun α => ?_
  by_cases hα : α.degree = l
  · subst hα
    have h1 := coeff_taylorMap S r L P hl
    have h2 : ((α.degree ! : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
    have h3 : (vCoeff S r L α.degree P).coeff α = (α.degree ! : ℂ) * (taylorMap S r L P).coeff α := by
      rw [h1]; field_simp
    rw [h3, norm_mul, Complex.norm_natCast]
    have h4 : ((α.degree ! : ℕ) : ℝ) ≤ L.length ! := by exact_mod_cast Nat.factorial_le hl.le
    exact mul_le_mul h4 (norm_coeff_le _ α) (norm_nonneg _) (by positivity)
  · rw [(isHomogeneous_vCoeff S r L hl.le P).coeff_eq_zero hα, norm_zero]
    positivity

/-- **Estimate.**  Let `u = ∑ j ∈ S, P j * exp (r j)` with `deg r j ≤ m`, `deg P j ≤ s` and `r j (0) = 0`.
There is a polynomial `T P` of bounded degree, linear in `P`, such that `u - T P` is small on all of
`ℂ^d`, relative to the coefficients of `T P`, if the coefficients of the `r j` are small. -/
theorem exists_taylor (d m s : ℕ) {ι : Type*} (S : Finset ι) :
    ∃ (M : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ r : ι → MvPolynomial (Fin d) ℂ,
      (∀ j ∈ S, (r j).totalDegree ≤ m) → (∀ j ∈ S, constantCoeff (r j) = 0) →
      ∃ T : (ι → MvPolynomial (Fin d) ℂ) →ₗ[ℂ] MvPolynomial (Fin d) ℂ,
        ∀ P : ι → MvPolynomial (Fin d) ℂ, (∀ j ∈ S, (P j).totalDegree ≤ s) →
          (T P).totalDegree ≤ M ∧
          ∀ δ : ℝ, 0 ≤ δ → (∀ j ∈ S, coeffNorm (r j) ≤ δ) → ∀ z : Fin d → ℂ,
            ‖expSum S P r z - eval z (T P)‖ ≤
              C * δ * coeffNorm (T P) * (1 + ‖z‖) ^ M * Real.exp (C * δ * (1 + ‖z‖) ^ m) := by
  classical
  obtain ⟨C₁, hC₁, h₁⟩ := exists_norm_derivative_line_le d m
  set L := blocks m s S.toList with hL
  obtain ⟨C₂, hC₂, h₂⟩ := exists_norm_eval_le d L.length
  have hmem : ∀ j ∈ L, j ∈ S := fun j hj => Finset.mem_toList.1 (mem_of_mem_blocks hj)
  set C₃ : ℝ := C₁ * (C₂ * L.length !) * Real.exp 2 with hC₃
  have hC₃' : 0 ≤ C₃ := by positivity
  refine ⟨L.length + m, C₁ + C₃, by positivity, fun r hr hr0 => ⟨taylorMap S r L, fun P hP =>
    ⟨(totalDegree_taylorMap_le S r L P).trans (Nat.le_add_right _ _), fun δ hδ hrδ z => ?_⟩⟩⟩
  set ev : MvPolynomial (Fin d) ℂ →+* ℂ := eval z with hev
  -- the functions of the perturbation estimate
  set g : ι → ℝ → ℂ := fun i t => Complex.exp (((line (r i)).map ev).eval (t : ℂ)) with hg
  set y : ℕ → ℝ → ℂ := fun l t => ∑ i ∈ S, ((pre r L l P i).map ev).eval (t : ℂ) * g i t with hy
  set D : ι → ℝ → ℂ := fun i t => (Polynomial.derivative ((line (r i)).map ev)).eval (t : ℂ) with hD
  set ρ : ℕ → ℝ → ℂ := fun l t => if h : l < L.length then D L[l] t else 0 with hρ
  have hpoly : ∀ (G : Polynomial (MvPolynomial (Fin d) ℂ)) (t : ℝ),
      HasDerivAt (fun t : ℝ => (G.map ev).eval (t : ℂ)) (((Polynomial.derivative G).map ev).eval (t : ℂ)) t := by
    intro G t
    have := ((G.map ev).hasDerivAt (t : ℂ)).comp_ofReal
    rwa [Polynomial.derivative_map] at this
  have hgd : ∀ i t, HasDerivAt (g i) (g i t * D i t) t := by
    intro i t
    have := ((((line (r i)).map ev).hasDerivAt (t : ℂ)).comp_ofReal).cexp
    exact this
  have hyd : ∀ l < L.length, ∀ t, HasDerivAt (y l) (y (l + 1) t + ρ l t * y l t) t := by
    intro l hl t
    have h : HasDerivAt (y l) (∑ i ∈ S, (((Polynomial.derivative (pre r L l P i)).map ev).eval (t : ℂ) * g i t
        + ((pre r L l P i).map ev).eval (t : ℂ) * (g i t * D i t))) t :=
      HasDerivAt.fun_sum fun i _ => (hpoly _ t).mul (hgd i t)
    convert h using 1
    simp only [hy, hρ, hl, dite_true, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have e : pre r L (l + 1) P i = step (fun _ => Polynomial.derivative) (fun i => line (r i)) i L[l]
        (pre r L l P i) := by
      rw [pre, List.take_succ_eq_append_getElem hl, steps_append]; rfl
    rw [e, step]
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_sub, Polynomial.eval_add,
      Polynomial.eval_mul, Polynomial.eval_sub, hD, Polynomial.derivative_map]
    ring
  have hyM : ∀ t, y L.length t = 0 := by
    intro t
    refine Finset.sum_eq_zero fun i hi => ?_
    have h : pre r L L.length P i = 0 := by
      rw [pre, List.take_length, hL]
      refine steps_blocks (deg := Polynomial.natDegree) (fun j _ => isDeg_derivative _) (fun j hj => ?_)
        (Finset.mem_toList.2 hi) (natDegree_line_le (hP i hi))
      refine (Polynomial.natDegree_sub_le _ _).trans (max_le ?_ ?_)
      · exact ((Polynomial.natDegree_derivative_le _).trans (Nat.sub_le _ _)).trans (natDegree_line_le (hr i hi))
      · exact ((Polynomial.natDegree_derivative_le _).trans (Nat.sub_le _ _)).trans
          (natDegree_line_le (hr j (Finset.mem_toList.1 hj)))
    rw [h]; simp
  have hy0 : ∀ l, y l 0 = eval z (vCoeff S r L l P) := by
    intro l
    simp only [hy, vCoeff, map_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have e1 : g i 0 = 1 := by
      simp only [hg, Complex.ofReal_zero, ← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map,
        coeff_line_zero, hr0 i hi, map_zero, Complex.exp_zero]
    rw [e1, mul_one, Complex.ofReal_zero, ← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map]
  have hy1 : y 0 1 = expSum S P r z := by
    simp only [hy, hg, expSum, pre, List.take_zero, steps_nil, hev, eval_map_line, Complex.ofReal_one, one_smul]
  set A := coeffNorm (taylorMap S r L P) with hA
  have hA0 : 0 ≤ A := coeffNorm_nonneg _
  have h1z : (1 : ℝ) ≤ 1 + ‖z‖ := le_add_of_nonneg_right (norm_nonneg z)
  set K : ℝ := C₁ * δ * (1 + ‖z‖) ^ m with hK
  set B : ℝ := C₂ * (L.length ! * A) * (1 + ‖z‖) ^ L.length with hB
  have hρK : ∀ l < L.length, ∀ t ∈ Set.Icc (0 : ℝ) 1, ‖ρ l t‖ ≤ K := by
    intro l hl t ht
    simp only [hρ, hl, dite_true]
    have hj := hmem _ (List.getElem_mem hl)
    refine (h₁ (r L[l]) (hr _ hj) z t ht).trans ?_
    simp only [hK]
    gcongr
    exact hrδ _ hj
  have hyB : ∀ l < L.length, ‖y l 0‖ ≤ B := by
    intro l hl
    rw [hy0]
    refine (h₂ _ ((isHomogeneous_vCoeff S r L hl.le P).totalDegree_le.trans hl.le) z).trans ?_
    simp only [hB]
    gcongr
    exact coeffNorm_vCoeff_le S r L P hl
  have hmain := norm_sub_taylor_le (M := L.length) (y := y) (ρ := ρ) (K := K) (B := B) (by positivity)
    (by positivity) hyd hyM hρK hyB
  have hsum : ∑ l ∈ range L.length, y l 0 * (1 / (l ! : ℂ)) = eval z (taylorMap S r L P) := by
    rw [taylorMap_apply, map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [hy0, map_mul, eval_C, mul_comm]
  rw [hy1, hsum] at hmain
  refine hmain.trans ?_
  have e1 : K * B * Real.exp (2 + K) = C₃ * δ * A * (1 + ‖z‖) ^ (L.length + m) * Real.exp K := by
    rw [Real.exp_add, hK, hB, hC₃, pow_add]; ring
  rw [e1]
  have h3 : C₃ ≤ C₁ + C₃ := by linarith
  have h4 : K ≤ (C₁ + C₃) * δ * (1 + ‖z‖) ^ m := by
    rw [hK]
    gcongr
    linarith
  gcongr

end GaussianLimits
