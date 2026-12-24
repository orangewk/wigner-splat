import Mathlib

/-!
# Sums of `k` elements of a dictionary, and the number of terms needed for a given accuracy

`dictSums 𝒜 k` is the set of the elements of `L²` that are linear combinations of `k` functions of the
dictionary `𝒜`.  `approxCost` and `fidelityCost` are the least number of terms that reach accuracy `ε`,
measured by the distance and by the fidelity.  Both tend to infinity as `ε → 0+` when the target is in
none of the closures.
-/

open MeasureTheory Filter Topology Set
open scoped ComplexConjugate

noncomputable section

namespace GaussianClosure

/-! ### Dictionaries -/

variable {X : Type*} [MeasureSpace X]

/-- Elements of `L²(X)` of the form `∑ j, c j * a j` with `k` functions `a j` of the dictionary `𝒜` and
complex coefficients `c j` (a coefficient may be zero, so these are the sums of *at most* `k` terms). -/
def dictSums (𝒜 : Set (X → ℂ)) (k : ℕ) : Set (Lp ℂ 2 (volume : Measure X)) :=
  {g | ∃ (a : Fin k → X → ℂ) (c : Fin k → ℂ), (∀ j, a j ∈ 𝒜) ∧
    g =ᵐ[volume] fun x => ∑ j, c j * a j x}

/-- A sum of `k` terms is a sum of `l ≥ k` terms (pad with zero coefficients). -/
lemma dictSums_mono {𝒜 : Set (X → ℂ)} (h𝒜 : 𝒜.Nonempty) : Monotone (dictSums 𝒜) := by
  obtain ⟨a₀, ha₀⟩ := h𝒜
  rintro k l hkl g ⟨a, c, ha, hg⟩
  refine ⟨fun j => if h : (j : ℕ) < k then a ⟨j, h⟩ else a₀,
    fun j => if h : (j : ℕ) < k then c ⟨j, h⟩ else 0, fun j => ?_, ?_⟩
  · by_cases h : (j : ℕ) < k
    · simpa [h] using ha ⟨j, h⟩
    · simpa [h] using ha₀
  · filter_upwards [hg] with x hx
    rw [hx]
    let T : ℕ → ℂ := fun i => if h : i < k then c ⟨i, h⟩ * a ⟨i, h⟩ x else 0
    have e1 : ∑ j : Fin k, c j * a j x = ∑ i ∈ Finset.range k, T i := by
      rw [← Fin.sum_univ_eq_sum_range]
      exact Finset.sum_congr rfl fun j _ => by simp [T, j.2]
    have e2 : ∑ i ∈ Finset.range k, T i = ∑ i ∈ Finset.range l, T i := by
      refine Finset.sum_subset (Finset.range_mono hkl) fun i _ hi => ?_
      have : ¬ i < k := by simpa using hi
      simp [T, this]
    rw [e1, e2, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : (j : ℕ) < k <;> simp [T, h]

lemma smul_mem_dictSums {𝒜 : Set (X → ℂ)} {k : ℕ} (z : ℂ) {g : Lp ℂ 2 (volume : Measure X)}
    (hg : g ∈ dictSums 𝒜 k) : z • g ∈ dictSums 𝒜 k := by
  obtain ⟨a, c, ha, h⟩ := hg
  refine ⟨a, fun j => z * c j, ha, ?_⟩
  filter_upwards [Lp.coeFn_smul z g, h] with x h1 h2
  rw [h1, Pi.smul_apply, h2, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => (mul_assoc _ _ _).symm

/-! ### The number of terms -/

variable {E : Type*} [NormedAddCommGroup E]

/-- The least `k` such that some element of `G k` is within distance `ε` of `ψ` (`⊤` if there is none). -/
def approxCost (G : ℕ → Set E) (ψ : E) (ε : ℝ) : ℕ∞ :=
  ⨅ (k : ℕ) (_ : ∃ g ∈ G k, dist ψ g ≤ ε), (k : ℕ∞)

/-- The least `k` such that some unit vector `g ∈ G k` has fidelity `|⟨g, ψ⟩|² ≥ 1 - ε` with `ψ`
(`⊤` if there is none). -/
def fidelityCost [InnerProductSpace ℂ E] (G : ℕ → Set E) (ψ : E) (ε : ℝ) : ℕ∞ :=
  ⨅ (k : ℕ) (_ : ∃ g ∈ G k, ‖g‖ = 1 ∧ 1 - ε ≤ ‖inner ℂ g ψ‖ ^ 2), (k : ℕ∞)

lemma exists_pos_le_dist {S : Set E} {ψ : E} (h : ψ ∉ closure S) : ∃ δ > 0, ∀ g ∈ S, δ ≤ dist ψ g := by
  rw [Metric.mem_closure_iff] at h
  push Not at h
  exact h

lemma tendsto_iInf_top {q : ℕ → ℝ → Prop} (h : ∀ k, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ l ≤ k, ¬ q l ε) :
    Tendsto (fun ε => ⨅ (k : ℕ) (_ : q k ε), (k : ℕ∞)) (𝓝[>] 0) (𝓝 ⊤) := by
  rw [ENat.tendsto_nhds_top_iff_natCast_lt]
  intro k
  filter_upwards [h k] with ε hε
  have hle : ((k + 1 : ℕ) : ℕ∞) ≤ ⨅ (l : ℕ) (_ : q l ε), (l : ℕ∞) := by
    refine le_iInf₂ fun l hl => ?_
    by_contra hlt
    have h1 := not_le.1 hlt
    have h2 : l < k + 1 := by exact_mod_cast h1
    exact hε l (by omega) hl
  exact lt_of_lt_of_le (by exact_mod_cast Nat.lt_succ_self k) hle

/-- If `ψ` is in none of the closures of an increasing family `G k`, then the number of terms needed for
the distance `ε` tends to infinity as `ε → 0+`. -/
theorem tendsto_approxCost {G : ℕ → Set E} (hG : Monotone G) {ψ : E} (h : ∀ k, ψ ∉ closure (G k)) :
    Tendsto (approxCost G ψ) (𝓝[>] 0) (𝓝 ⊤) := by
  refine tendsto_iInf_top fun k => ?_
  obtain ⟨δ, hδ, hd⟩ := exists_pos_le_dist (h k)
  filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε l hl
  rintro ⟨g, hg, hgε⟩
  exact absurd (hd g (hG hl hg)) (not_le.2 (hgε.trans_lt hε.2))

/-- If two unit vectors have fidelity at least `1 - ε`, then one of them is within `√(2ε)` of a multiple
of the other by a phase. -/
lemma exists_phase [InnerProductSpace ℂ E] {g ψ : E} (hg : ‖g‖ = 1) (hψ : ‖ψ‖ = 1) {ε : ℝ} (hε : ε < 1)
    (hf : 1 - ε ≤ ‖inner ℂ g ψ‖ ^ 2) : ∃ w : ℂ, ‖ψ - w • g‖ ^ 2 ≤ 2 * ε := by
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z = inner ℂ g ψ := ⟨_, rfl⟩
  rw [← hz] at hf
  have hz1 : ‖z‖ ≤ 1 := by
    have h1 := norm_inner_le_norm (𝕜 := ℂ) g ψ
    rwa [hg, hψ, mul_one, ← hz] at h1
  have hsq : ‖z‖ ^ 2 ≤ ‖z‖ := pow_le_of_le_one (norm_nonneg z) hz1 two_ne_zero
  have hz0 : 0 < ‖z‖ := by linarith
  have hz' : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast hz0.ne'
  have hw1 : ‖z / (‖z‖ : ℂ)‖ = 1 := by
    rw [norm_div, Complex.norm_real, norm_norm, div_self hz0.ne']
  have hin : inner ℂ ((z / (‖z‖ : ℂ)) • g) ψ = (‖z‖ : ℂ) := by
    rw [inner_smul_left, ← hz, map_div₀, Complex.conj_ofReal, div_mul_eq_mul_div, Complex.conj_mul',
      div_eq_iff hz', sq]
  refine ⟨z / (‖z‖ : ℂ), ?_⟩
  have h1 := norm_sub_sq (𝕜 := ℂ) ((z / (‖z‖ : ℂ)) • g) ψ
  rw [hin, norm_smul, hw1, hg, hψ, RCLike.re_to_complex, Complex.ofReal_re] at h1
  rw [norm_sub_rev, h1]
  linarith

/-- The same for the number of terms defined by the fidelity, for a unit vector `ψ`. -/
theorem tendsto_fidelityCost [InnerProductSpace ℂ E] {G : ℕ → Set E} (hG : Monotone G)
    (hsmul : ∀ (k : ℕ) (z : ℂ) (g : E), g ∈ G k → z • g ∈ G k) {ψ : E} (hψ : ‖ψ‖ = 1)
    (h : ∀ k, ψ ∉ closure (G k)) : Tendsto (fidelityCost G ψ) (𝓝[>] 0) (𝓝 ⊤) := by
  refine tendsto_iInf_top fun k => ?_
  obtain ⟨δ, hδ, hd⟩ := exists_pos_le_dist (h k)
  have hpos : 0 < min 1 (δ ^ 2 / 2) := lt_min one_pos (half_pos (pow_pos hδ 2))
  filter_upwards [Ioo_mem_nhdsGT hpos] with ε hε l hl
  rintro ⟨g, hg, hg1, hf⟩
  obtain ⟨w, hw⟩ := exists_phase hg1 hψ (hε.2.trans_le (min_le_left _ _)) hf
  have hε2 : ε < δ ^ 2 / 2 := hε.2.trans_le (min_le_right _ _)
  have h3 := hd (w • g) (hG hl (hsmul l w g hg))
  rw [dist_eq_norm] at h3
  have h4 : δ ^ 2 ≤ ‖ψ - w • g‖ ^ 2 := pow_le_pow_left₀ hδ.le h3 2
  linarith

end GaussianClosure
