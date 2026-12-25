module

public import Mathlib.Analysis.Distribution.Sobolev

/-!
# Closures in Sobolev spaces

Mathlib defines the Sobolev space `H^σ(ℝ^d)` as a set of tempered distributions (`TemperedDistribution.MemSobolev`), but
not its norm.  This file defines the closure of a set in `H^σ(ℝ^d)` and compares it with the closure in `L²(ℝ^d)`.
-/

@[expose] public section

open MeasureTheory Filter Topology TemperedDistribution FourierTransform
open scoped SchwartzMap ENNReal

namespace GaussianLimits

variable {d : ℕ}

/-- The space `ℝ^d` with the Euclidean norm. -/
abbrev Rd (d : ℕ) : Type := EuclideanSpace ℝ (Fin d)

/-- The space `L²(ℝ^d)` of complex functions. -/
abbrev L2 (d : ℕ) : Type := Lp ℂ 2 (volume : Measure (Rd d))

/-- The closure of a set `G ⊆ L²(ℝ^d)` in the Sobolev space `H^σ(ℝ^d)`: the set of all `f ∈ H^σ(ℝ^d)` such that for
every `ε > 0` there is `F ∈ G` with `‖f - F‖_{H^σ} < ε`.  The norm of `u` in `H^σ(ℝ^d)` is the norm in `L²(ℝ^d)` of the
function that represents `besselPotential σ u`, the tempered distribution with the Fourier transform `(1 + |ξ|²)^(σ/2) û`.
Elements of `G` that do not belong to `H^σ(ℝ^d)` play no role, so in general this is the closure of `G ∩ H^σ(ℝ^d)`. -/
def sobolevClosure (σ : ℝ) (G : Set (L2 d)) : Set 𝓢'(Rd d, ℂ) :=
  {f | MemSobolev σ 2 f ∧ ∀ ε > 0, ∃ F ∈ G, ∃ v : L2 d,
    besselPotential (Rd d) ℂ σ (f - (F : 𝓢'(Rd d, ℂ))) = (v : 𝓢'(Rd d, ℂ)) ∧ ‖v‖ < ε}

/-- For `σ ≥ 0` the norm of `H^σ(ℝ^d)` is at least the norm of `L²(ℝ^d)`. -/
theorem exists_norm_le_of_besselPotential_eq {σ : ℝ} (hσ : 0 ≤ σ) {u : 𝓢'(Rd d, ℂ)} {v : L2 d}
    (h : besselPotential (Rd d) ℂ σ u = (v : 𝓢'(Rd d, ℂ))) :
    ∃ w : L2 d, u = (w : 𝓢'(Rd d, ℂ)) ∧ ‖w‖ ≤ ‖v‖ := by
  set g : Rd d → ℂ := fun x => ((1 + ‖x‖ ^ 2) ^ (-σ / 2) : ℝ) with hg
  have hg1 : g.HasTemperateGrowth := by fun_prop
  have hb : ∀ x, ‖g x‖ ≤ 1 := by
    intro x
    rw [hg, Complex.norm_real, Real.norm_eq_abs, abs_eq_self.mpr (by positivity)]
    exact Real.rpow_le_one_of_one_le_of_nonpos (by simp) (by linarith)
  have hgm : AEStronglyMeasurable g (volume : Measure (Rd d)) := hg1.1.continuous.aestronglyMeasurable
  have hg2 : MemLp g ∞ (volume : Measure (Rd d)) := memLp_top_of_bound hgm 1 (ae_of_all _ hb)
  refine ⟨𝓕⁻ (hg2.toLp g • 𝓕 v : L2 d), ?_, ?_⟩
  · have h1 : u = besselPotential (Rd d) ℂ (-σ) (v : 𝓢'(Rd d, ℂ)) :=
      ((besselPotential_neg_apply_eq_iff σ _ _).2 h).symm
    rw [h1, besselPotential, fourierMultiplierCLM_apply, Lp.fourier_toTemperedDistribution_eq,
      ← Lp.toTemperedDistribution_smul_eq (p := ∞) (q := 2) (r := 2) hg1 hg2, Lp.fourierInv_toTemperedDistribution_eq]
  · have h2 : ‖hg2.toLp g‖ ≤ 1 := by
      rw [Lp.norm_toLp, eLpNorm_exponent_top hgm]
      exact ENNReal.toReal_le_of_le_ofReal zero_le_one (eLpNormEssSup_le_of_ae_bound (ae_of_all _ hb))
    calc ‖𝓕⁻ (hg2.toLp g • 𝓕 v : L2 d)‖ = ‖(hg2.toLp g • 𝓕 v : L2 d)‖ :=
          (Lp.fourierTransformₗᵢ (Rd d) ℂ).symm.norm_map _
      _ ≤ ‖hg2.toLp g‖ * ‖𝓕 v‖ := Lp.norm_smul_le _ _
      _ ≤ 1 * ‖v‖ := by
          rw [Lp.norm_fourier_eq]
          gcongr
      _ = ‖v‖ := one_mul _

/-- Convergence in the Schwartz space implies convergence in `H^σ(ℝ^d)`. -/
theorem exists_besselPotential_tendsto (σ : ℝ) {φ : ℕ → 𝓢(Rd d, ℂ)} {φ' : 𝓢(Rd d, ℂ)}
    (h : Tendsto φ atTop (𝓝 φ')) :
    ∃ v : ℕ → L2 d, (∀ n, besselPotential (Rd d) ℂ σ ((φ' : 𝓢'(Rd d, ℂ)) - (φ n : 𝓢'(Rd d, ℂ))) =
      (v n : 𝓢'(Rd d, ℂ))) ∧ Tendsto (fun n => ‖v n‖) atTop (𝓝 0) := by
  let T : 𝓢(Rd d, ℂ) →L[ℂ] 𝓢(Rd d, ℂ) :=
    SchwartzMap.fourierMultiplierCLM ℂ (fun x : Rd d => (((1 + ‖x‖ ^ 2) ^ (σ / 2) : ℝ) : ℂ))
  have hT : ∀ f : 𝓢(Rd d, ℂ), besselPotential (Rd d) ℂ σ (f : 𝓢'(Rd d, ℂ)) =
      (((T f).toLp 2 : L2 d) : 𝓢'(Rd d, ℂ)) := by
    intro f
    rw [besselPotential, Lp.toTemperedDistribution_toLp_eq,
      fourierMultiplierCLM_toTemperedDistributionCLM_eq (by fun_prop)]
  refine ⟨fun n => (T (φ' - φ n)).toLp 2, fun n => ?_, ?_⟩
  · rw [← hT, (SchwartzMap.toTemperedDistributionCLM (Rd d) ℂ volume).map_sub]
  · have h1 : Tendsto (fun n => φ' - φ n) atTop (𝓝 0) := by
      simpa using (tendsto_const_nhds (x := φ')).sub h
    have h2 : Tendsto (fun n => SchwartzMap.toLpCLM ℂ ℂ 2 (volume : Measure (Rd d)) (T (φ' - φ n))) atTop (𝓝 0) := by
      have h3 := ((SchwartzMap.toLpCLM ℂ ℂ 2 (volume : Measure (Rd d))).comp T).continuous.tendsto 0
      rw [map_zero] at h3
      exact h3.comp h1
    simpa only [norm_zero, SchwartzMap.toLpCLM_apply] using h2.norm

/-- If every element of the closure of `G` in `L²(ℝ^d)` is a limit of elements of `G` in the Schwartz space, then this
closure is also the closure of `G` in `H^σ(ℝ^d)` for every `σ ≥ 0`. -/
theorem sobolevClosure_eq {σ : ℝ} (hσ : 0 ≤ σ) {G : Set (L2 d)}
    (hG : ∀ f ∈ closure G, ∃ (φ : ℕ → 𝓢(Rd d, ℂ)) (φ' : 𝓢(Rd d, ℂ)),
      (∀ n, (φ n).toLp 2 volume ∈ G) ∧ φ'.toLp 2 volume = f ∧ Tendsto φ atTop (𝓝 φ')) :
    sobolevClosure σ G = (fun f : L2 d => (f : 𝓢'(Rd d, ℂ))) '' closure G := by
  ext f
  constructor
  · rintro ⟨⟨v₀, hv₀⟩, hf⟩
    obtain ⟨w, rfl, -⟩ := exists_norm_le_of_besselPotential_eq hσ hv₀
    refine ⟨w, Metric.mem_closure_iff.2 fun ε hε => ?_, rfl⟩
    obtain ⟨F, hF, v, hv, hvε⟩ := hf ε hε
    obtain ⟨w', hw', hw'v⟩ := exists_norm_le_of_besselPotential_eq hσ hv
    have h1 : w - F = w' := by
      have h2 : w - F - w' ∈ (Lp.toTemperedDistributionCLM ℂ (volume : Measure (Rd d)) 2).ker := by
        rw [LinearMap.mem_ker]
        simp only [ContinuousLinearMap.coe_coe, map_sub, Lp.toTemperedDistributionCLM_apply]
        rw [hw', sub_self]
      rw [Lp.ker_toTemperedDistributionCLM_eq_bot, Submodule.mem_bot] at h2
      exact sub_eq_zero.1 h2
    exact ⟨F, hF, by rw [dist_eq_norm, h1]; exact hw'v.trans_lt hvε⟩
  · rintro ⟨f, hf, rfl⟩
    obtain ⟨φ, φ', hφ, rfl, hlim⟩ := hG f hf
    refine ⟨?_, fun ε hε => ?_⟩
    · simp only [Lp.toTemperedDistribution_toLp_eq]
      exact φ'.memSobolev
    · obtain ⟨v, hv, hv0⟩ := exists_besselPotential_tendsto σ hlim
      obtain ⟨n, hn⟩ := (hv0.eventually (gt_mem_nhds hε)).exists
      refine ⟨_, hφ n, v n, ?_, hn⟩
      simp only [Lp.toTemperedDistribution_toLp_eq]
      exact hv n

end GaussianLimits
