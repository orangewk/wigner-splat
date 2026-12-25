module

public import GaussianLimits.MainGaussian
public import GaussianLimits.Sobolev
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-!
# Weak limits of sums of `k` Gaussians in `L²(ℝ^d)`

This file defines the set `G_k(𝒜)` of all sums of `k` multiples of elements of a set `𝒜` of Gaussians, and restates
`limit_of_gaussian_sums` for sequences in `G_k(𝒜)`, considered as elements of the Hilbert space `L²(ℝ^d)`.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix
open scoped ContDiff SchwartzMap ENNReal

namespace GaussianLimits

variable {d : ℕ}

/-- The set of all Gaussians on `ℝ^d`: all functions `x ↦ exp (½ xᵀ A x + bᵀ x)`, where `A` is a complex symmetric matrix
with a negative definite real part. -/
def gaussians (d : ℕ) : Set (Rd d → ℂ) :=
  {g | ∃ (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ), IsGaussianMatrix A ∧ ∀ x : Rd d, g x = gaussian A b x.ofLp}

/-- The set `G_k(𝒜) ⊆ L²(ℝ^d)` of all sums `∑ j, c j * g j` with `k` terms, `c j ∈ ℂ` and `g j ∈ 𝒜`. -/
def gaussianSums (𝒜 : Set (Rd d → ℂ)) (k : ℕ) : Set (L2 d) :=
  {F | ∃ (c : Fin k → ℂ) (g : Fin k → Rd d → ℂ), (∀ j, g j ∈ 𝒜) ∧ ∀ᵐ x, F x = ∑ j, c j * g j x}

/-- Composition with the identity map from `ℝ^d` with the Euclidean norm to `ℝ^d` with the maximum norm. -/
noncomputable def toEuclidean (d : ℕ) : 𝓢(Fin d → ℝ, ℂ) →L[ℂ] 𝓢(Rd d, ℂ) :=
  SchwartzMap.compCLMOfContinuousLinearEquiv ℂ (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin d => ℝ)

lemma toEuclidean_apply (φ : 𝓢(Fin d → ℝ, ℂ)) (x : Rd d) : toEuclidean d φ x = φ x.ofLp := rfl

lemma ae_ofLp {p : (Fin d → ℝ) → Prop} (h : ∀ᵐ y, p y) : ∀ᵐ x : Rd d, p x.ofLp :=
  (PiLp.volume_preserving_ofLp (Fin d)).quasiMeasurePreserving.ae h

/-- The main theorem on Gaussians for sequences in `G_k(𝒜)` that converge weakly in the Hilbert space `L²(ℝ^d)`. -/
theorem limit_of_gaussianSums {𝒜 : Set (Rd d → ℂ)} (h𝒜 : 𝒜 ⊆ gaussians d) {k : ℕ} {u : ℕ → L2 d}
    (hu : ∀ n, u n ∈ gaussianSums 𝒜 k) {f : L2 d}
    (hlim : ∀ h : L2 d, Tendsto (fun n => inner ℂ h (u n)) atTop (𝓝 (inner ℂ h f))) :
    (∃ (r : ℕ) (P : Fin r → MvPolynomial (Fin d) ℂ) (g : Fin r → Rd d → ℂ), (∀ i, g i ∈ gaussians d) ∧
      ∀ᵐ x : Rd d, f x = ∑ i, eval (toC x.ofLp) (P i) * g i x) ∧
    ∃ (φ : ℕ → 𝓢(Rd d, ℂ)) (φ' : 𝓢(Rd d, ℂ)), (∀ n, (φ n).toLp 2 volume ∈ gaussianSums 𝒜 k) ∧
      φ'.toLp 2 volume = f ∧ Tendsto φ atTop (𝓝 φ') := by
  classical
  choose c g hg hF using hu
  choose A b hA hgA using fun n j => h𝒜 (hg n j)
  have hmp := PiLp.volume_preserving_ofLp (Fin d)
  have hmp' := PiLp.volume_preserving_toLp (Fin d)
  have hf₀ : MemLp (fun y : Fin d → ℝ => f (WithLp.toLp 2 y)) 2 volume := (Lp.memLp f).comp_measurePreserving hmp'
  have key : ∀ (F : L2 d) (h : (Fin d → ℝ) → ℂ) (hh : MemLp (fun x : Rd d => (starRingEnd ℂ) (h x.ofLp)) 2 volume),
      inner ℂ (hh.toLp _) F = ∫ y : Fin d → ℝ, F (WithLp.toLp 2 y) * h y := by
    intro F h hh
    rw [L2.inner_def, ← hmp.integral_comp (MeasurableEquiv.toLp 2 (Fin d → ℝ)).symm.measurableEmbedding]
    refine integral_congr_ae ?_
    filter_upwards [hh.coeFn_toLp] with x hx
    rw [hx, RCLike.inner_apply]
    simp
  obtain ⟨⟨r, A', b', P, μ, hA', -, -, -, hfP, -, -⟩, θ, J, F, F', hθ, hFx, hF', hFF'⟩ :=
    limit_of_gaussian_sums c A b hA (fun y => f (WithLp.toLp 2 y)) hf₀ fun h hh => by
      have hh' : MemLp (fun x : Rd d => (starRingEnd ℂ) (h x.ofLp)) 2 volume := (hh.comp_measurePreserving hmp).star
      have h1 := hlim (hh'.toLp _)
      rw [key f h hh'] at h1
      refine h1.congr fun n => ?_
      rw [key (u n) h hh']
      refine integral_congr_ae ?_
      filter_upwards [hmp'.quasiMeasurePreserving.ae (hF n)] with y hy
      rw [hy]
      congr 1
      exact Finset.sum_congr rfl fun j _ => by rw [hgA]
  refine ⟨⟨r, P, fun i x => gaussian (A' i) (b' i) x.ofLp, fun i => ⟨A' i, b' i, hA' i, fun _ => rfl⟩, ?_⟩,
    fun n => toEuclidean d (F n), toEuclidean d F', fun n => ?_, ?_, ((toEuclidean d).continuous.tendsto F').comp hFF'⟩
  · filter_upwards [ae_ofLp hfP] with x hx
    exact hx
  · refine ⟨fun j => if j ∈ J then c (θ n) j else 0, g (θ n), hg (θ n), ?_⟩
    filter_upwards [(toEuclidean d (F n)).coeFn_toLp 2 volume] with x hx
    rw [hx, toEuclidean_apply, hFx]
    simp only [ite_mul, zero_mul, Finset.sum_ite_mem, Finset.univ_inter]
    exact Finset.sum_congr rfl fun j _ => by rw [hgA]
  · refine Lp.ext ?_
    filter_upwards [(toEuclidean d F').coeFn_toLp 2 volume, ae_ofLp hF'] with x hx hx'
    rw [hx, toEuclidean_apply, hx']

end GaussianLimits
