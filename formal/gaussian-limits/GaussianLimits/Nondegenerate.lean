module

public import GaussianLimits.Limit
public import GaussianLimits.Quadratic
public import GaussianLimits.Translation
public import Mathlib.Algebra.QuadraticDiscriminant

/-!
# Square integrable limits contain no degenerate exponents

Let `f = ∑ Q q * exp q` be square integrable, where the exponents are quadratic polynomials whose real parts are
negative semidefinite.  Suppose that the quadratic part of `Re q` vanishes in a direction `ω` for one of them.  The
translates `f (x + τ ω)` tend to zero as `|τ| → ∞`.  They are sums of exponentials of polynomials, and the main
step shows that the term with the exponent `q` tends to zero, too.  This implies `Q q = 0`.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix

namespace GaussianLimits

variable {d : ℕ}

/-- A vector on which a semidefinite form vanishes belongs to its kernel. -/
lemma mulVec_eq_zero_of_nonpos {R : Matrix (Fin d) (Fin d) ℝ} (hR : R.IsSymm)
    (h : ∀ x : Fin d → ℝ, x ⬝ᵥ R *ᵥ x ≤ 0) {ω : Fin d → ℝ} (h0 : ω ⬝ᵥ R *ᵥ ω = 0) : R *ᵥ ω = 0 := by
  ext i
  set y : Fin d → ℝ := Pi.single i 1 with hy
  have h1 : y ⬝ᵥ R *ᵥ ω = (R *ᵥ ω) i := by simp [hy]
  have h2 : ω ⬝ᵥ R *ᵥ y = y ⬝ᵥ R *ᵥ ω := by
    rw [dotProduct_mulVec, ← mulVec_transpose, hR.eq, dotProduct_comm]
  have h3 : ∀ t : ℝ, 0 ≤ -(y ⬝ᵥ R *ᵥ y) * (t * t) + -(2 * (y ⬝ᵥ R *ᵥ ω)) * t + 0 := by
    intro t
    have h4 := h (ω + t • y)
    simp only [mulVec_add, mulVec_smul, dotProduct_add, add_dotProduct, smul_dotProduct, dotProduct_smul,
      smul_eq_mul, h0, h2] at h4
    linarith
  have h5 := discrim_le_zero h3
  rw [discrim] at h5
  have h6 : y ⬝ᵥ R *ᵥ ω = 0 := by nlinarith [sq_nonneg (y ⬝ᵥ R *ᵥ ω)]
  rw [← h1, h6]
  rfl

/-- **No degenerate exponents.**  Let `f = ∑ q ∈ 𝒬, Q q * exp q` be square integrable, where the elements of `𝒬` have
the form `½ xᵀ A x + bᵀ x` with symmetric `A`.  If `Q q ≠ 0` for `q = ½ xᵀ A x + bᵀ x` and `Re A` is negative
semidefinite, then `Re A` is negative definite. -/
theorem isGaussianMatrix_of_memLp {f : (Fin d → ℝ) → ℂ} (hf : MemLp f 2 volume)
    (𝒬 : Finset (MvPolynomial (Fin d) ℂ)) (Q : MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ)
    (h𝒬 : ∀ q ∈ 𝒬, ∃ (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ), A.IsSymm ∧ q = quad A b)
    (hfQ : ∀ᵐ x, f x = expSum 𝒬 Q id (toC x))
    {A : Matrix (Fin d) (Fin d) ℂ} {b : Fin d → ℂ} (hA : A.IsSymm)
    (hAn : ∀ x : Fin d → ℝ, x ⬝ᵥ A.map Complex.re *ᵥ x ≤ 0)
    (hq : quad A b ∈ 𝒬) (hQ : Q (quad A b) ≠ 0) : IsGaussianMatrix A := by
  classical
  refine ⟨hA, fun ω hω => lt_of_le_of_ne (hAn ω) fun h0 => hQ ?_⟩
  have hAω : ∀ i, ((A *ᵥ toC ω) i).re = 0 := by
    intro i
    have h1 := mulVec_eq_zero_of_nonpos (R := A.map Complex.re) (hA.map _) hAn h0
    have h2 : ((A *ᵥ toC ω) i).re = (A.map Complex.re *ᵥ ω) i := by simp [mulVec, dotProduct, Complex.re_sum]
    rw [h2, h1]
    rfl
  -- a sequence of translations
  obtain ⟨σ, hσ1, hσ⟩ : ∃ σ : ℝ, |σ| = 1 ∧ 0 ≤ σ * (b ⬝ᵥ toC ω).re := by
    rcases le_total 0 (b ⬝ᵥ toC ω).re with h | h
    · exact ⟨1, abs_one, by simpa using h⟩
    · exact ⟨-1, by simp, by simpa using h⟩
  let τ : ℕ → ℝ := fun n => σ * n
  have hτ : Tendsto (fun n => |τ n|) atTop atTop := by
    simp only [τ, abs_mul, hσ1, one_mul, Nat.abs_cast]
    exact tendsto_natCast_atTop_atTop
  have hτb : ∀ n, 0 ≤ τ n * (b ⬝ᵥ toC ω).re := fun n => by
    have h1 : τ n * (b ⬝ᵥ toC ω).re = n * (σ * (b ⬝ᵥ toC ω).re) := by
      simp only [τ]
      ring
    rw [h1]
    exact mul_nonneg (Nat.cast_nonneg n) hσ
  -- the translated sums, multiplied by functions of absolute value one
  choose 𝒜 ℬ h𝒜 hq𝒜 using fun j : 𝒬 => h𝒬 j.1 j.2
  let ℓ : 𝒬 → MvPolynomial (Fin d) ℂ := fun j =>
    ∑ i, C ((𝒜 j *ᵥ toC ω) i - Complex.I * (((A *ᵥ toC ω) i).im : ℂ)) * X i
  let u : (Fin d → ℝ) → ℝ := fun x => ∑ i, x i * ((A *ᵥ toC ω) i).im
  let p : ℕ → 𝒬 → MvPolynomial (Fin d) ℂ := fun n j => j.1 + C (τ n : ℂ) * ℓ j
  let P : ℕ → 𝒬 → MvPolynomial (Fin d) ℂ := fun n j =>
    C (Complex.exp (eval (toC (τ n • ω)) j.1)) * shift (toC (τ n • ω)) (Q j.1)
  let s : ℕ := 𝒬.sup fun q => (Q q).totalDegree
  have hℓ0 : ∀ j, constantCoeff (ℓ j) = 0 := fun j => by simp [ℓ]
  have hℓd : ∀ j, (ℓ j).totalDegree ≤ 2 := fun j =>
    totalDegree_finsetSum_le fun i _ => (totalDegree_mul _ _).trans (by
      rw [totalDegree_C, totalDegree_X]
      norm_num)
  have hp : ∀ n j, (p n j).totalDegree ≤ 2 := by
    intro n j
    refine (totalDegree_add _ _).trans (max_le ?_ ?_)
    · rw [hq𝒜 j]
      exact totalDegree_quad_le _ _
    · refine (totalDegree_mul _ _).trans ?_
      rw [totalDegree_C, zero_add]
      exact hℓd j
  have hp0 : ∀ n j, constantCoeff (p n j) = 0 := by
    intro n j
    simp only [p, map_add, map_mul, hℓ0, mul_zero, add_zero]
    rw [hq𝒜 j, constantCoeff_quad]
  have hP : ∀ n j, (P n j).totalDegree ≤ s := by
    intro n j
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C, zero_add]
    exact (totalDegree_shift_le _ _).trans (Finset.le_sup (f := fun q => (Q q).totalDegree) j.2)
  have hterm : ∀ (n : ℕ) (j : 𝒬) (x : Fin d → ℝ),
      eval (toC x) (P n j) * Complex.exp (eval (toC x) (p n j)) =
        Complex.exp (-(Complex.I * ((τ n * u x : ℝ) : ℂ))) *
          (eval (toC (x + τ n • ω)) (Q j.1) * Complex.exp (eval (toC (x + τ n • ω)) j.1)) := by
    intro n j x
    have e1 : eval (toC (x + τ n • ω)) j.1 =
        eval (toC x) j.1 + eval (toC (τ n • ω)) j.1 + τ n * (toC x ⬝ᵥ 𝒜 j *ᵥ toC ω) := by
      have h1 := eval_add_quad (h𝒜 j) (ℬ j) (toC x) (toC (τ n • ω))
      rw [← hq𝒜 j, ← toC_add] at h1
      rw [h1, toC_smul, mulVec_smul, dotProduct_smul, smul_eq_mul]
    have e2 : eval (toC x) (ℓ j) = toC x ⬝ᵥ 𝒜 j *ᵥ toC ω - Complex.I * (u x : ℂ) := by
      simp only [ℓ, u, map_sum, map_mul, eval_C, eval_X, toC_apply, dotProduct, Complex.ofReal_sum,
        Complex.ofReal_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    have e3 : eval (toC x) (P n j) = Complex.exp (eval (toC (τ n • ω)) j.1) * eval (toC (x + τ n • ω)) (Q j.1) := by
      simp only [P, map_mul, eval_C, eval_shift, toC_add]
    have e4 : eval (toC x) (p n j) = eval (toC x) j.1 + τ n * (toC x ⬝ᵥ 𝒜 j *ᵥ toC ω - Complex.I * (u x : ℂ)) := by
      simp only [p, map_add, map_mul, eval_C, e2]
    rw [e3, e4, e1]
    calc _ = eval (toC (x + τ n • ω)) (Q j.1) * Complex.exp (eval (toC (τ n • ω)) j.1 +
            (eval (toC x) j.1 + τ n * (toC x ⬝ᵥ 𝒜 j *ᵥ toC ω - Complex.I * (u x : ℂ)))) := by
          rw [Complex.exp_add (eval (toC (τ n • ω)) j.1)]
          ring
      _ = eval (toC (x + τ n • ω)) (Q j.1) * Complex.exp (-(Complex.I * ((τ n * u x : ℝ) : ℂ)) +
            (eval (toC x) j.1 + eval (toC (τ n • ω)) j.1 + τ n * (toC x ⬝ᵥ 𝒜 j *ᵥ toC ω))) := by
          congr 2
          push_cast
          ring
      _ = _ := by
          rw [Complex.exp_add (-(Complex.I * ((τ n * u x : ℝ) : ℂ)))]
          ring
  have hlim : ∀ φ : testSpace (Set.univ : Set (Fin d → ℝ)), Tendsto
      (fun n => ∫ x, expSum Finset.univ (P n) (p n) (toC x) * φ.1 x) atTop
      (𝓝 (∫ x, (0 : (Fin d → ℝ) → ℂ) x * φ.1 x)) := by
    intro φ
    have hv : Tendsto (fun n => ‖τ n • ω‖) atTop atTop := by
      simp only [norm_smul, Real.norm_eq_abs]
      exact hτ.atTop_mul_const (norm_pos_iff.2 hω)
    have h1 := tendsto_integral_translate hf hv
      (ψ := fun n x => Complex.exp (-(Complex.I * ((τ n * u x : ℝ) : ℂ))))
      (fun n x => by rw [Complex.norm_exp]; simp) φ.2.1.continuous φ.2.2.1
    simp only [Pi.zero_apply, zero_mul, integral_zero]
    refine h1.congr fun n => integral_congr_ae ?_
    have h2 : ∀ᵐ x : Fin d → ℝ, f (x + τ n • ω) = expSum 𝒬 Q id (toC (x + τ n • ω)) :=
      (measurePreserving_add_right volume (τ n • ω)).quasiMeasurePreserving.tendsto_ae.eventually hfQ
    filter_upwards [h2] with x hx
    rw [hx]
    congr 1
    simp only [expSum, hterm, id_eq, ← Finset.mul_sum]
    congr 1
    exact (Finset.sum_coe_sort 𝒬 fun q =>
      eval (toC (x + τ n • ω)) (Q q) * Complex.exp (eval (toC (x + τ n • ω)) q)).symm
  obtain ⟨θ, E, cl, Q', hθ, hE, hcl, hconv, hfQ'⟩ := exists_limit isOpen_univ Set.univ_nonempty P p hP hp hp0
    (locallyIntegrable_zero.locallyIntegrableOn _) hlim
  have hcl0 : ∀ j ∉ E, constantCoeff (cl j) = 0 := by
    intro j hj
    rw [constantCoeff_eq]
    refine tendsto_nhds_unique (hcl j hj 0) (tendsto_const_nhds.congr fun n => ?_)
    rw [← constantCoeff_eq, hp0]
  have hQ' : ∀ q ∈ Eᶜ.image cl, Q' q = 0 := by
    have h4 : Set.EqOn (0 : (Fin d → ℝ) → ℂ) (fun y => expSum (Eᶜ.image cl) Q' id (toC y)) Set.univ :=
      Measure.eqOn_open_of_ae_eq hfQ' isOpen_univ continuousOn_const (continuous_expSum_toC _ Q' id).continuousOn
    refine eq_zero_of_expSum_eq_zero (Q := Q') (q := id) (Set.injOn_id _) (fun q hq => ?_) isOpen_univ
      ⟨0, trivial⟩ fun y hy => (h4 hy).symm
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hq
    exact hcl0 j (Finset.mem_compl.1 hj)
  -- the term with the exponent `quad A b`
  let j₀ : 𝒬 := ⟨quad A b, hq⟩
  have hℓj₀ : ℓ j₀ = 0 := by
    have h1 : 𝒜 j₀ = A := matrix_eq_of_quad_eq (h𝒜 j₀) hA (hq𝒜 j₀).symm
    refine Finset.sum_eq_zero fun i _ => ?_
    have h2 : (A *ᵥ toC ω) i - Complex.I * (((A *ᵥ toC ω) i).im : ℂ) = 0 := by
      apply Complex.ext <;> simp [hAω i]
    rw [h1, h2, map_zero, zero_mul]
  have hpj₀ : ∀ n, p n j₀ = quad A b := fun n => by
    simp only [p, hℓj₀, mul_zero, add_zero]
    rfl
  have hj₀E : j₀ ∉ E := fun h => by
    have h1 := hE j₀ h
    simp only [hpj₀] at h1
    exact not_tendsto_const_atTop _ _ h1
  have hclj₀ : cl j₀ = quad A b := by
    ext α
    refine tendsto_nhds_unique (hcl j₀ hj₀E α) (tendsto_const_nhds.congr fun n => ?_)
    rw [hpj₀]
  have hτ0 : Tendsto (fun n => ((τ (θ n) : ℝ) : ℂ)⁻¹) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simp only [norm_inv, Complex.norm_real, Real.norm_eq_abs]
    exact tendsto_inv_atTop_zero.comp (hτ.comp hθ.tendsto_atTop)
  have hgroup : (Eᶜ.filter fun j => cl j = quad A b) = {j₀} := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_compl, Finset.mem_singleton]
    constructor
    · rintro ⟨hj, hjc⟩
      have hℓj : ℓ j = 0 := by
        ext α
        have h1 : Tendsto (fun n => ((τ (θ n) : ℝ) : ℂ) * (ℓ j).coeff α) atTop
            (𝓝 ((cl j).coeff α - j.1.coeff α)) := by
          refine ((hcl j hj α).sub_const (j.1.coeff α)).congr fun n => ?_
          have h2 : (p (θ n) j).coeff α = j.1.coeff α + ((τ (θ n) : ℝ) : ℂ) * (ℓ j).coeff α := by simp [p]
          rw [h2, add_sub_cancel_left]
        have h3 := hτ0.mul h1
        rw [zero_mul] at h3
        refine tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h3
        filter_upwards [(hτ.comp hθ.tendsto_atTop).eventually_gt_atTop 0] with n hn
        have h4 : ((τ (θ n) : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (abs_pos.1 hn)
        rw [← mul_assoc, inv_mul_cancel₀ h4, one_mul]
      apply Subtype.ext
      change j.1 = quad A b
      rw [← hjc]
      ext α
      refine tendsto_nhds_unique (tendsto_const_nhds.congr fun n => ?_) (hcl j hj α)
      simp only [p, hℓj, mul_zero, add_zero]
    · rintro rfl
      exact ⟨hj₀E, hclj₀⟩
  have hmem : quad A b ∈ Eᶜ.image cl := hclj₀ ▸ Finset.mem_image_of_mem cl (Finset.mem_compl.2 hj₀E)
  have hlim₀ := (hconv _ hmem).tendstoLocallyUniformly
  rw [hQ' _ hmem, hgroup] at hlim₀
  have hpoint : ∀ x : Fin d → ℝ,
      Tendsto (fun n => eval (toC (x + τ (θ n) • ω)) (Q (quad A b))) atTop (𝓝 0) := by
    intro x
    have h1 := (tendstoLocallyUniformlyOn_univ.2 hlim₀).tendsto_at (Set.mem_univ (toC x))
    rw [map_zero] at h1
    refine squeeze_zero_norm (fun n => ?_) (by simpa using h1.norm)
    have e : ∀ t : ℝ, eval (toC (t • ω)) (quad A b) =
        ((t ^ 2 / 2 : ℝ) : ℂ) * (toC ω ⬝ᵥ A *ᵥ toC ω) + (t : ℂ) * (b ⬝ᵥ toC ω) := by
      intro t
      rw [eval_quad, toC_smul, mulVec_smul, dotProduct_smul, smul_dotProduct, dotProduct_smul]
      simp only [smul_eq_mul]
      push_cast
      ring
    have h2 : 1 ≤ ‖Complex.exp (eval (toC (τ (θ n) • ω)) (quad A b))‖ := by
      rw [Complex.norm_exp, e, Complex.add_re, Complex.re_ofReal_mul, Complex.re_ofReal_mul, re_dotProduct_mulVec,
        h0, mul_zero, zero_add]
      exact Real.one_le_exp (hτb _)
    rw [expSum, Finset.sum_singleton, hpj₀, sub_self, map_zero, Complex.exp_zero, mul_one]
    simp only [P, map_mul, eval_C, eval_shift, ← toC_add, norm_mul]
    exact le_mul_of_one_le_left (norm_nonneg _) h2
  refine eq_zero_of_eval_toC_eq_zero isOpen_univ ⟨0, trivial⟩ fun x _ => ?_
  obtain ⟨r, hr⟩ := exists_polynomial_line (Q (quad A b)) x ω
  have h1 : r = 0 := polynomial_eq_zero_of_tendsto (t := fun n => ((τ (θ n) : ℝ) : ℂ))
    (by simp only [Complex.norm_real, Real.norm_eq_abs]; exact hτ.comp hθ.tendsto_atTop) ((hpoint x).congr fun n => (hr _).symm)
  have h2 := hr 0
  rw [h1, Polynomial.eval_zero, zero_smul, add_zero] at h2
  exact h2.symm

end GaussianLimits
