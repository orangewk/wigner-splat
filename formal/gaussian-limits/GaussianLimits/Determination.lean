module

public import GaussianLimits.Elimination
public import GaussianLimits.NullSet
public import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

/-!
# The limit is determined by the terms whose exponents converge
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial
open scoped ContDiff

namespace GaussianLimits

variable {d : ℕ} {ι : Type*} {Ω : Set (Fin d → ℝ)}

/-- The functional `φ ↦ ∫ F φ` on test functions. -/
noncomputable def lam (F : (Fin d → ℝ) → ℂ) (hF : LocallyIntegrableOn F Ω) : testSpace Ω →ₗ[ℂ] ℂ where
  toFun φ := ∫ x, F x * φ.1 x
  map_add' φ ψ := by
    rw [← integral_add (integrable_mul_test hF φ) (integrable_mul_test hF ψ)]
    simp [mul_add]
  map_smul' c φ := by
    simp only [RingHom.id_apply, smul_eq_mul]
    rw [← integral_const_mul]
    congr 1
    ext x
    simp [mul_left_comm]

lemma lam_apply (F : (Fin d → ℝ) → ℂ) (hF : LocallyIntegrableOn F Ω) (φ : testSpace Ω) :
    lam F hF φ = ∫ x, F x * φ.1 x := rfl

lemma locallyIntegrableOn_of_continuous {F : (Fin d → ℝ) → ℂ} (hF : Continuous F) :
    LocallyIntegrableOn F Ω := hF.locallyIntegrable.locallyIntegrableOn Ω

/-- A locally integrable function whose product with a nonzero polynomial is zero as a distribution. -/
lemma ae_eq_zero_of_integral_mulPoly (hΩ : IsOpen Ω) {F : (Fin d → ℝ) → ℂ} (hF : LocallyIntegrableOn F Ω)
    {Q : MvPolynomial (Fin d) ℂ} (hQ : Q ≠ 0)
    (h : ∀ φ : testSpace Ω, ∫ x, F x * (mulPoly Q φ).1 x = 0) : ∀ᵐ x ∂volume.restrict Ω, F x = 0 := by
  have hF' : LocallyIntegrableOn (fun x => eval (toC x) Q * F x) Ω :=
    hF.continuousOn_mul (contDiff_eval_toC Q).continuous.continuousOn hΩ.isLocallyClosed
  have h1 : ∀ᵐ x : Fin d → ℝ, x ∈ Ω → eval (toC x) Q * F x = 0 := by
    refine hΩ.ae_eq_zero_of_integral_contDiff_smul_eq_zero hF' fun g hg hgc hgs => ?_
    have hs : tsupport (fun x => (g x : ℂ)) ⊆ tsupport g :=
      closure_mono fun x hx => by
        simp only [Function.mem_support, ne_eq, Complex.ofReal_eq_zero] at hx
        exact hx
    let φ : testSpace Ω := ⟨fun x => (g x : ℂ), Complex.ofRealCLM.contDiff.comp hg,
      hgc.mono' ((subset_tsupport _).trans hs), hs.trans hgs⟩
    rw [← h φ]
    congr 1
    ext x
    rw [mulPoly_apply, Complex.real_smul]
    ring
  rw [ae_restrict_iff' hΩ.measurableSet]
  filter_upwards [h1, ae_eval_toC_ne_zero hQ] with x hx hx' hxΩ
  exact (mul_eq_zero.1 (hx hxΩ)).resolve_left hx'

/-- **The terms with divergent exponents do not contribute to the limit.** -/
theorem ae_eq_of_tendsto {m s : ℕ} (hΩ : IsOpen Ω) (S : Finset ι) (P p : ℕ → ι → MvPolynomial (Fin d) ℂ)
    (hP : ∀ n, ∀ j ∈ S, (P n j).totalDegree ≤ s) (hp : ∀ n, ∀ j ∈ S, (p n j).totalDegree ≤ m)
    (a : ℕ → ι → ℂ) (p' : ι → MvPolynomial (Fin d) ℂ)
    (ha : ∀ j ∈ S, Tendsto (fun n => a n j) atTop (𝓝 0))
    (hap : ∀ j ∈ S, ∀ α, Tendsto (fun n => a n j * (p n j).coeff α) atTop (𝓝 ((p' j).coeff α)))
    (hp' : ∀ j ∈ S, ∃ i, pderiv i (p' j) ≠ 0)
    {H : ℕ → (Fin d → ℝ) → ℂ} {H' : (Fin d → ℝ) → ℂ} (hH : ∀ n, Continuous (H n)) (hH' : Continuous H')
    (hlim : ∀ φ : testSpace Ω, Tendsto (fun n => ∫ x, H n x * φ.1 x) atTop (𝓝 (∫ x, H' x * φ.1 x)))
    {f : (Fin d → ℝ) → ℂ} (hf : LocallyIntegrableOn f Ω)
    (h : ∀ φ : testSpace Ω, Tendsto (fun n => ∫ x, (expSum S (P n) (p n) (toC x) + H n x) * φ.1 x) atTop
      (𝓝 (∫ x, f x * φ.1 x))) :
    ∀ᵐ x ∂volume.restrict Ω, f x = H' x := by
  obtain ⟨Q, hQ, W, hW, hWlim⟩ := exists_elimination S P p hP hp a p' ha hap hp' Ω
  have hH'i : LocallyIntegrableOn H' Ω := locallyIntegrableOn_of_continuous hH'
  have h1 : ∀ φ : testSpace Ω, Tendsto
      (fun n => lam (fun x => expSum S (P n) (p n) (toC x)) (locallyIntegrableOn_of_continuous (continuous_expSum_toC _ _ _)) φ)
      atTop (𝓝 ((lam f hf - lam H' hH'i) φ)) := by
    intro φ
    rw [LinearMap.sub_apply]
    refine ((h φ).sub (hlim φ)).congr fun n => ?_
    have i1 := integrable_expSum_mul S (P n) (p n) φ
    have i2 := integrable_mul_test (locallyIntegrableOn_of_continuous (hH n)) φ
    rw [lam_apply]
    simp only [add_mul]
    rw [integral_add i1 i2, add_sub_cancel_right]
  have h2 : ∀ φ : testSpace Ω, ∫ x, (f x - H' x) * (mulPoly Q φ).1 x = 0 := by
    intro φ
    have h4 : (lam f hf - lam H' hH'i) (mulPoly Q φ) = 0 :=
      tendsto_nhds_unique (hWlim _ _ h1 φ) (tendsto_const_nhds.congr fun n => (hW n φ).symm)
    rw [LinearMap.sub_apply, lam_apply, lam_apply,
      ← integral_sub (integrable_mul_test hf _) (integrable_mul_test hH'i _)] at h4
    simpa only [sub_mul] using h4
  filter_upwards [ae_eq_zero_of_integral_mulPoly hΩ (hf.sub hH'i) hQ h2] with x hx
  exact sub_eq_zero.1 hx

/-- Integrals against test functions of functions that converge locally uniformly on `ℂ^d`. -/
lemma tendsto_integral_mul {G : ℕ → (Fin d → ℂ) → ℂ} {G' : (Fin d → ℂ) → ℂ} (hG : ∀ n, Continuous (G n))
    (hG' : Continuous G') (h : TendstoLocallyUniformly G G' atTop) {K : (Fin d → ℝ) → ℂ} (hK : Continuous K)
    (φ : testSpace Ω) :
    Tendsto (fun n => ∫ x, K x * G n (toC x) * φ.1 x) atTop (𝓝 (∫ x, K x * G' (toC x) * φ.1 x)) := by
  have hc : IsCompact (tsupport φ.1) := φ.2.2.1
  have hc' : IsCompact (toC '' tsupport φ.1) := hc.image continuous_toC
  have h1 := (tendstoLocallyUniformly_iff_forall_isCompact.1 h) _ hc'
  obtain ⟨B, hB⟩ := hc'.exists_bound_of_continuousOn hG'.continuousOn
  have hφ : Integrable fun x => K x * φ.1 x := integrable_mul_test (locallyIntegrableOn_of_continuous hK) φ
  refine tendsto_integral_filter_of_dominated_convergence (fun x => (B + 1) * ‖K x * φ.1 x‖) ?_ ?_
    (hφ.norm.const_mul _) ?_
  · exact Eventually.of_forall fun n =>
      ((hK.mul ((hG n).comp continuous_toC)).mul φ.2.1.continuous).aestronglyMeasurable
  · filter_upwards [Metric.tendstoUniformlyOn_iff.1 h1 1 one_pos] with n hn
    refine Eventually.of_forall fun x => ?_
    have e : K x * G n (toC x) * φ.1 x = G n (toC x) * (K x * φ.1 x) := by ring
    rw [e, norm_mul]
    by_cases hx : x ∈ tsupport φ.1
    · have h2 := hn (toC x) ⟨x, hx, rfl⟩
      rw [dist_eq_norm] at h2
      have h3 : ‖G n (toC x)‖ ≤ B + 1 := by
        calc ‖G n (toC x)‖ = ‖G' (toC x) - (G' (toC x) - G n (toC x))‖ := by congr 1; ring
          _ ≤ ‖G' (toC x)‖ + ‖G' (toC x) - G n (toC x)‖ := norm_sub_le _ _
          _ ≤ B + 1 := add_le_add (hB _ ⟨x, hx, rfl⟩) h2.le
      gcongr
    · rw [image_eq_zero_of_notMem_tsupport hx]
      simp
  · refine Eventually.of_forall fun x => (Tendsto.const_mul _ ?_).mul_const _
    exact (tendstoLocallyUniformlyOn_univ.2 h).tendsto_at (Set.mem_univ (toC x))

end GaussianLimits
