module

public import GaussianLimits.Determination
public import GaussianLimits.ExpApprox
public import GaussianLimits.Extraction
public import Mathlib.MeasureTheory.Measure.OpenPos

/-!
# Limits of sums of exponentials of polynomials: the main step

After passing to a subsequence every exponent converges or diverges.  The terms whose exponents converge are
grouped by the limits of the exponents.  Each group is `exp q` times a sum of exponentials whose exponents
tend to zero, and such a sum is close to a polynomial.  The coefficients of these polynomials are bounded.
Otherwise we divide by the largest one.  The limit then vanishes, which contradicts the independence of
exponentials of distinct polynomials.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial
open scoped ContDiff

namespace GaussianLimits

variable {d : ℕ} {ι : Type*} {Ω : Set (Fin d → ℝ)}

/-! ### Preparations -/

lemma tendsto_coeff_of_coeffVec {N : ℕ} {T : ℕ → MvPolynomial (Fin d) ℂ} (hT : ∀ n, (T n).totalDegree ≤ N)
    {b : monos d N → ℂ} (h : Tendsto (fun n => coeffVec N (T n)) atTop (𝓝 b)) (α : Fin d →₀ ℕ) :
    Tendsto (fun n => (T n).coeff α) atTop (𝓝 ((ofVec b).coeff α)) := by
  by_cases hα : α.degree ≤ N
  · have h1 := (tendsto_pi_nhds.1 h) ⟨α, mem_monos.2 hα⟩
    rw [coeff_ofVec b ⟨α, mem_monos.2 hα⟩]
    exact h1
  · rw [coeff_ofVec_of_lt b (not_le.1 hα)]
    exact tendsto_const_nhds.congr fun n => (coeff_eq_zero_of_totalDegree_le (hT n) (not_le.1 hα)).symm

lemma coeffVec_smul {N : ℕ} (c : ℂ) (T : MvPolynomial (Fin d) ℂ) : coeffVec N (c • T) = c • coeffVec N T := by
  ext α
  simp [coeffVec]

lemma ofVec_eq_zero {N : ℕ} {v : monos d N → ℂ} (h : ofVec v = 0) : v = 0 := by
  ext α
  rw [← coeff_ofVec v α, h]
  simp

lemma expSum_smul (S : Finset ι) (c : ℂ) (P p : ι → MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ) :
    expSum S (c • P) p z = c * expSum S P p z := by
  simp only [expSum, Finset.mul_sum, Pi.smul_apply, smul_eval, mul_assoc]

lemma expSum_eq_exp_mul (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (q : MvPolynomial (Fin d) ℂ)
    (z : Fin d → ℂ) :
    expSum S P p z = Complex.exp (eval z q) * expSum S P (fun j => p j - q) z := by
  simp only [expSum, Finset.mul_sum, map_sub, Complex.exp_sub]
  refine Finset.sum_congr rfl fun j _ => ?_
  have := Complex.exp_ne_zero (eval z q)
  field_simp

open Classical in
/-- The sum of the terms with indices outside `E`, grouped according to the values of `cl`. -/
lemma expSum_univ_eq [Fintype ι] [DecidableEq ι] (E : Finset ι) (cl : ι → MvPolynomial (Fin d) ℂ)
    (P p : ι → MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ) :
    expSum Finset.univ P p z = expSum E P p z + ∑ q ∈ Eᶜ.image cl, Complex.exp (eval z q) *
      expSum (Eᶜ.filter fun j => cl j = q) P (fun j => p j - q) z := by
  simp only [← expSum_eq_exp_mul]
  have h1 : ∑ q ∈ Eᶜ.image cl, expSum (Eᶜ.filter fun j => cl j = q) P p z = expSum Eᶜ P p z :=
    Finset.sum_fiberwise_of_maps_to (fun j hj => Finset.mem_image_of_mem cl hj) _
  rw [h1]
  exact (Finset.sum_add_sum_compl E _).symm

/-! ### The main step -/

open Classical in
/-- **Main step.**  Let the sums `F n = ∑ j, P n j * exp (p n j)` converge to `f` in the sense of
distributions on `Ω`.  After passing to a subsequence, the exponents with indices in `E` diverge and the other
exponents converge to `cl j`.  The sums over the indices with the same limit `q` converge to `Q q * exp q`,
and `f` is the sum of these limits. -/
theorem exists_limit {s m : ℕ} [Fintype ι] [DecidableEq ι] (hΩ : IsOpen Ω) (hne : Ω.Nonempty)
    (P p : ℕ → ι → MvPolynomial (Fin d) ℂ) (hP : ∀ n j, (P n j).totalDegree ≤ s)
    (hp : ∀ n j, (p n j).totalDegree ≤ m) (hp0 : ∀ n j, constantCoeff (p n j) = 0)
    {f : (Fin d → ℝ) → ℂ} (hf : LocallyIntegrableOn f Ω)
    (h : ∀ φ : testSpace Ω, Tendsto (fun n => ∫ x, expSum Finset.univ (P n) (p n) (toC x) * φ.1 x) atTop
      (𝓝 (∫ x, f x * φ.1 x))) :
    ∃ (θ : ℕ → ℕ) (E : Finset ι) (cl : ι → MvPolynomial (Fin d) ℂ)
      (Q : MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ), StrictMono θ ∧
      (∀ j ∈ E, Tendsto (fun n => coeffNorm (p (θ n) j)) atTop atTop) ∧
      (∀ j ∉ E, ∀ α, Tendsto (fun n => (p (θ n) j).coeff α) atTop (𝓝 ((cl j).coeff α))) ∧
      (∀ q ∈ Eᶜ.image cl, TendstoExp m
        (fun n => expSum (Eᶜ.filter fun j => cl j = q) (P (θ n)) (fun j => p (θ n) j - q))
        (fun z => eval z (Q q))) ∧
      ∀ᵐ x ∂volume.restrict Ω, f x = expSum (Eᶜ.image cl) Q id (toC x) := by
  -- a subsequence along which every exponent converges or diverges
  obtain ⟨θ₁, hθ₁, h1⟩ := exists_subseq_tendsto_or_escape fun n j => coeffVec m (p n j)
  set E : Finset ι := Finset.univ.filter fun j =>
    ¬ ∃ b, Tendsto (fun n => coeffVec m (p (θ₁ n) j)) atTop (𝓝 b) with hE
  have hfar : ∀ j, ∃ b, j ∈ E → Tendsto (fun n => ‖coeffVec m (p (θ₁ n) j)‖) atTop atTop ∧ ‖b‖ = 1 ∧
      Tendsto (fun n => ‖coeffVec m (p (θ₁ n) j)‖⁻¹ • coeffVec m (p (θ₁ n) j)) atTop (𝓝 b) := by
    intro j
    by_cases hj : j ∈ E
    · obtain ⟨h2, b, hb1, hb2⟩ := (h1 j).resolve_left (Finset.mem_filter.1 hj).2
      exact ⟨b, fun _ => ⟨h2, hb1, hb2⟩⟩
    · exact ⟨0, fun h => absurd h hj⟩
  have hnear : ∀ j, ∃ b, j ∉ E → Tendsto (fun n => coeffVec m (p (θ₁ n) j)) atTop (𝓝 b) := by
    intro j
    by_cases hj : ∃ b, Tendsto (fun n => coeffVec m (p (θ₁ n) j)) atTop (𝓝 b)
    · exact ⟨hj.choose, fun _ => hj.choose_spec⟩
    · exact ⟨0, fun h => absurd (Finset.mem_filter.2 ⟨Finset.mem_univ j, hj⟩) h⟩
  choose b' hb' using hfar
  choose b hb using hnear
  let cl : ι → MvPolynomial (Fin d) ℂ := fun j => ofVec (b j)
  have hcl : ∀ j ∉ E, ∀ α, Tendsto (fun n => (p (θ₁ n) j).coeff α) atTop (𝓝 ((cl j).coeff α)) :=
    fun j hj α => tendsto_coeff_of_coeffVec (fun n => hp _ _) (hb j hj) α
  have hcld : ∀ j, (cl j).totalDegree ≤ m := fun j => totalDegree_ofVec_le _
  have hcl0 : ∀ j ∉ E, constantCoeff (cl j) = 0 := by
    intro j hj
    rw [constantCoeff_eq]
    refine tendsto_nhds_unique (hcl j hj 0) (tendsto_const_nhds.congr fun n => ?_)
    rw [← constantCoeff_eq, hp0]
  -- the normalized divergent exponents
  let a : ℕ → ι → ℂ := fun n j => ((‖coeffVec m (p (θ₁ n) j)‖⁻¹ : ℝ) : ℂ)
  let p' : ι → MvPolynomial (Fin d) ℂ := fun j => ofVec (b' j)
  have ha : ∀ j ∈ E, Tendsto (fun n => a n j) atTop (𝓝 0) := by
    intro j hj
    have h2 : Tendsto (fun n => a n j) atTop (𝓝 ((0 : ℝ) : ℂ)) :=
      (Complex.continuous_ofReal.tendsto _).comp (tendsto_inv_atTop_zero.comp (hb' j hj).1)
    rwa [Complex.ofReal_zero] at h2
  have hap : ∀ j ∈ E, ∀ α, Tendsto (fun n => a n j * (p (θ₁ n) j).coeff α) atTop (𝓝 ((p' j).coeff α)) := by
    intro j hj α
    have h2 := tendsto_coeff_of_coeffVec (N := m) (T := fun n => a n j • p (θ₁ n) j) (b := b' j)
      (fun n => (totalDegree_smul_le _ _).trans (hp _ _))
      ((hb' j hj).2.2.congr fun n => by rw [coeffVec_smul]; rfl) α
    simpa using h2
  have hp' : ∀ j ∈ E, ∃ i, pderiv i (p' j) ≠ 0 := by
    intro j hj
    refine exists_pderiv_ne_zero ?_ fun h0 => ?_
    · rw [constantCoeff_eq]
      refine tendsto_nhds_unique (hap j hj 0) (tendsto_const_nhds.congr fun n => ?_)
      rw [← constantCoeff_eq, hp0, mul_zero]
    · have h2 := (hb' j hj).2.1
      rw [ofVec_eq_zero h0, norm_zero] at h2
      exact zero_ne_one h2
  -- the groups of convergent exponents
  let N : MvPolynomial (Fin d) ℂ → Finset ι := fun q => Eᶜ.filter fun j => cl j = q
  have hN : ∀ q, ∀ j ∈ N q, j ∉ E ∧ cl j = q := fun q j hj =>
    ⟨Finset.mem_compl.1 (Finset.mem_filter.1 hj).1, (Finset.mem_filter.1 hj).2⟩
  have hTex := fun q : MvPolynomial (Fin d) ℂ => exists_taylor_seq m s (N q) (fun n j => p (θ₁ n) j - q)
    (fun n j hj => by
      obtain ⟨-, rfl⟩ := hN q j hj
      exact (totalDegree_sub _ _).trans (max_le (hp _ _) (hcld j)))
    (fun n j hj => by
      obtain ⟨hjE, rfl⟩ := hN q j hj
      rw [map_sub, hp0, hcl0 j hjE, sub_zero])
    (fun j hj α => by
      obtain ⟨hjE, rfl⟩ := hN q j hj
      simpa using (hcl j hjE α).sub_const ((cl j).coeff α))
  choose M T hTd hT using hTex
  let 𝒬 : Finset (MvPolynomial (Fin d) ℂ) := Eᶜ.image cl
  let x : ℕ → Unit → ((q : 𝒬) → (monos d (M q) → ℂ)) := fun n _ q => coeffVec (M q) (T q n (P (θ₁ n)))
  obtain ⟨θ₂, hθ₂, h2⟩ := exists_subseq_tendsto_or_escape x
  -- the limit of a multiple of the sums
  have key : ∀ (l : ℕ → ℂ) (x' : (q : 𝒬) → (monos d (M q) → ℂ)) (g : (Fin d → ℝ) → ℂ),
      LocallyIntegrableOn g Ω → Tendsto (fun n => l n • x (θ₂ n) ()) atTop (𝓝 x') →
      (∀ φ : testSpace Ω, Tendsto
        (fun n => l n * ∫ y, expSum Finset.univ (P (θ₁ (θ₂ n))) (p (θ₁ (θ₂ n))) (toC y) * φ.1 y) atTop
        (𝓝 (∫ y, g y * φ.1 y))) →
      ∃ Q : MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ, (∀ q : 𝒬, Q q = ofVec (x' q)) ∧
        (∀ q ∈ 𝒬, TendstoExp m (fun n => expSum (N q) (l n • P (θ₁ (θ₂ n))) (fun j => p (θ₁ (θ₂ n)) j - q))
          (fun z => eval z (Q q))) ∧
        ∀ᵐ y ∂volume.restrict Ω, g y = expSum 𝒬 Q id (toC y) := by
    intro l x' g hg hx' hlg
    let Q : MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ := fun q =>
      if hq : q ∈ 𝒬 then ofVec (x' ⟨q, hq⟩) else 0
    have hQ : ∀ q : 𝒬, Q q = ofVec (x' q) := fun q => dite_eq_left q.2
    have hPs : ∀ n j, ((l n • P (θ₁ (θ₂ n))) j).totalDegree ≤ s := fun n j =>
      (totalDegree_smul_le _ _).trans (hP _ _)
    have hconv : ∀ q ∈ 𝒬, TendstoExp m
        (fun n => expSum (N q) (l n • P (θ₁ (θ₂ n))) (fun j => p (θ₁ (θ₂ n)) j - q))
        (fun z => eval z (Q q)) := by
      intro q hq
      refine hT q θ₂ hθ₂.tendsto_atTop (fun n => l n • P (θ₁ (θ₂ n))) (fun n j _ => hPs n j) (Q q) fun α => ?_
      rw [hQ ⟨q, hq⟩]
      refine tendsto_coeff_of_coeffVec (N := M q) (fun n => hTd q _ _ fun j _ => hPs n j) ?_ α
      refine ((tendsto_pi_nhds.1 hx') ⟨q, hq⟩).congr fun n => ?_
      rw [map_smul, coeffVec_smul]
      rfl
    refine ⟨Q, hQ, hconv, ?_⟩
    let H : ℕ → (Fin d → ℝ) → ℂ := fun n y => ∑ q ∈ 𝒬, Complex.exp (eval (toC y) q) *
      expSum (N q) (l n • P (θ₁ (θ₂ n))) (fun j => p (θ₁ (θ₂ n)) j - q) (toC y)
    have hKc : ∀ q : MvPolynomial (Fin d) ℂ, Continuous fun y : Fin d → ℝ => Complex.exp (eval (toC y) q) :=
      fun q => Complex.continuous_exp.comp ((contDiff_eval_toC q).continuous)
    have hterm : ∀ q n, Continuous fun y : Fin d → ℝ => Complex.exp (eval (toC y) q) *
        expSum (N q) (l n • P (θ₁ (θ₂ n))) (fun j => p (θ₁ (θ₂ n)) j - q) (toC y) := fun q n =>
      (hKc q).mul (continuous_expSum_toC _ _ _)
    have hH : ∀ n, Continuous (H n) := fun n => continuous_finsetSum _ fun q _ => hterm q n
    refine ae_eq_of_tendsto (m := m) (s := s) hΩ E (fun n => l n • P (θ₁ (θ₂ n))) (fun n => p (θ₁ (θ₂ n)))
      (fun n j _ => hPs n j) (fun n j _ => hp _ j) (fun n => a (θ₂ n)) p'
      (fun j hj => (ha j hj).comp hθ₂.tendsto_atTop) (fun j hj α => (hap j hj α).comp hθ₂.tendsto_atTop) hp'
      hH (continuous_expSum_toC 𝒬 Q id) (fun φ => ?_) hg (fun φ => ?_)
    · have h3 := tendsto_finsetSum 𝒬 fun q hq => tendsto_integral_mul (fun n => continuous_expSum _ _ _)
        (MvPolynomial.continuous_eval (Q q)) (hconv q hq).tendstoLocallyUniformly (hKc q) φ
      refine (h3.congr fun n => ?_).trans_eq ?_
      · rw [← integral_finsetSum _ fun q _ => integrable_mul_test (locallyIntegrableOn_of_continuous (hterm q n)) φ]
        simp only [H, Finset.sum_mul]
      · congr 1
        have hi : ∀ q, Integrable fun y => Complex.exp (eval (toC y) q) * eval (toC y) (Q q) * φ.1 y :=
          fun q => integrable_mul_test
            (locallyIntegrableOn_of_continuous ((hKc q).mul (contDiff_eval_toC (Q q)).continuous)) φ
        rw [← integral_finsetSum _ fun q _ => hi q]
        congr 1
        ext y
        simp only [expSum, Finset.sum_mul, id_eq]
        exact Finset.sum_congr rfl fun q _ => by ring
    · refine (hlg φ).congr fun n => ?_
      rw [← integral_const_mul]
      congr 1
      ext y
      rw [← mul_assoc, ← expSum_smul, expSum_univ_eq E cl]
  have hsub : StrictMono (θ₁ ∘ θ₂) := hθ₁.comp hθ₂
  rcases h2 () with ⟨x', hx'⟩ | ⟨hx1, x', hx'1, hx'⟩
  · -- the approximating polynomials converge
    obtain ⟨Q, -, hQ2, hQ3⟩ := key (fun _ => 1) x' f hf (by simpa using hx') fun φ => by
      simp only [one_mul]
      exact (h φ).comp hsub.tendsto_atTop
    refine ⟨θ₁ ∘ θ₂, E, cl, Q, hsub, fun j hj => ?_, fun j hj α => (hcl j hj α).comp hθ₂.tendsto_atTop,
      fun q hq => ?_, hQ3⟩
    · refine ((hb' j hj).1.comp hθ₂.tendsto_atTop).congr fun n => ?_
      exact norm_coeffVec (hp _ _)
    · simpa using hQ2 q hq
  · -- the approximating polynomials are unbounded
    exfalso
    obtain ⟨Q, hQ1, -, hQ3⟩ := key (fun n => ((‖x (θ₂ n) ()‖⁻¹ : ℝ) : ℂ)) x' 0
      (locallyIntegrable_zero.locallyIntegrableOn Ω) (hx'.congr fun n => (Complex.coe_smul _ _).symm)
      fun φ => by
        have h3 : Tendsto (fun n => ((‖x (θ₂ n) ()‖⁻¹ : ℝ) : ℂ)) atTop (𝓝 ((0 : ℝ) : ℂ)) :=
          (Complex.continuous_ofReal.tendsto _).comp (tendsto_inv_atTop_zero.comp hx1)
        have h4 := h3.mul ((h φ).comp hsub.tendsto_atTop)
        rw [Complex.ofReal_zero, zero_mul] at h4
        simp only [Pi.zero_apply, zero_mul, integral_zero]
        exact h4
    have h4 : Set.EqOn (0 : (Fin d → ℝ) → ℂ) (fun y => expSum 𝒬 Q id (toC y)) Ω :=
      Measure.eqOn_open_of_ae_eq hQ3 hΩ continuousOn_const (continuous_expSum_toC 𝒬 Q id).continuousOn
    have h5 := eq_zero_of_expSum_eq_zero (S := 𝒬) (Q := Q) (q := id) (Set.injOn_id _) (fun q hq => by
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hq
      exact hcl0 j (Finset.mem_compl.1 hj)) hΩ hne fun y hy => (h4 hy).symm
    have h6 : x' = 0 := by
      ext1 q
      exact ofVec_eq_zero ((hQ1 q).symm.trans (h5 q q.2))
    rw [h6, norm_zero] at hx'1
    exact zero_ne_one hx'1

end GaussianLimits
