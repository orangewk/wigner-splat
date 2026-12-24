import GaussianClosure.Analytic
import GaussianClosure.Sums

/-!
# Sums of `k` Gaussians in `L²(ℝ)`

A nonzero element of `L²(ℝ)` that vanishes on a set of positive measure is not a limit of sums of `k`
Gaussians, for any `k`; so the number of Gaussians needed for accuracy `ε` tends to infinity as `ε → 0+`.
-/

open MeasureTheory Filter Topology Set Function Polynomial
open scoped ContDiff ENNReal

noncomputable section

namespace GaussianClosure

/-- `L²(ℝ)` with complex values. -/
abbrev L2 := Lp ℂ 2 (volume : Measure ℝ)

/-- The Gaussians `x ↦ exp (a x² + b x)` on `ℝ` with complex `a`, `b` and `Re a < 0`. -/
def gaussians : Set (ℝ → ℂ) :=
  {φ | ∃ a b : ℂ, a.re < 0 ∧ φ = fun x : ℝ => Complex.exp (a * (x : ℂ) ^ 2 + b * (x : ℂ))}

lemma gaussians_nonempty : gaussians.Nonempty := ⟨_, -1, 0, by simp, rfl⟩

/-- The pairing with a test function is continuous on `L²`. -/
lemma tendsto_integral_mul {g : ℕ → L2} {ψ : L2} (h : Tendsto g atTop (𝓝 ψ)) {φ : ℝ → ℂ}
    (h1 : ContDiff ℝ ∞ φ) (h2 : HasCompactSupport φ) :
    Tendsto (fun n => ∫ x, g n x * φ x) atTop (𝓝 (∫ x, ψ x * φ x)) := by
  have hm : MemLp (fun x => (starRingEnd ℂ) (φ x)) 2 (volume : Measure ℝ) :=
    (Complex.continuous_conj.comp h1.continuous).memLp_of_hasCompactSupport
      (h2.comp_left (map_zero _))
  have key : ∀ q : L2, inner ℂ hm.toLp q = ∫ x, q x * φ x := by
    intro q
    rw [L2.inner_def]
    refine integral_congr_ae ?_
    filter_upwards [hm.coeFn_toLp] with x hx
    rw [hx]
    simp [RCLike.inner_apply]
  simp only [← key]
  exact tendsto_const_nhds.inner h

/-- A nonzero `ψ ∈ L²(ℝ)` that vanishes a.e. on a set of positive measure is not a limit of sums of `k`
Gaussians. -/
theorem notMem_closure_gaussianSums {ψ : L2} (hψ : ψ ≠ 0) {Z : Set ℝ} (hZ : volume Z ≠ 0)
    (h : ∀ᵐ x, x ∈ Z → ψ x = 0) (k : ℕ) : ψ ∉ closure (dictSums gaussians k) := by
  intro hcl
  obtain ⟨g, hg, hlim⟩ := mem_closure_iff_seq_limit.1 hcl
  choose φ c hφ hgae using hg
  choose a b _ hab using hφ
  let p : ℕ → Fin k → ℂ[X] := fun n j => C (a n j) * X ^ 2 + C (b n j) * X
  let P : ℕ → Fin k → ℂ[X] := fun n j => C (c n j)
  have hgF : ∀ n, g n =ᵐ[volume] expSum (P n) (p n) := by
    intro n
    filter_upwards [hgae n] with x hx
    rw [hx]
    simp [expSum, P, p, hab]
  have hp : ∀ n j, (p n j).natDegree ≤ 2 := by
    intro n j
    refine (natDegree_add_le _ _).trans (max_le (natDegree_C_mul_X_pow_le _ _) ?_)
    exact (natDegree_C_mul_le _ _).trans (natDegree_X_le.trans one_le_two)
  have hP : ∀ n j, (P n j).natDegree ≤ 0 := fun n j => (natDegree_C _).le
  have hloc : LocallyIntegrableOn (ψ : ℝ → ℂ) univ :=
    ((Lp.memLp ψ).locallyIntegrable (by norm_num)).locallyIntegrableOn univ
  have hz := ae_eq_zero_of_tendsto_expSum_of_measure_ne_zero isOpen_univ ordConnected_univ
    (subset_univ Z) hZ p P hp hP hloc (fun χ h1 h2 _ => by
      refine (tendsto_integral_mul hlim h1 h2).congr fun n => ?_
      refine integral_congr_ae ?_
      filter_upwards [hgF n] with x hx
      rw [hx]) h
  apply hψ
  rw [Lp.eq_zero_iff_ae_eq_zero]
  filter_upwards [hz] with x hx
  exact hx (mem_univ x)

/-- **Divergence of the number of Gaussians.** -/
theorem tendsto_approxCost_gaussians {ψ : L2} (hψ : ψ ≠ 0) {Z : Set ℝ} (hZ : volume Z ≠ 0)
    (h : ∀ᵐ x, x ∈ Z → ψ x = 0) :
    Tendsto (approxCost (dictSums gaussians) ψ) (𝓝[>] 0) (𝓝 ⊤) :=
  tendsto_approxCost (dictSums_mono gaussians_nonempty) (notMem_closure_gaussianSums hψ hZ h)

/-- **Divergence of the number of Gaussians, defined by the fidelity.** -/
theorem tendsto_fidelityCost_gaussians {ψ : L2} (hψ : ‖ψ‖ = 1) {Z : Set ℝ} (hZ : volume Z ≠ 0)
    (h : ∀ᵐ x, x ∈ Z → ψ x = 0) :
    Tendsto (fidelityCost (dictSums gaussians) ψ) (𝓝[>] 0) (𝓝 ⊤) :=
  tendsto_fidelityCost (dictSums_mono gaussians_nonempty) (fun _ z _ hg => smul_mem_dictSums z hg) hψ
    (notMem_closure_gaussianSums (fun h0 => by simp [h0] at hψ) hZ h)

/-- **States supported in a half-line.**  If a unit vector `ψ ∈ L²(ℝ)` vanishes a.e. on `(-∞, 0)`, then
the number of Gaussians needed for fidelity `1 - ε` tends to infinity as `ε → 0+`. -/
theorem tendsto_fidelityCost_gaussians_of_halfLine {ψ : L2} (hψ : ‖ψ‖ = 1)
    (h : ∀ᵐ x : ℝ, x < 0 → ψ x = 0) :
    Tendsto (fidelityCost (dictSums gaussians) ψ) (𝓝[>] 0) (𝓝 ⊤) :=
  tendsto_fidelityCost_gaussians hψ (Z := Iio 0) (by simp) h

end GaussianClosure
