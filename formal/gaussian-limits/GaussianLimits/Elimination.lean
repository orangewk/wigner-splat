module

public import GaussianLimits.Independence
public import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis

/-!
# Elimination of the terms with divergent exponents

The operator `∂ - ∂ (p j)` annihilates `exp (p j)`.  If the coefficients of `p j` diverge, the operator is
divided by the largest one.  In the limit the derivative disappears, and what remains is the multiplication
by a nonzero polynomial.  The operators act on distributions.  Therefore we work with their transposes, which
act on test functions.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial
open scoped ContDiff

namespace GaussianLimits

variable {d : ℕ} {ι : Type*} {Ω : Set (Fin d → ℝ)}

lemma contDiff_eval_toC (Q : MvPolynomial (Fin d) ℂ) :
    ContDiff ℝ ∞ fun x : Fin d → ℝ => eval (toC x) Q :=
  ((contDiff_eval Q).restrict_scalars ℝ).comp (toCL d).contDiff

/-! ### Test functions -/

/-- Smooth functions `ℝ^d → ℂ` with compact support contained in `Ω`. -/
def testSpace (Ω : Set (Fin d → ℝ)) : Submodule ℂ ((Fin d → ℝ) → ℂ) where
  carrier := {φ | ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧ tsupport φ ⊆ Ω}
  zero_mem' := by
    refine ⟨contDiff_const, HasCompactSupport.zero, ?_⟩
    have : tsupport (0 : (Fin d → ℝ) → ℂ) = ∅ := tsupport_eq_empty_iff.2 rfl
    simp [this]
  add_mem' := by
    rintro φ ψ ⟨h1, h2, h3⟩ ⟨h1', h2', h3'⟩
    exact ⟨h1.add h1', h2.add h2', (tsupport_add φ ψ).trans (Set.union_subset h3 h3')⟩
  smul_mem' := by
    rintro c φ ⟨h1, h2, h3⟩
    have hs : tsupport (c • φ) ⊆ tsupport φ :=
      closure_mono (fun x hx => by
        simp only [Function.mem_support, Pi.smul_apply, smul_eq_mul, ne_eq, mul_eq_zero, not_or] at hx
        exact hx.2)
    exact ⟨contDiff_const.smul h1, h2.mono' ((subset_tsupport _).trans hs), hs.trans h3⟩

lemma testSpace.differentiable (φ : testSpace Ω) : Differentiable ℝ φ.1 :=
  φ.2.1.differentiable (by simp)

/-- The partial derivative of a test function. -/
noncomputable def pd (i : Fin d) : testSpace Ω →ₗ[ℂ] testSpace Ω where
  toFun φ := ⟨fun x => fderiv ℝ φ.1 x (Pi.single i 1),
    (φ.2.1.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const,
    φ.2.2.1.fderiv_apply ℝ _, (tsupport_fderiv_apply_subset ℝ _).trans φ.2.2.2⟩
  map_add' φ ψ := by
    ext x
    change fderiv ℝ (φ.1 + ψ.1) x _ = _
    rw [fderiv_add (testSpace.differentiable φ x) (testSpace.differentiable ψ x)]
    rfl
  map_smul' c φ := by
    ext x
    change fderiv ℝ (c • φ.1) x _ = _
    rw [fderiv_const_smul (testSpace.differentiable φ x)]
    rfl

/-- Multiplication of a test function by a polynomial. -/
noncomputable def mulPoly (Q : MvPolynomial (Fin d) ℂ) : testSpace Ω →ₗ[ℂ] testSpace Ω where
  toFun φ := ⟨fun x => eval (toC x) Q * φ.1 x, (contDiff_eval_toC Q).mul φ.2.1,
    φ.2.2.1.mul_left, tsupport_mul_subset_right.trans φ.2.2.2⟩
  map_add' φ ψ := by
    ext x
    simp [mul_add]
  map_smul' c φ := by
    ext x
    simp [mul_left_comm]

@[simp] lemma pd_apply (i : Fin d) (φ : testSpace Ω) (x : Fin d → ℝ) :
    (pd i φ).1 x = fderiv ℝ φ.1 x (Pi.single i 1) := rfl

@[simp] lemma mulPoly_apply (Q : MvPolynomial (Fin d) ℂ) (φ : testSpace Ω) (x : Fin d → ℝ) :
    (mulPoly Q φ).1 x = eval (toC x) Q * φ.1 x := rfl

lemma integrable_mul_test {F : (Fin d → ℝ) → ℂ} (hF : LocallyIntegrableOn F Ω) (φ : testSpace Ω) :
    Integrable (fun x => F x * φ.1 x) := by
  have hK : IsCompact (tsupport φ.1) := φ.2.2.1
  have h1 : IntegrableOn F (tsupport φ.1) := hF.integrableOn_compact_subset φ.2.2.2 hK
  have h2 : IntegrableOn (fun x => F x * φ.1 x) (tsupport φ.1) :=
    h1.mul_continuousOn φ.2.1.continuous.continuousOn hK
  refine (integrableOn_iff_integrable_of_support_subset ?_).1 h2
  intro x hx
  apply subset_tsupport
  intro h0
  apply hx
  simp [h0]

lemma continuous_expSum_toC (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) :
    Continuous fun x => expSum S P p (toC x) := (continuous_expSum S P p).comp continuous_toC

lemma integrable_expSum_mul (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (φ : testSpace Ω) :
    Integrable (fun x => expSum S P p (toC x) * φ.1 x) :=
  integrable_mul_test ((continuous_expSum_toC S P p).locallyIntegrable.locallyIntegrableOn Ω) φ

/-! ### The transposed operators -/

/-- The transpose of the operator `a ∂ᵢ - u`. -/
noncomputable def adj (i : Fin d) (a : ℂ) (u : MvPolynomial (Fin d) ℂ) : Module.End ℂ (testSpace Ω) :=
  -(a • pd i) - mulPoly u

lemma adj_apply (i : Fin d) (a : ℂ) (u : MvPolynomial (Fin d) ℂ) (φ : testSpace Ω) (x : Fin d → ℝ) :
    (adj i a u φ).1 x = -(a * fderiv ℝ φ.1 x (Pi.single i 1)) - eval (toC x) u * φ.1 x := rfl

/-- The operator with index `j`, multiplied by a constant, applied to the sum. -/
lemma integral_adj (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (dir : ι → Fin d) (a : ℂ) (j : ι)
    (φ : testSpace Ω) :
    ∫ x, expSum S P p (toC x) * (adj (dir j) a (C a * pderiv (dir j) (p j)) φ).1 x =
      a * ∫ x, expSum S (fun i => step (fun j => pderiv (dir j)) p i j (P i)) p (toC x) * φ.1 x := by
  have h0 := integrable_expSum_mul S P p φ
  have h1 := integrable_expSum_mul S P p (pd (dir j) φ)
  have h2 := integrable_expSum_mul S (dPre (dir j) P p) p φ
  have h3 := integrable_expSum_mul S P p (mulPoly (pderiv (dir j) (p j)) φ)
  have ibp : ∫ x, expSum S P p (toC x) * (pd (dir j) φ).1 x =
      -∫ x, expSum S (dPre (dir j) P p) p (toC x) * φ.1 x := by
    have := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (μ := volume) (𝕜 := ℂ)
      (f := fun x => expSum S P p (toC x)) (g := φ.1) (v := Pi.single (dir j) 1)
      (by simpa only [fderiv_expSum_toC] using h2) h1 h0
      (fun x _ => (hasFDerivAt_expSum_toC S P p x).differentiableAt)
      (fun x _ => testSpace.differentiable φ x)
    simpa only [fderiv_expSum_toC, pd_apply] using this
  calc ∫ x, expSum S P p (toC x) * (adj (dir j) a (C a * pderiv (dir j) (p j)) φ).1 x
      = ∫ x, (-a * (expSum S P p (toC x) * (pd (dir j) φ).1 x)
          - a * (expSum S P p (toC x) * (mulPoly (pderiv (dir j) (p j)) φ).1 x)) := by
        congr 1; ext x
        rw [adj_apply, pd_apply, mulPoly_apply, map_mul, eval_C]; ring
    _ = -a * (∫ x, expSum S P p (toC x) * (pd (dir j) φ).1 x)
          - a * ∫ x, expSum S P p (toC x) * (mulPoly (pderiv (dir j) (p j)) φ).1 x := by
        rw [integral_sub (h1.const_mul _) (h3.const_mul _), integral_const_mul, integral_const_mul]
    _ = a * ((∫ x, expSum S (dPre (dir j) P p) p (toC x) * φ.1 x)
          - ∫ x, expSum S P p (toC x) * (mulPoly (pderiv (dir j) (p j)) φ).1 x) := by
        rw [ibp]; ring
    _ = _ := by
        rw [← integral_sub h2 h3]
        congr 2; ext x
        rw [expSum_step, mulPoly_apply]; ring

lemma integral_prod_adj (S : Finset ι) (p : ι → MvPolynomial (Fin d) ℂ) (dir : ι → Fin d) (a : ι → ℂ)
    (l : List ι) : ∀ (P : ι → MvPolynomial (Fin d) ℂ) (φ : testSpace Ω),
    ∫ x, expSum S P p (toC x) *
        ((l.map fun j => adj (dir j) (a j) (C (a j) * pderiv (dir j) (p j))).prod φ).1 x =
      (l.map a).prod *
        ∫ x, expSum S (fun i => steps (fun j => pderiv (dir j)) p i l (P i)) p (toC x) * φ.1 x := by
  induction l with
  | nil => intro P φ; simp
  | cons j l ih =>
    intro P φ
    simp only [List.map_cons, List.prod_cons, Module.End.mul_apply, steps_cons]
    rw [integral_adj, ih, mul_assoc]

/-! ### Limits of the operators -/

lemma mulPoly_eq_sum {N : ℕ} {u : MvPolynomial (Fin d) ℂ} (hu : u.totalDegree ≤ N) (φ : testSpace Ω) :
    mulPoly u φ = ∑ α ∈ monos d N, u.coeff α • mulPoly (monomial α 1) φ := by
  ext x
  have h1 : (∑ α ∈ monos d N, u.coeff α • mulPoly (monomial α 1) φ).1 x =
      ∑ α ∈ monos d N, u.coeff α * ((∏ i, toC x i ^ α i) * φ.1 x) := by
    rw [AddSubmonoidClass.coe_finsetSum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun α _ => ?_
    simp [eval_monomial, Finsupp.prod_fintype]
  rw [h1, mulPoly_apply, eval_eq', Finset.sum_subset (support_subset_monos hu) fun α _ h => by
    rw [notMem_support_iff.1 h, zero_mul], Finset.sum_mul]
  exact Finset.sum_congr rfl fun α _ => mul_assoc _ _ _

lemma tendsto_adj {N : ℕ} (i : Fin d) {a : ℕ → ℂ} {a' : ℂ} {u : ℕ → MvPolynomial (Fin d) ℂ}
    {u' : MvPolynomial (Fin d) ℂ} (ha : Tendsto a atTop (𝓝 a')) (hu : ∀ n, (u n).totalDegree ≤ N)
    (hu' : ∀ α, Tendsto (fun n => (u n).coeff α) atTop (𝓝 (u'.coeff α)))
    {Λn : ℕ → testSpace Ω →ₗ[ℂ] ℂ} {Λ : testSpace Ω →ₗ[ℂ] ℂ}
    (h : ∀ φ, Tendsto (fun n => Λn n φ) atTop (𝓝 (Λ φ))) (φ : testSpace Ω) :
    Tendsto (fun n => Λn n (adj i (a n) (u n) φ)) atTop (𝓝 (Λ (adj i a' u' φ))) := by
  have hd := (coeffNorm_sub_tendsto hu hu').1
  have key : ∀ (L : testSpace Ω →ₗ[ℂ] ℂ) (b : ℂ) (v : MvPolynomial (Fin d) ℂ), v.totalDegree ≤ N →
      L (adj i b v φ) = -(b * L (pd i φ)) - ∑ α ∈ monos d N, v.coeff α * L (mulPoly (monomial α 1) φ) := by
    intro L b v hv
    rw [adj, LinearMap.sub_apply, LinearMap.neg_apply, LinearMap.smul_apply, mulPoly_eq_sum hv, map_sub, map_neg,
      map_smul, map_sum]
    simp
  rw [key Λ a' u' hd]
  simp only [fun n => key (Λn n) (a n) (u n) (hu n)]
  exact ((ha.mul (h _)).neg).sub (tendsto_finsetSum _ fun α _ => (hu' α).mul (h _))

lemma tendsto_prod_adj {N : ℕ} (dir : ι → Fin d) {a : ℕ → ι → ℂ} {a' : ι → ℂ}
    {u : ℕ → ι → MvPolynomial (Fin d) ℂ} {u' : ι → MvPolynomial (Fin d) ℂ} (l : List ι)
    (ha : ∀ j ∈ l, Tendsto (fun n => a n j) atTop (𝓝 (a' j)))
    (hu : ∀ j ∈ l, ∀ n, (u n j).totalDegree ≤ N)
    (hu' : ∀ j ∈ l, ∀ α, Tendsto (fun n => (u n j).coeff α) atTop (𝓝 ((u' j).coeff α))) :
    ∀ (Λn : ℕ → testSpace Ω →ₗ[ℂ] ℂ) (Λ : testSpace Ω →ₗ[ℂ] ℂ),
      (∀ φ, Tendsto (fun n => Λn n φ) atTop (𝓝 (Λ φ))) → ∀ φ,
      Tendsto (fun n => Λn n ((l.map fun j => adj (dir j) (a n j) (u n j)).prod φ)) atTop
        (𝓝 (Λ ((l.map fun j => adj (dir j) (a' j) (u' j)).prod φ))) := by
  induction l with
  | nil => intro Λn Λ h φ; simpa using h φ
  | cons j l ih =>
    intro Λn Λ h φ
    have hj : j ∈ j :: l := List.mem_cons_self
    have h1 := ih (fun i hi => ha i (List.mem_cons_of_mem _ hi)) (fun i hi => hu i (List.mem_cons_of_mem _ hi))
      (fun i hi => hu' i (List.mem_cons_of_mem _ hi)) (fun n => Λn n ∘ₗ adj (dir j) (a n j) (u n j))
      (Λ ∘ₗ adj (dir j) (a' j) (u' j)) (fun ψ => tendsto_adj (dir j) (ha j hj) (hu j hj) (hu' j hj) h ψ) φ
    simpa using h1

lemma prod_adj_zero (dir : ι → Fin d) (u : ι → MvPolynomial (Fin d) ℂ) (l : List ι) :
    (l.map fun j => adj (dir j) 0 (u j)).prod =
      (mulPoly (l.map fun j => -u j).prod : Module.End ℂ (testSpace Ω)) := by
  induction l with
  | nil =>
    ext φ x
    simp
  | cons j l ih =>
    rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.prod_cons]
    ext φ x
    rw [Module.End.mul_apply, adj_apply, mulPoly_apply, mulPoly_apply, map_mul, map_neg]
    ring

/-- **Elimination.**  The terms whose exponents diverge are annihilated by operators `W n` that converge to
the multiplication by a nonzero polynomial.  No assumption is made about the size of their prefactors. -/
theorem exists_elimination {m s : ℕ} (S : Finset ι) (P p : ℕ → ι → MvPolynomial (Fin d) ℂ)
    (hP : ∀ n, ∀ j ∈ S, (P n j).totalDegree ≤ s) (hp : ∀ n, ∀ j ∈ S, (p n j).totalDegree ≤ m)
    (a : ℕ → ι → ℂ) (p' : ι → MvPolynomial (Fin d) ℂ)
    (ha : ∀ j ∈ S, Tendsto (fun n => a n j) atTop (𝓝 0))
    (hap : ∀ j ∈ S, ∀ α, Tendsto (fun n => a n j * (p n j).coeff α) atTop (𝓝 ((p' j).coeff α)))
    (hp' : ∀ j ∈ S, ∃ i, pderiv i (p' j) ≠ 0) (Ω : Set (Fin d → ℝ)) :
    ∃ Q : MvPolynomial (Fin d) ℂ, Q ≠ 0 ∧ ∃ W : ℕ → testSpace Ω →ₗ[ℂ] testSpace Ω,
      (∀ n φ, ∫ x, expSum S (P n) (p n) (toC x) * (W n φ).1 x = 0) ∧
      ∀ (Λn : ℕ → testSpace Ω →ₗ[ℂ] ℂ) (Λ : testSpace Ω →ₗ[ℂ] ℂ),
        (∀ φ, Tendsto (fun n => Λn n φ) atTop (𝓝 (Λ φ))) →
        ∀ φ, Tendsto (fun n => Λn n (W n φ)) atTop (𝓝 (Λ (mulPoly Q φ))) := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | ⟨j0, hj0⟩
  · refine ⟨1, one_ne_zero, fun _ => LinearMap.id, fun n φ => by simp [expSum], fun Λn Λ h φ => ?_⟩
    have : mulPoly 1 φ = φ := by ext x; simp
    simpa [this] using h φ
  let dir : ι → Fin d := fun j => if hj : j ∈ S then (hp' j hj).choose else (hp' j0 hj0).choose
  have hdir : ∀ j ∈ S, pderiv (dir j) (p' j) ≠ 0 := by
    intro j hj
    have := (hp' j hj).choose_spec
    simpa only [dir, hj, dite_true] using this
  set l := blocks m s S.toList with hl
  have hmem : ∀ j ∈ l, j ∈ S := fun j hj => Finset.mem_toList.1 (mem_of_mem_blocks hj)
  refine ⟨(l.map fun j => -pderiv (dir j) (p' j)).prod, ?_, fun n =>
    (l.map fun j => adj (dir j) (a n j) (C (a n j) * pderiv (dir j) (p n j))).prod, fun n φ => ?_,
    fun Λn Λ h φ => ?_⟩
  · refine List.prod_ne_zero fun h0 => ?_
    obtain ⟨j, hj, hj'⟩ := List.mem_map.1 h0
    exact hdir j (hmem j hj) (neg_eq_zero.1 hj')
  · rw [integral_prod_adj]
    have h0 : ∀ i ∈ S, steps (fun j => pderiv (dir j)) (p n) i l (P n i) = 0 := by
      intro i hi
      refine steps_blocks (deg := MvPolynomial.totalDegree) (fun j _ => isDeg_pderiv (dir j)) (fun j hj => ?_)
        (Finset.mem_toList.2 hi) (hP n i hi)
      refine (totalDegree_sub _ _).trans (max_le ?_ ?_)
      · exact ((totalDegree_pderiv_le _ _).trans (Nat.sub_le _ _)).trans (hp n i hi)
      · exact ((totalDegree_pderiv_le _ _).trans (Nat.sub_le _ _)).trans (hp n j (Finset.mem_toList.1 hj))
    have h1 : ∀ x : Fin d → ℝ,
        expSum S (fun i => steps (fun j => pderiv (dir j)) (p n) i l (P n i)) (p n) (toC x) = 0 := by
      intro x
      refine Finset.sum_eq_zero fun i hi => ?_
      simp only [h0 i hi, map_zero, zero_mul]
    simp [h1]
  · rw [← prod_adj_zero dir]
    refine tendsto_prod_adj (N := m) dir l (fun j hj => ha j (hmem j hj)) (fun j hj n => ?_)
      (fun j hj α => ?_) Λn Λ h φ
    · refine (totalDegree_mul _ _).trans ?_
      rw [totalDegree_C, zero_add]
      exact ((totalDegree_pderiv_le _ _).trans (Nat.sub_le _ _)).trans (hp n j (hmem j hj))
    · simp only [coeff_C_mul, coeff_pderiv, ← mul_assoc]
      exact (hap j (hmem j hj) _).mul_const _

end GaussianLimits
