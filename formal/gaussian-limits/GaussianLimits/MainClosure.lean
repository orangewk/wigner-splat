module

public import GaussianLimits.Closure
public import Mathlib.Analysis.InnerProductSpace.Dual
public import Mathlib.Analysis.Normed.Module.WeakDual
public import Mathlib.MeasureTheory.Measure.SeparableMeasure

/-!
# The closure of the set of sums of `k` Gaussians

This file contains the corollary on the closure of `G_k(𝒜)` in `L²(ℝ^d)`: it is weakly sequentially closed, it is also the
closure in every Sobolev space `H^σ(ℝ^d)` with `σ ≥ 0`, and it contains a best approximation to every function in
`L²(ℝ^d)`.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix
open scoped ContDiff SchwartzMap ENNReal

namespace GaussianLimits

variable {d : ℕ}

/-- A sequence in the closure of a set that converges weakly can be replaced by a sequence in the set. -/
lemma exists_seq_tendsto_inner {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] {G : Set H} {u : ℕ → H}
    (hu : ∀ n, u n ∈ closure G) {f : H}
    (hlim : ∀ h : H, Tendsto (fun n => inner ℂ h (u n)) atTop (𝓝 (inner ℂ h f))) :
    ∃ v : ℕ → H, (∀ n, v n ∈ G) ∧ ∀ h : H, Tendsto (fun n => inner ℂ h (v n)) atTop (𝓝 (inner ℂ h f)) := by
  choose v hv huv using fun n : ℕ => Metric.mem_closure_iff.1 (hu n) (1 / ((n : ℝ) + 1)) (by positivity)
  refine ⟨v, hv, fun h => ?_⟩
  have h1 : Tendsto (fun n => inner ℂ h (u n - v n)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (a := fun n : ℕ => ‖h‖ * (1 / ((n : ℝ) + 1))) (fun n => ?_)
      (by simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul ‖h‖)
    refine (norm_inner_le_norm _ _).trans ?_
    gcongr
    rw [← dist_eq_norm]
    exact (huv n).le
  have h2 := (hlim h).sub h1
  rw [sub_zero] at h2
  refine h2.congr fun n => ?_
  rw [inner_sub_right, sub_sub_cancel]

/-- Bounded sequences in a separable Hilbert space have weakly convergent subsequences. -/
lemma exists_subseq_tendsto_inner {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [TopologicalSpace.SeparableSpace H] {u : ℕ → H} {R : ℝ} (hu : ∀ n, ‖u n‖ ≤ R) :
    ∃ (g : H) (θ : ℕ → ℕ), StrictMono θ ∧ ∀ h : H, Tendsto (fun n => inner ℂ h (u (θ n))) atTop (𝓝 (inner ℂ h g)) := by
  obtain ⟨ℓ, -, θ, hθ, hℓ⟩ := WeakDual.isSeqCompact_closedBall ℂ H (0 : StrongDual ℂ H) R
    (x := fun n => StrongDual.toWeakDual (InnerProductSpace.toDual ℂ H (u n))) (fun n => by
      change InnerProductSpace.toDual ℂ H (u n) ∈ Metric.closedBall 0 R
      rw [mem_closedBall_zero_iff, LinearIsometryEquiv.norm_map]
      exact hu n)
  refine ⟨(InnerProductSpace.toDual ℂ H).symm (WeakDual.toStrongDual ℓ), θ, hθ, fun h => ?_⟩
  have h1 : Tendsto (fun n => inner ℂ (u (θ n)) h) atTop (𝓝 (ℓ h)) := ((WeakDual.eval_continuous h).tendsto ℓ).comp hℓ
  have h2 : inner ℂ ((InnerProductSpace.toDual ℂ H).symm (WeakDual.toStrongDual ℓ)) h = ℓ h :=
    InnerProductSpace.toDual_symm_apply
  rw [← h2] at h1
  have h3 := (Complex.continuous_conj.tendsto _).comp h1
  simpa only [Function.comp_def, inner_conj_symm] using h3

/-- The norm is lower semicontinuous for weak convergence. -/
lemma norm_sub_le_of_tendsto_inner {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] {u : ℕ → H} {h g : H}
    {δ : ℝ} (hlim : ∀ w : H, Tendsto (fun n => inner ℂ w (u n)) atTop (𝓝 (inner ℂ w g)))
    (hδ : Tendsto (fun n => ‖h - u n‖) atTop (𝓝 δ)) : ‖h - g‖ ≤ δ := by
  have h1 : Tendsto (fun n => ‖inner ℂ (h - g) (h - u n)‖) atTop (𝓝 ‖inner ℂ (h - g) (h - g)‖) := by
    refine Tendsto.norm ?_
    simp only [inner_sub_right _ h]
    exact tendsto_const_nhds.sub (hlim _)
  have h2 := le_of_tendsto_of_tendsto' h1 (hδ.const_mul ‖h - g‖) fun n => norm_inner_le_norm _ _
  rw [inner_self_eq_norm_sq_to_K, norm_pow, RCLike.norm_ofReal, abs_norm] at h2
  by_contra h3
  push Not at h3
  have h4 : 0 ≤ δ := ge_of_tendsto' hδ fun n => norm_nonneg _
  nlinarith [mul_lt_mul_of_pos_left h3 (h4.trans_lt h3)]

lemma gaussianSums_nonempty {𝒜 : Set (Rd d → ℂ)} (hne : 𝒜.Nonempty) (k : ℕ) : (gaussianSums 𝒜 k).Nonempty := by
  obtain ⟨g, hg⟩ := hne
  exact ⟨0, fun _ => 0, fun _ => g, fun _ => hg, by
    filter_upwards [Lp.coeFn_zero ℂ 2 (volume : Measure (Rd d))] with x hx
    rw [hx]
    simp⟩

/-- Every element of the closure of `G_k(𝒜)` is a limit of elements of `G_k(𝒜)` in the Schwartz space. -/
theorem exists_schwartz_of_mem_closure {𝒜 : Set (Rd d → ℂ)} (h𝒜 : 𝒜 ⊆ gaussians d) {k : ℕ} {f : L2 d}
    (hf : f ∈ closure (gaussianSums 𝒜 k)) :
    ∃ (φ : ℕ → 𝓢(Rd d, ℂ)) (φ' : 𝓢(Rd d, ℂ)), (∀ n, (φ n).toLp 2 volume ∈ gaussianSums 𝒜 k) ∧
      φ'.toLp 2 volume = f ∧ Tendsto φ atTop (𝓝 φ') := by
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hf
  exact (limit_of_gaussianSums h𝒜 hu fun h => tendsto_const_nhds.inner hlim).2

/-- **The closure of the set of sums of `k` Gaussians.**

Let `𝒜` be a nonempty set of Gaussians on `ℝ^d`, and let `G_k(𝒜) = gaussianSums 𝒜 k`.  The closures below are taken in the
norm of `L²(ℝ^d)`.

* (a) The closure of `G_k(𝒜)` is weakly sequentially closed.  Its elements are Schwartz functions.  For every `σ ≥ 0` it is
  also the closure of `G_k(𝒜)` in the Sobolev space `H^σ(ℝ^d)`.
* (b) For every `h ∈ L²(ℝ^d)` the closure contains an element `g` such that `‖h - g‖` is the infimum of `‖h - F‖` over all
  `F ∈ G_k(𝒜)`. -/
theorem closure_of_gaussian_sums {d : ℕ} {𝒜 : Set (Rd d → ℂ)} (h𝒜 : 𝒜 ⊆ gaussians d) (hne : 𝒜.Nonempty) (k : ℕ) :
    -- (a)
    ((∀ (u : ℕ → L2 d) (f : L2 d), (∀ n, u n ∈ closure (gaussianSums 𝒜 k)) →
        (∀ h : L2 d, Tendsto (fun n => inner ℂ h (u n)) atTop (𝓝 (inner ℂ h f))) → f ∈ closure (gaussianSums 𝒜 k)) ∧
      (∀ f ∈ closure (gaussianSums 𝒜 k), ∃ φ : 𝓢(Rd d, ℂ), ∀ᵐ x, f x = φ x) ∧
      ∀ σ : ℝ, 0 ≤ σ → sobolevClosure σ (gaussianSums 𝒜 k) =
        (fun f : L2 d => (f : 𝓢'(Rd d, ℂ))) '' closure (gaussianSums 𝒜 k)) ∧
    -- (b)
    ∀ h : L2 d, ∃ g ∈ closure (gaussianSums 𝒜 k), ‖h - g‖ = ⨅ F : gaussianSums 𝒜 k, ‖h - F‖ := by
  have hweak : ∀ (u : ℕ → L2 d) (f : L2 d), (∀ n, u n ∈ closure (gaussianSums 𝒜 k)) →
      (∀ h : L2 d, Tendsto (fun n => inner ℂ h (u n)) atTop (𝓝 (inner ℂ h f))) → f ∈ closure (gaussianSums 𝒜 k) := by
    intro u f hu hlim
    obtain ⟨v, hv, hvlim⟩ := exists_seq_tendsto_inner hu hlim
    obtain ⟨-, φ, φ', hφ, rfl, hφlim⟩ := limit_of_gaussianSums h𝒜 hv hvlim
    exact mem_closure_of_tendsto (((SchwartzMap.toLpCLM ℂ ℂ 2 (volume : Measure (Rd d))).continuous.tendsto φ').comp hφlim)
      (Eventually.of_forall hφ)
  refine ⟨⟨hweak, fun f hf => ?_, fun σ hσ => sobolevClosure_eq hσ fun f hf => exists_schwartz_of_mem_closure h𝒜 hf⟩,
    fun h => ?_⟩
  · obtain ⟨-, φ', -, rfl, -⟩ := exists_schwartz_of_mem_closure h𝒜 hf
    exact ⟨φ', φ'.coeFn_toLp 2 volume⟩
  · have : Nonempty (gaussianSums 𝒜 k) := (gaussianSums_nonempty hne k).to_subtype
    have hbdd : BddBelow (Set.range fun F : gaussianSums 𝒜 k => ‖h - F‖) := ⟨0, by rintro _ ⟨F, rfl⟩; exact norm_nonneg _⟩
    set δ : ℝ := ⨅ F : gaussianSums 𝒜 k, ‖h - F‖ with hδ
    -- a minimizing sequence
    have h1 : ∀ n : ℕ, ∃ F : gaussianSums 𝒜 k, ‖h - F‖ < δ + 1 / ((n : ℝ) + 1) := fun n =>
      exists_lt_of_ciInf_lt (lt_add_of_pos_right _ (by positivity))
    choose F hF using h1
    have h2 : Tendsto (fun n => ‖h - F n‖) atTop (𝓝 δ) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (by simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_add δ) (fun n => ciInf_le hbdd (F n))
        fun n => (hF n).le
    have h3 : ∀ n, ‖(F n : L2 d)‖ ≤ ‖h‖ + (δ + 1) := by
      intro n
      have h4 : 1 / ((n : ℝ) + 1) ≤ 1 := by
        rw [div_le_one (by positivity)]
        linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      calc ‖(F n : L2 d)‖ = ‖h - (h - F n)‖ := by rw [sub_sub_cancel]
        _ ≤ ‖h‖ + ‖h - F n‖ := norm_sub_le _ _
        _ ≤ ‖h‖ + (δ + 1) := by linarith [hF n]
    have : Fact ((2 : ℝ≥0∞) ≠ ⊤) := ⟨ENNReal.ofNat_ne_top⟩
    obtain ⟨g, θ, hθ, hg⟩ := exists_subseq_tendsto_inner h3
    have hgmem : g ∈ closure (gaussianSums 𝒜 k) := hweak _ g (fun n => subset_closure (F (θ n)).2) hg
    refine ⟨g, hgmem, le_antisymm (norm_sub_le_of_tendsto_inner hg (h2.comp hθ.tendsto_atTop)) ?_⟩
    obtain ⟨w, hw, hwlim⟩ := mem_closure_iff_seq_limit.1 hgmem
    exact ge_of_tendsto' (tendsto_const_nhds.sub hwlim).norm fun n => ciInf_le hbdd ⟨w n, hw n⟩

end GaussianLimits
