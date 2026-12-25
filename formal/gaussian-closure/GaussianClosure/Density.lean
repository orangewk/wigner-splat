import GaussianClosure.Gaussian
import GaussianClosure.Multi

/-!
# The number of Gaussians is finite

Every element of `L²(ℝ^d)` is a limit of finite sums of Gaussians, so `approxCost` and `fidelityCost`
are finite for every `ε > 0`.

The proof: if `h ∈ L²` is orthogonal to the functions `x ↦ w x * exp (i L x)` for a fixed `w > 0` and every
linear form `L`, then all Fourier coefficients of the integrable function `w h` vanish.  A finite measure is
determined by its characteristic function, so `w h = 0` a.e.
-/

open MeasureTheory Filter Topology Set
open scoped ComplexConjugate ENNReal

noncomputable section

namespace GaussianClosure

/-! ### Integrable functions whose Fourier coefficients vanish -/

section Char

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E]
  [BorelSpace E] [SecondCountableTopology E] {μ : Measure E}

omit [CompleteSpace E] [SecondCountableTopology E] in
lemma integrable_mul_char {u : E → ℂ} (hu : Integrable u μ) (L : StrongDual ℝ E) :
    Integrable (fun x => u x * Complex.exp (L x * Complex.I)) μ := by
  have hc : Continuous fun x => Complex.exp (L x * Complex.I) := by fun_prop
  refine hu.mono (hu.1.mul hc.aestronglyMeasurable) (ae_of_all _ fun x => ?_)
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]

lemma ae_eq_zero_of_integral_char_real {r : E → ℝ} (hr : Integrable r μ)
    (h : ∀ L : StrongDual ℝ E, ∫ x, (r x : ℂ) * Complex.exp (L x * Complex.I) ∂μ = 0) :
    r =ᵐ[μ] 0 := by
  have hm : ∀ {q : E → ℝ}, Integrable q μ → AEMeasurable (fun x => ENNReal.ofReal (q x)) μ :=
    fun hq => hq.1.aemeasurable.ennreal_ofReal
  have hchar : ∀ {q : E → ℝ}, Integrable q μ → ∀ L : StrongDual ℝ E,
      charFunDual (μ.withDensity fun x => ENNReal.ofReal (q x)) L
        = ∫ x, ((max (q x) 0 : ℝ) : ℂ) * Complex.exp (L x * Complex.I) ∂μ := by
    intro q hq L
    rw [charFunDual_apply, integral_withDensity_eq_integral_toReal_smul₀ (hm hq)
      (ae_of_all _ fun x => ENNReal.ofReal_lt_top)]
    refine integral_congr_ae (ae_of_all _ fun x => ?_)
    simp only [ENNReal.toReal_ofReal', Complex.real_smul]
  have hrn : Integrable (fun x => -r x) μ := hr.neg
  have f1 : IsFiniteMeasure (μ.withDensity fun x => ENNReal.ofReal (r x)) :=
    isFiniteMeasure_withDensity_ofReal hr.2
  have f2 : IsFiniteMeasure (μ.withDensity fun x => ENNReal.ofReal (-r x)) :=
    isFiniteMeasure_withDensity_ofReal hrn.2
  have heq : (μ.withDensity fun x => ENNReal.ofReal (r x))
      = μ.withDensity fun x => ENNReal.ofReal (-r x) := by
    refine Measure.ext_of_charFunDual (funext fun L => ?_)
    have i1 : Integrable (fun x => ((max (r x) 0 : ℝ) : ℂ)) μ := hr.pos_part.ofReal
    have i2 : Integrable (fun x => ((max (-r x) 0 : ℝ) : ℂ)) μ := hrn.pos_part.ofReal
    rw [hchar hr, hchar hrn, ← sub_eq_zero,
      ← integral_sub (integrable_mul_char i1 L) (integrable_mul_char i2 L), ← h L]
    refine integral_congr_ae (ae_of_all _ fun x => ?_)
    rcases le_total 0 (r x) with hx | hx
    · simp [max_eq_left hx, max_eq_right (neg_nonpos.2 hx)]
    · simp [max_eq_right hx, max_eq_left (neg_nonneg.2 hx)]
  have h1 := (withDensity_eq_iff (hm hr) (hm hrn) hr.lintegral_lt_top.ne).1 heq
  filter_upwards [h1] with x hx
  rcases lt_trichotomy (r x) 0 with h0 | h0 | h0
  · rw [ENNReal.ofReal_of_nonpos h0.le] at hx
    exact absurd hx.symm (ENNReal.ofReal_pos.2 (neg_pos.2 h0)).ne'
  · exact h0
  · rw [ENNReal.ofReal_of_nonpos (neg_nonpos.2 h0.le)] at hx
    exact absurd hx (ENNReal.ofReal_pos.2 h0).ne'

/-- An integrable function `u` with `∫ u exp (i L) = 0` for every continuous linear form `L` is zero a.e. -/
lemma ae_eq_zero_of_integral_char {u : E → ℂ} (hu : Integrable u μ)
    (h : ∀ L : StrongDual ℝ E, ∫ x, u x * Complex.exp (L x * Complex.I) ∂μ = 0) : u =ᵐ[μ] 0 := by
  have hu' : Integrable (fun x => conj (u x)) μ := by
    refine hu.mono (Complex.continuous_conj.comp_aestronglyMeasurable hu.1) (ae_of_all _ fun x => ?_)
    simp
  have h' : ∀ L : StrongDual ℝ E, ∫ x, conj (u x) * Complex.exp (L x * Complex.I) ∂μ = 0 := by
    intro L
    have h1 := congrArg conj (h (-L))
    rw [← integral_conj, map_zero] at h1
    rw [← h1]
    refine integral_congr_ae (ae_of_all _ fun x => ?_)
    simp [← Complex.exp_conj]
  have hre : (fun x => (u x).re) =ᵐ[μ] 0 := ae_eq_zero_of_integral_char_real hu.re fun L => by
    have e : ∫ x, (((u x).re : ℝ) : ℂ) * Complex.exp (L x * Complex.I) ∂μ
        = (1 / 2 : ℂ) * (∫ x, u x * Complex.exp (L x * Complex.I) ∂μ
          + ∫ x, conj (u x) * Complex.exp (L x * Complex.I) ∂μ) := by
      rw [← integral_add (integrable_mul_char hu L) (integrable_mul_char hu' L), ← integral_const_mul]
      refine integral_congr_ae (ae_of_all _ fun x => ?_)
      simp only [Complex.re_eq_add_conj]
      ring
    rw [h L, h' L, add_zero, mul_zero] at e
    exact e
  have him : (fun x => (u x).im) =ᵐ[μ] 0 := ae_eq_zero_of_integral_char_real hu.im fun L => by
    have e : ∫ x, (((u x).im : ℝ) : ℂ) * Complex.exp (L x * Complex.I) ∂μ
        = (1 / (2 * Complex.I) : ℂ) * (∫ x, u x * Complex.exp (L x * Complex.I) ∂μ
          - ∫ x, conj (u x) * Complex.exp (L x * Complex.I) ∂μ) := by
      rw [← integral_sub (integrable_mul_char hu L) (integrable_mul_char hu' L), ← integral_const_mul]
      refine integral_congr_ae (ae_of_all _ fun x => ?_)
      simp only [Complex.im_eq_sub_conj]
      ring
    rw [h L, h' L, sub_zero, mul_zero] at e
    exact e
  filter_upwards [hre, him] with x h1 h2
  exact Complex.ext h1 h2

end Char

/-! ### Density -/

/-- The linear combinations of functions of the dictionary, as a subspace of `L²`. -/
def dictSpan {X : Type*} [MeasureSpace X] (𝒜 : Set (X → ℂ)) :
    Submodule ℂ (Lp ℂ 2 (volume : Measure X)) where
  carrier := ⋃ k, dictSums 𝒜 k
  zero_mem' := mem_iUnion.2 ⟨0, Fin.elim0, Fin.elim0, fun j => j.elim0, by
    filter_upwards [Lp.coeFn_zero ℂ 2 (volume : Measure X)] with x hx
    rw [hx]
    simp⟩
  add_mem' := by
    intro g h hg hh
    obtain ⟨k, a, c, ha, hg⟩ := mem_iUnion.1 hg
    obtain ⟨l, b, e, hb, hh⟩ := mem_iUnion.1 hh
    refine mem_iUnion.2 ⟨k + l, Fin.append a b, Fin.append c e, fun j => ?_, ?_⟩
    · refine Fin.addCases (fun i => ?_) (fun i => ?_) j
      · rw [Fin.append_left]; exact ha i
      · rw [Fin.append_right]; exact hb i
    · filter_upwards [Lp.coeFn_add g h, hg, hh] with x h1 h2 h3
      rw [h1, Pi.add_apply, h2, h3, Fin.sum_univ_add]
      simp only [Fin.append_left, Fin.append_right]
  smul_mem' := by
    intro z g hg
    obtain ⟨k, hg⟩ := mem_iUnion.1 hg
    exact mem_iUnion.2 ⟨k, smul_mem_dictSums z hg⟩

section Dense

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [MeasureSpace E]
  [BorelSpace E] [SecondCountableTopology E]

/-- If the dictionary contains `x ↦ w x * exp (i L x)` for some `w > 0` and every linear form `L`, then its
finite sums are dense in `L²`. -/
theorem exists_dictSums_dist_lt {𝒜 : Set (E → ℂ)} {w : E → ℝ} (hw : ∀ x, 0 < w x)
    (hwm : ∀ L : StrongDual ℝ E, MemLp (fun x => (w x : ℂ) * Complex.exp (L x * Complex.I)) 2)
    (h𝒜 : ∀ L : StrongDual ℝ E, (fun x => (w x : ℂ) * Complex.exp (L x * Complex.I)) ∈ 𝒜)
    (ψ : Lp ℂ 2 (volume : Measure E)) {ε : ℝ} (hε : 0 < ε) :
    ∃ k, ∃ g ∈ dictSums 𝒜 k, dist ψ g < ε := by
  have hK : (dictSpan 𝒜).topologicalClosure = ⊤ := by
    rw [Submodule.topologicalClosure_eq_top_iff, Submodule.eq_bot_iff]
    intro h hh
    rw [Submodule.mem_orthogonal] at hh
    have hpair : ∀ L : StrongDual ℝ E,
        ∫ x, ((w x : ℂ) * h x) * Complex.exp (L x * Complex.I) = 0 := by
      intro L
      have hmem : (hwm (-L)).toLp ∈ dictSpan 𝒜 :=
        mem_iUnion.2 ⟨1, fun _ => _, fun _ => 1, fun _ => h𝒜 (-L), by
          filter_upwards [(hwm (-L)).coeFn_toLp] with x hx
          rw [hx]
          simp⟩
      have h1 := hh _ hmem
      rw [L2.inner_def] at h1
      rw [← h1]
      refine integral_congr_ae ?_
      filter_upwards [(hwm (-L)).coeFn_toLp] with x hx
      rw [hx]
      simp only [RCLike.inner_apply, map_mul, Complex.conj_ofReal, ← Complex.exp_conj, Complex.conj_I,
        neg_apply, Complex.ofReal_neg, map_neg, neg_mul_neg]
      ring
    have hw2 : MemLp (fun x => (w x : ℂ)) 2 (volume : Measure E) := by simpa using hwm 0
    have hint : Integrable (fun x => (w x : ℂ) * h x) := MemLp.integrable_mul hw2 (Lp.memLp h)
    have hz := ae_eq_zero_of_integral_char hint hpair
    rw [Lp.eq_zero_iff_ae_eq_zero]
    filter_upwards [hz] with x hx
    exact (mul_eq_zero.1 hx).resolve_left (by exact_mod_cast (hw x).ne')
  have hψ : ψ ∈ closure (dictSpan 𝒜 : Set (Lp ℂ 2 (volume : Measure E))) := by
    rw [← Submodule.topologicalClosure_coe, hK]
    trivial
  obtain ⟨g, hg, hd⟩ := Metric.mem_closure_iff.1 hψ ε hε
  obtain ⟨k, hk⟩ := mem_iUnion.1 hg
  exact ⟨k, g, hk, hd⟩

end Dense

/-! ### Finiteness of the two costs -/

section Cost

variable {E : Type*} [NormedAddCommGroup E]

lemma approxCost_lt_top {G : ℕ → Set E} {ψ : E} {ε : ℝ} (h : ∃ k, ∃ g ∈ G k, dist ψ g < ε) :
    approxCost G ψ ε < ⊤ := by
  obtain ⟨k, g, hg, hd⟩ := h
  exact (iInf₂_le k ⟨g, hg, hd.le⟩).trans_lt (ENat.natCast_lt_top k)

lemma fidelityCost_lt_top [InnerProductSpace ℂ E] {G : ℕ → Set E}
    (hsmul : ∀ (k : ℕ) (z : ℂ) (g : E), g ∈ G k → z • g ∈ G k) {ψ : E} (hψ : ‖ψ‖ = 1)
    (h : ∀ δ > 0, ∃ k, ∃ g ∈ G k, dist ψ g < δ) {ε : ℝ} (hε : 0 < ε) : fidelityCost G ψ ε < ⊤ := by
  obtain ⟨k, g, hg, hd⟩ := h (min (1 / 2) (ε / 4)) (lt_min one_half_pos (by linarith))
  rw [dist_eq_norm] at hd
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = ‖ψ - g‖ := ⟨_, rfl⟩
  rw [← hδ] at hd
  have hd1 : δ < 1 / 2 := hd.trans_le (min_le_left _ _)
  have hd2 : δ < ε / 4 := hd.trans_le (min_le_right _ _)
  have hd0 : 0 ≤ δ := by rw [hδ]; exact norm_nonneg _
  have hg1 : ‖g‖ ≤ 1 + δ := by
    have := norm_sub_le ψ (ψ - g)
    rwa [sub_sub_cancel, hψ, ← hδ] at this
  have hin : 1 - δ ≤ ‖inner ℂ g ψ‖ := by
    have e : inner ℂ g ψ = inner ℂ ψ ψ - inner ℂ (ψ - g) ψ := by rw [inner_sub_left]; ring
    have h1 : ‖inner ℂ (ψ - g) ψ‖ ≤ δ := by
      have := norm_inner_le_norm (𝕜 := ℂ) (ψ - g) ψ
      rwa [hψ, mul_one, ← hδ] at this
    have h2 : ‖(inner ℂ ψ ψ : ℂ)‖ = 1 := by rw [inner_self_eq_norm_sq_to_K, hψ]; simp
    have h3 := norm_sub_norm_le (inner ℂ ψ ψ : ℂ) (inner ℂ (ψ - g) ψ)
    rw [e]
    linarith
  have hg0 : g ≠ 0 := by
    intro h0
    rw [h0, inner_zero_left, norm_zero] at hin
    linarith
  have hgpos : 0 < ‖g‖ := norm_pos_iff.2 hg0
  refine (iInf₂_le k ⟨((‖g‖⁻¹ : ℝ) : ℂ) • g, hsmul k _ g hg, ?_, ?_⟩).trans_lt (ENat.natCast_lt_top k)
  · rw [norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ hgpos.ne']
  · have hy : 1 - 2 * δ ≤ ‖inner ℂ (((‖g‖⁻¹ : ℝ) : ℂ) • g) ψ‖ := by
      rw [inner_smul_left, Complex.conj_ofReal, norm_mul, Complex.norm_real, norm_inv, norm_norm,
        ← div_eq_inv_mul, le_div_iff₀ hgpos]
      nlinarith
    have h0 : 0 ≤ 1 - 2 * δ := by linarith
    have := pow_le_pow_left₀ h0 hy 2
    nlinarith

end Cost

/-! ### Gaussians -/

lemma gaussians_mem (L : StrongDual ℝ ℝ) :
    (fun x : ℝ => ((Real.exp (-x ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I)) ∈ gaussians := by
  refine ⟨-1, L 1 * Complex.I, by simp, funext fun x => ?_⟩
  have hL : L x = x * L 1 := by
    have := L.map_smul x 1
    simpa using this
  rw [hL, Complex.ofReal_exp, ← Complex.exp_add]
  congr 1
  push_cast
  ring

lemma gaussians_memLp (L : StrongDual ℝ ℝ) :
    MemLp (fun x : ℝ => ((Real.exp (-x ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I)) 2 := by
  have hc : Continuous fun x : ℝ => ((Real.exp (-x ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I) := by
    fun_prop
  rw [memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable]
  refine (integrable_exp_neg_mul_sq (b := 2) two_pos).congr (ae_of_all _ fun x => ?_)
  simp only [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs,
    Real.abs_exp]
  rw [← Real.exp_nat_mul]
  congr 1
  push_cast
  ring

/-- **The number of Gaussians on `ℝ` is finite**, for every `ψ ∈ L²(ℝ)` and `ε > 0`. -/
theorem approxCost_gaussians_lt_top (ψ : L2) {ε : ℝ} (hε : 0 < ε) :
    approxCost (dictSums gaussians) ψ ε < ⊤ :=
  approxCost_lt_top
    (exists_dictSums_dist_lt (fun _ => Real.exp_pos _) gaussians_memLp gaussians_mem ψ hε)

/-- The same for the number defined by the fidelity. -/
theorem fidelityCost_gaussians_lt_top {ψ : L2} (hψ : ‖ψ‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    fidelityCost (dictSums gaussians) ψ ε < ⊤ :=
  fidelityCost_lt_top (fun _ z _ hg => smul_mem_dictSums z hg) hψ
    (fun _ hδ => exists_dictSums_dist_lt (fun _ => Real.exp_pos _) gaussians_memLp gaussians_mem ψ hδ) hε

lemma gaussiansD_mem {d : ℕ} (L : StrongDual ℝ (Fin d → ℝ)) :
    (fun x : Fin d → ℝ => ((Real.exp (-∑ i, x i ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I))
      ∈ gaussiansD d := by
  refine ⟨-1, fun i => L (fun j => if i = j then 1 else 0) * Complex.I, ?_, ?_, funext fun x => ?_⟩
  · simp [Matrix.IsSymm]
  · have : -((-1 : Matrix (Fin d) (Fin d) ℂ).map Complex.re) = 1 := by
      ext i j
      by_cases h : i = j <;> simp [Matrix.one_apply, h]
    rw [this]
    exact Matrix.PosDef.one
  · have hL : L x = ∑ i, x i * L (fun j => if i = j then 1 else 0) := by
      have := (L : (Fin d → ℝ) →ₗ[ℝ] ℝ).pi_apply_eq_sum_univ x
      simpa using this
    have hA : ∀ i, ∑ l, (-1 : Matrix (Fin d) (Fin d) ℂ) i l * (x i : ℂ) * (x l : ℂ) = -(x i : ℂ) ^ 2 := by
      intro i
      rw [Finset.sum_eq_single i]
      · simp [sq]
      · intro l _ hl
        simp [Matrix.one_apply_ne hl.symm]
      · simp
    simp only [gaussianFun, hA]
    rw [hL, Complex.ofReal_exp, ← Complex.exp_add]
    congr 1
    push_cast
    rw [Finset.sum_neg_distrib, Finset.sum_mul]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by ring

lemma gaussiansD_memLp {d : ℕ} (L : StrongDual ℝ (Fin d → ℝ)) :
    MemLp (fun x : Fin d → ℝ =>
      ((Real.exp (-∑ i, x i ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I)) 2 := by
  have hc : Continuous fun x : Fin d → ℝ =>
      ((Real.exp (-∑ i, x i ^ 2) : ℝ) : ℂ) * Complex.exp (L x * Complex.I) := by
    fun_prop
  rw [memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable]
  have h := (GaussianFourier.integrable_cexp_neg_sum_mul_add (ι := Fin d) (b := fun _ => 2)
    (fun _ => by simp) 0).norm
  refine h.congr (ae_of_all _ fun x => ?_)
  simp only [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs,
    Real.abs_exp]
  rw [← Real.exp_nat_mul, Complex.norm_exp]
  congr 1
  have : (-∑ i, (2 : ℂ) * (x i : ℂ) ^ 2 + ∑ i, (0 : Fin d → ℂ) i * (x i : ℂ))
      = ((-∑ i, 2 * x i ^ 2 : ℝ) : ℂ) := by
    push_cast
    simp
  rw [this, Complex.ofReal_re, ← Finset.mul_sum]
  push_cast
  ring

/-- **The number of Gaussians on `ℝ^d` is finite**, for every `ψ ∈ L²(ℝ^d)` and `ε > 0`. -/
theorem approxCost_gaussiansD_lt_top {d : ℕ} (ψ : L2D d) {ε : ℝ} (hε : 0 < ε) :
    approxCost (dictSums (gaussiansD d)) ψ ε < ⊤ :=
  approxCost_lt_top
    (exists_dictSums_dist_lt (fun _ => Real.exp_pos _) gaussiansD_memLp gaussiansD_mem ψ hε)

/-- The same for the number defined by the fidelity. -/
theorem fidelityCost_gaussiansD_lt_top {d : ℕ} {ψ : L2D d} (hψ : ‖ψ‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    fidelityCost (dictSums (gaussiansD d)) ψ ε < ⊤ :=
  fidelityCost_lt_top (fun _ z _ hg => smul_mem_dictSums z hg) hψ
    (fun _ hδ => exists_dictSums_dist_lt (fun _ => Real.exp_pos _) gaussiansD_memLp gaussiansD_mem ψ hδ) hε

end GaussianClosure
