module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
public import Mathlib.Algebra.Order.Antidiag.Finsupp
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Algebra.MvPolynomial

/-!
# Sums of exponentials of polynomials: definitions and coefficient estimates

`expSum S P p z = ∑ j ∈ S, P j (z) * exp (p j (z))` for polynomials in `d` complex variables.
-/

@[expose] public section

open Filter Topology MvPolynomial
open scoped NNReal

namespace GaussianLimits

/-- The real point `x` of `ℝ^d` as a point of `ℂ^d`. -/
def toC {d : ℕ} (x : Fin d → ℝ) : Fin d → ℂ := fun i => (x i : ℂ)

/-- The largest absolute value of a coefficient of `p`. -/
noncomputable def coeffNorm {d : ℕ} (p : MvPolynomial (Fin d) ℂ) : ℝ :=
  ((p.support.sup fun α => ‖p.coeff α‖₊ : ℝ≥0) : ℝ)

/-- `expSum S P p z = ∑ j ∈ S, P j (z) * exp (p j (z))`. -/
noncomputable def expSum {d : ℕ} {ι : Type*} (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ)
    (z : Fin d → ℂ) : ℂ :=
  ∑ j ∈ S, eval z (P j) * Complex.exp (eval z (p j))

/-! ### Real points -/

section toC

variable {d : ℕ}

@[simp] lemma toC_apply (x : Fin d → ℝ) (i : Fin d) : toC x i = (x i : ℂ) := rfl

lemma norm_toC (x : Fin d → ℝ) : ‖toC x‖ = ‖x‖ := by
  simp [toC, Pi.norm_def]

lemma continuous_toC : Continuous (toC : (Fin d → ℝ) → Fin d → ℂ) :=
  continuous_pi fun i => Complex.continuous_ofReal.comp (continuous_apply i)

lemma toC_add (x y : Fin d → ℝ) : toC (x + y) = toC x + toC y := by
  ext i; simp

lemma toC_smul (t : ℝ) (x : Fin d → ℝ) : toC (t • x) = (t : ℂ) • toC x := by
  ext i; simp

end toC

/-! ### Coefficients -/

section coefficients

variable {d : ℕ}

lemma coeffNorm_nonneg (p : MvPolynomial (Fin d) ℂ) : 0 ≤ coeffNorm p := NNReal.coe_nonneg _

lemma norm_coeff_le (p : MvPolynomial (Fin d) ℂ) (α : Fin d →₀ ℕ) : ‖p.coeff α‖ ≤ coeffNorm p := by
  by_cases h : α ∈ p.support
  · have := Finset.le_sup (f := fun α => ‖p.coeff α‖₊) h
    exact_mod_cast this
  · rw [notMem_support_iff.1 h, norm_zero]
    exact coeffNorm_nonneg p

lemma coeffNorm_le {p : MvPolynomial (Fin d) ℂ} {B : ℝ} (hB : 0 ≤ B) (h : ∀ α, ‖p.coeff α‖ ≤ B) :
    coeffNorm p ≤ B := by
  lift B to ℝ≥0 using hB
  rw [coeffNorm, NNReal.coe_le_coe]
  exact Finset.sup_le fun α _ => by exact_mod_cast h α

lemma coeffNorm_eq_zero {p : MvPolynomial (Fin d) ℂ} : coeffNorm p = 0 ↔ p = 0 := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · ext α
    have := norm_coeff_le p α
    rw [h] at this
    simpa using this
  · subst h
    simp [coeffNorm]

/-- The exponents of the monomials of degree at most `N`. -/
def monos (d N : ℕ) : Finset (Fin d →₀ ℕ) :=
  (Finset.range (N + 1)).biUnion fun n => Finset.finsuppAntidiag Finset.univ n

lemma mem_monos {N : ℕ} {α : Fin d →₀ ℕ} : α ∈ monos d N ↔ α.degree ≤ N := by
  simp [monos, Finset.mem_finsuppAntidiag, Finsupp.degree_eq_sum]

lemma degree_le_totalDegree {p : MvPolynomial (Fin d) ℂ} {α : Fin d →₀ ℕ} (h : α ∈ p.support) :
    α.degree ≤ p.totalDegree := by
  have := le_totalDegree h
  rwa [Finsupp.degree_eq_sum, ← Finsupp.sum_fintype α (fun _ n => n) (fun _ => rfl)]

lemma support_subset_monos {N : ℕ} {p : MvPolynomial (Fin d) ℂ} (hp : p.totalDegree ≤ N) :
    p.support ⊆ monos d N := fun _ hα => mem_monos.2 ((degree_le_totalDegree hα).trans hp)

lemma totalDegree_le_of_support_subset {N : ℕ} {p : MvPolynomial (Fin d) ℂ}
    (h : ∀ α, p.coeff α ≠ 0 → α.degree ≤ N) : p.totalDegree ≤ N := by
  refine Finset.sup_le fun α hα => ?_
  have := h α (mem_support_iff.1 hα)
  rwa [Finsupp.degree_eq_sum, ← Finsupp.sum_fintype α (fun _ n => n) (fun _ => rfl)] at this

lemma coeff_eq_zero_of_totalDegree_le {N : ℕ} {p : MvPolynomial (Fin d) ℂ} (hp : p.totalDegree ≤ N)
    {α : Fin d →₀ ℕ} (hα : N < α.degree) : p.coeff α = 0 := by
  by_contra h
  exact absurd ((degree_le_totalDegree (mem_support_iff.2 h)).trans hp) (not_le.2 hα)

/-- The coefficients of degree at most `N`, as a vector. -/
def coeffVec (N : ℕ) (p : MvPolynomial (Fin d) ℂ) : monos d N → ℂ := fun α => p.coeff α.1

/-- The polynomial with given coefficients. -/
noncomputable def ofVec {N : ℕ} (v : monos d N → ℂ) : MvPolynomial (Fin d) ℂ := ∑ α, monomial α.1 (v α)

lemma coeff_ofVec {N : ℕ} (v : monos d N → ℂ) (α : monos d N) : (ofVec v).coeff α.1 = v α := by
  classical
  rw [ofVec, coeff_sum, Finset.sum_eq_single α]
  · simp
  · intro β _ hβ
    rw [coeff_monomial, ite_eq_right fun h => hβ (Subtype.ext h)]
  · simp

lemma coeff_ofVec_of_lt {N : ℕ} (v : monos d N → ℂ) {α : Fin d →₀ ℕ} (hα : N < α.degree) :
    (ofVec v).coeff α = 0 := by
  classical
  rw [ofVec, coeff_sum]
  refine Finset.sum_eq_zero fun β _ => ?_
  rw [coeff_monomial, ite_eq_right]
  rintro rfl
  exact absurd (mem_monos.1 β.2) (not_le.2 hα)

lemma totalDegree_ofVec_le {N : ℕ} (v : monos d N → ℂ) : (ofVec v).totalDegree ≤ N :=
  totalDegree_le_of_support_subset fun α h => by
    by_contra hα
    exact h (coeff_ofVec_of_lt v (not_le.1 hα))

lemma norm_coeffVec {N : ℕ} {p : MvPolynomial (Fin d) ℂ} (hp : p.totalDegree ≤ N) :
    ‖coeffVec N p‖ = coeffNorm p := by
  refine le_antisymm ?_ (coeffNorm_le (norm_nonneg _) fun α => ?_)
  · exact (pi_norm_le_iff_of_nonneg (coeffNorm_nonneg p)).2 fun α => norm_coeff_le p α.1
  · by_cases hα : α.degree ≤ N
    · exact norm_le_pi_norm (coeffVec N p) ⟨α, mem_monos.2 hα⟩
    · rw [coeff_eq_zero_of_totalDegree_le hp (not_le.1 hα), norm_zero]
      exact norm_nonneg _

/-- Values of a polynomial are bounded by its coefficients. -/
lemma exists_norm_eval_le (d N : ℕ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ p : MvPolynomial (Fin d) ℂ, p.totalDegree ≤ N →
    ∀ z : Fin d → ℂ, ‖eval z p‖ ≤ C * coeffNorm p * (1 + ‖z‖) ^ N := by
  refine ⟨(monos d N).card, Nat.cast_nonneg _, fun p hp z => ?_⟩
  have h1 : (1 : ℝ) ≤ 1 + ‖z‖ := le_add_of_nonneg_right (norm_nonneg z)
  rw [eval_eq', Finset.sum_subset (support_subset_monos hp) fun α _ h => by
    rw [notMem_support_iff.1 h, zero_mul]]
  refine (norm_sum_le _ _).trans ?_
  rw [mul_assoc, ← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun α hα => ?_
  rw [norm_mul, norm_prod]
  refine mul_le_mul (norm_coeff_le p α) ?_ (Finset.prod_nonneg fun i _ => norm_nonneg _)
    (coeffNorm_nonneg p)
  calc ∏ i, ‖z i ^ α i‖ ≤ ∏ i, (1 + ‖z‖) ^ α i := by
        refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i _ => ?_
        rw [norm_pow]
        exact pow_le_pow_left₀ (norm_nonneg _) ((norm_le_pi_norm z i).trans (by linarith)) _
    _ = (1 + ‖z‖) ^ α.degree := by rw [Finset.prod_pow_eq_pow_sum, Finsupp.degree_eq_sum]
    _ ≤ (1 + ‖z‖) ^ N := pow_le_pow_right₀ h1 (mem_monos.1 hα)

lemma coeffNorm_sub_tendsto {N : ℕ} {T : ℕ → MvPolynomial (Fin d) ℂ} {T' : MvPolynomial (Fin d) ℂ}
    (hT : ∀ n, (T n).totalDegree ≤ N) (h : ∀ α, Tendsto (fun n => (T n).coeff α) atTop (𝓝 (T'.coeff α))) :
    T'.totalDegree ≤ N ∧ Tendsto (fun n => coeffNorm (T n - T')) atTop (𝓝 0) := by
  have hT' : T'.totalDegree ≤ N := totalDegree_le_of_support_subset fun α hα => by
    by_contra hd
    refine hα (tendsto_nhds_unique (h α) (tendsto_const_nhds.congr fun n => ?_))
    exact (coeff_eq_zero_of_totalDegree_le (hT n) (not_le.1 hd)).symm
  refine ⟨hT', ?_⟩
  have h1 : ∀ n, coeffNorm (T n - T') = ‖coeffVec N (T n - T')‖ := fun n =>
    (norm_coeffVec ((totalDegree_sub _ _).trans (max_le (hT n) hT'))).symm
  simp only [h1]
  rw [← norm_zero (E := monos d N → ℂ)]
  refine Tendsto.norm (tendsto_pi_nhds.2 fun α => ?_)
  simpa [coeffVec] using (h α.1).sub_const (T'.coeff α.1)

end coefficients

end GaussianLimits
