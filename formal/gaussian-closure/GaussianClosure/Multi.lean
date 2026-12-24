import GaussianClosure.Analytic
import GaussianClosure.Sums

/-!
# Several variables

Let `F n` be functions on `ℝ^d` whose restriction to every line is a sum of `k` terms
`P(t) exp (p(t))` with bounded degrees, and let `F n → f` in `L²(ℝ^d)`.  Then `f = 0` a.e. or `f ≠ 0`
a.e. (`ae_zero_or_ae_ne_zero`).  The proof uses almost every line in every direction: on such a line the
one-variable theorem gives the dichotomy, hence the zero set of `f` is invariant, up to null sets, under
all translations; so it is null or conull.

Consequence: a nonzero element of `L²(ℝ^d)` that vanishes on a set of positive measure is not a limit of
sums of `k` Gaussians, for any `k`.
-/

open MeasureTheory Filter Topology Set Function Polynomial
open scoped ContDiff ENNReal

noncomputable section

namespace GaussianClosure

/-! ### One line -/

lemma exists_subset_Icc_nat {K : Set ℝ} (hK : IsCompact K) :
    ∃ R : ℕ, K ⊆ Icc (-(R : ℝ)) R := by
  obtain ⟨r, hr⟩ := hK.isBounded.subset_closedBall 0
  obtain ⟨R, hR⟩ := exists_nat_ge r
  refine ⟨R, fun x hx => ?_⟩
  have := hr hx
  rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_le] at this
  exact ⟨by linarith [this.1], by linarith [this.2]⟩

/-- If sums of `k` terms converge to `φ` in `L²` on every bounded interval, then `φ = 0` a.e. or `φ ≠ 0`
a.e. -/
lemma line_dichotomy {k m s : ℕ} (p P : ℕ → Fin k → ℂ[X]) (hp : ∀ n j, (p n j).natDegree ≤ m)
    (hP : ∀ n j, (P n j).natDegree ≤ s) {φ : ℝ → ℂ} (hφ : Measurable φ)
    (h : ∀ R : ℕ, Tendsto (fun n => ∫⁻ t in Icc (-(R : ℝ)) R,
      ‖expSum (P n) (p n) t - φ t‖ₑ ^ (2 : ℝ)) atTop (𝓝 0)) :
    (∀ᵐ t, φ t = 0) ∨ ∀ᵐ t, φ t ≠ 0 := by
  have hGm : ∀ n, Measurable (expSum (P n) (p n)) := fun n => (continuous_expSum _ _).measurable
  -- convergence in `L¹` on bounded intervals
  have hL1 : ∀ R : ℕ, Tendsto (fun n => ∫⁻ t in Icc (-(R : ℝ)) R,
      ‖expSum (P n) (p n) t - φ t‖ₑ) atTop (𝓝 0) := by
    intro R
    have hR := h R
    obtain ⟨μ, hμ⟩ : ∃ μ : Measure ℝ, μ = volume.restrict (Icc (-(R : ℝ)) R) := ⟨_, rfl⟩
    have hμf : μ univ ^ (2⁻¹ : ℝ) ≠ ⊤ := by
      refine ENNReal.rpow_ne_top_of_nonneg (by norm_num) ?_
      rw [hμ]
      simp
    rw [← hμ] at hR ⊢
    have hle : ∀ n, ∫⁻ t, ‖expSum (P n) (p n) t - φ t‖ₑ ∂μ
        ≤ (∫⁻ t, ‖expSum (P n) (p n) t - φ t‖ₑ ^ (2 : ℝ) ∂μ) ^ (2⁻¹ : ℝ) * μ univ ^ (2⁻¹ : ℝ) := by
      intro n
      have := ENNReal.lintegral_mul_le_Lp_mul_Lq μ Real.HolderConjugate.two_two
        (f := fun t => ‖expSum (P n) (p n) t - φ t‖ₑ) (g := fun _ => (1 : ℝ≥0∞))
        (((hGm n).sub hφ).enorm.aemeasurable) aemeasurable_const
      simpa using this
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_ (fun _ => zero_le) hle
    have h2 : Tendsto (fun n => (∫⁻ t, ‖expSum (P n) (p n) t - φ t‖ₑ ^ (2 : ℝ) ∂μ) ^ (2⁻¹ : ℝ))
        atTop (𝓝 0) := by
      have h3 := ((ENNReal.continuous_rpow_const (y := (2⁻¹ : ℝ))).tendsto 0).comp hR
      have h4 : (0 : ℝ≥0∞) ^ (2⁻¹ : ℝ) = 0 := ENNReal.zero_rpow_of_pos (by norm_num)
      rwa [h4] at h3
    simpa using ENNReal.Tendsto.mul_const h2 (Or.inr hμf)
  -- `φ` is locally integrable
  have hloc : LocallyIntegrable φ volume := by
    rw [locallyIntegrable_iff]
    intro K hK
    obtain ⟨R, hR⟩ := exists_subset_Icc_nat hK
    refine IntegrableOn.mono_set ?_ hR
    obtain ⟨n, hn⟩ := ((hL1 R).eventually (gt_mem_nhds (zero_lt_one' ℝ≥0∞))).exists
    have h1 : IntegrableOn (fun t => expSum (P n) (p n) t - φ t) (Icc (-(R : ℝ)) R) :=
      ⟨((hGm n).sub hφ).aestronglyMeasurable, hn.trans ENNReal.one_lt_top⟩
    have h2 : IntegrableOn (expSum (P n) (p n)) (Icc (-(R : ℝ)) R) :=
      (continuous_expSum _ _).integrableOn_Icc
    have h3 := h2.sub h1
    refine h3.congr (ae_of_all _ fun t => ?_)
    simp
  -- convergence of the pairings
  have hlim : ∀ χ : ℝ → ℂ, ContDiff ℝ ∞ χ → HasCompactSupport χ → tsupport χ ⊆ univ →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * χ x) atTop (𝓝 (∫ x, φ x * χ x)) := by
    intro χ h1 h2 _
    obtain ⟨R, hR⟩ := exists_subset_Icc_nat h2.isCompact
    obtain ⟨M, hM⟩ := h2.exists_bound_of_continuous h1.continuous
    refine tendsto_integral_of_L1' _ (Eventually.of_forall fun n =>
      ((continuous_expSum _ _).mul h1.continuous).integrable_of_hasCompactSupport h2.mul_left) ?_
    have hle : ∀ n, eLpNorm ((fun x => expSum (P n) (p n) x * χ x) - fun x => φ x * χ x) 1 volume
        ≤ ENNReal.ofReal M * ∫⁻ t in Icc (-(R : ℝ)) R, ‖expSum (P n) (p n) t - φ t‖ₑ := by
      intro n
      have hme : AEStronglyMeasurable
          ((fun x => expSum (P n) (p n) x * χ x) - fun x => φ x * χ x) volume :=
        (((hGm n).mul h1.continuous.measurable).sub
          (hφ.mul h1.continuous.measurable)).aestronglyMeasurable
      rw [eLpNorm_one_eq_lintegral_enorm hme]
      have e1 : (fun x => ‖((fun x => expSum (P n) (p n) x * χ x) - fun x => φ x * χ x) x‖ₑ)
          = fun x => ‖expSum (P n) (p n) x - φ x‖ₑ * ‖χ x‖ₑ := by
        ext x
        rw [Pi.sub_apply, ← sub_mul, enorm_mul]
      have hs : (support fun x => ‖expSum (P n) (p n) x - φ x‖ₑ * ‖χ x‖ₑ) ⊆ Icc (-(R : ℝ)) R := by
        intro x hx
        apply hR
        apply subset_tsupport
        intro h0
        apply hx
        simp [h0]
      rw [e1, ← setLIntegral_eq_of_support_subset hs, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
      refine lintegral_mono fun x => ?_
      rw [mul_comm]
      gcongr
      rw [← ofReal_norm]
      exact ENNReal.ofReal_le_ofReal (hM x)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_ (fun _ => zero_le) hle
    simpa using ENNReal.Tendsto.const_mul (hL1 R) (Or.inr ENNReal.ofReal_ne_top)
  by_cases hZ : volume {t | φ t = 0} = 0
  · right
    rw [ae_iff]
    simpa using hZ
  · left
    have := ae_eq_zero_of_tendsto_expSum_of_measure_ne_zero isOpen_univ ordConnected_univ
      (subset_univ _) hZ p P hp hP (hloc.locallyIntegrableOn univ) hlim (ae_of_all _ fun t ht => ht)
    filter_upwards [this] with t ht using ht (mem_univ t)

/-! ### All lines -/

/-- The restriction of `F` to every line is a sum of `k` terms with degrees at most `m` and `s`. -/
def IsLineExpSum {d : ℕ} (k m s : ℕ) (F : (Fin d → ℝ) → ℂ) : Prop :=
  ∀ x v : Fin d → ℝ, ∃ p P : Fin k → ℂ[X], (∀ j, (p j).natDegree ≤ m) ∧
    (∀ j, (P j).natDegree ≤ s) ∧ ∀ t : ℝ, F (x + t • v) = expSum P p t

/-- **Dichotomy.**  An `L²` limit of functions whose restrictions to lines are sums of `k` terms is zero
a.e. or nonzero a.e. -/
theorem ae_zero_or_ae_ne_zero {d k m s : ℕ} {F : ℕ → (Fin d → ℝ) → ℂ} (hFc : ∀ n, Continuous (F n))
    (hF : ∀ n, IsLineExpSum k m s (F n)) {f : (Fin d → ℝ) → ℂ} (hf : Measurable f)
    (hlim : Tendsto (fun n => ∫⁻ x, ‖F n x - f x‖ₑ ^ (2 : ℝ)) atTop (𝓝 0)) :
    (∀ᵐ x, f x = 0) ∨ ∀ᵐ x, f x ≠ 0 := by
  -- a subsequence with summable errors
  obtain ⟨θ, -, hθ⟩ := extraction_forall_of_eventually
    (P := fun n l => ∫⁻ x, ‖F l x - f x‖ₑ ^ (2 : ℝ) ≤ (2 : ℝ≥0∞)⁻¹ ^ n) fun n =>
      hlim.eventually (ge_mem_nhds (ENNReal.pow_pos (by simp) n))
  set g : ℕ → (Fin d → ℝ) → ℝ≥0∞ := fun n x => ‖F (θ n) x - f x‖ₑ ^ (2 : ℝ) with hg
  have hgm : ∀ n, Measurable (g n) := fun n =>
    (((hFc (θ n)).measurable.sub hf).enorm).pow_const _
  set S : (Fin d → ℝ) → ℝ≥0∞ := fun x => ∑' n, g n x with hS
  have hSm : Measurable S := Measurable.tsum hgm
  have hSf : ∫⁻ x, S x ≠ ⊤ := by
    rw [hS, lintegral_tsum fun n => (hgm n).aemeasurable]
    refine ne_top_of_le_ne_top ?_ (ENNReal.tsum_le_tsum hθ)
    rw [ENNReal.tsum_geometric]
    simp
  have hmv : ∀ v : Fin d → ℝ, Measurable fun z : (Fin d → ℝ) × ℝ => z.1 + z.2 • v := fun v =>
    measurable_fst.add (measurable_snd.smul_const v)
  have hmx : ∀ x v : Fin d → ℝ, Measurable fun t : ℝ => x + t • v := fun x v =>
    measurable_const.add (measurable_id.smul_const v)
  -- Fubini: the errors are summable on almost every line in the direction `v`
  have hline : ∀ v : Fin d → ℝ, ∀ᵐ x : Fin d → ℝ, ∀ R : ℕ,
      ∫⁻ t in Icc (-(R : ℝ)) R, S (x + t • v) < ⊤ := by
    intro v
    rw [ae_all_iff]
    intro R
    have hm : Measurable (uncurry fun (x : Fin d → ℝ) (t : ℝ) => S (x + t • v)) := hSm.comp (hmv v)
    refine ae_lt_top hm.lintegral_prod_right ?_
    rw [lintegral_lintegral_swap hm.aemeasurable]
    have e : ∀ t : ℝ, ∫⁻ x, S (x + t • v) = ∫⁻ x, S x := fun t => lintegral_add_right_eq_self S _
    simp only [e, lintegral_const]
    exact ENNReal.mul_ne_top hSf (by simp)
  -- the dichotomy on almost every line in the direction `v`
  have hdich : ∀ v : Fin d → ℝ, ∀ᵐ x : Fin d → ℝ,
      (∀ᵐ t : ℝ, f (x + t • v) = 0) ∨ ∀ᵐ t : ℝ, f (x + t • v) ≠ 0 := by
    intro v
    filter_upwards [hline v] with x hx
    choose p P hp hP hpP using fun n => hF (θ n) x v
    refine line_dichotomy p P hp hP (φ := fun t => f (x + t • v)) (hf.comp (hmx x v)) fun R => ?_
    have h1 : ∑' n, ∫⁻ t in Icc (-(R : ℝ)) R, g n (x + t • v) ≠ ⊤ := by
      have e := lintegral_tsum (μ := volume.restrict (Icc (-(R : ℝ)) R))
        (f := fun n (t : ℝ) => g n (x + t • v)) fun n => ((hgm n).comp (hmx x v)).aemeasurable
      rw [← e]
      exact (hx R).ne
    refine (ENNReal.tendsto_atTop_zero_of_tsum_ne_top h1).congr fun n => ?_
    refine lintegral_congr fun t => ?_
    simp only [hg]
    rw [hpP n t]
  -- the zero set is invariant under translations up to null sets
  have hZm : MeasurableSet {x | f x = 0} := hf (measurableSet_singleton 0)
  have hinv : ∀ v : Fin d → ℝ,
      (fun x => v +ᵥ x) ⁻¹' {x | f x = 0} =ᵐ[volume] {x | f x = 0} := by
    intro v
    set B : Set (Fin d → ℝ) := {x | ¬ (f (x + v) = 0 ↔ f x = 0)} with hB
    have hBm : MeasurableSet B := by
      have h1 : MeasurableSet {x | f (x + v) = 0} :=
        (hf.comp (measurable_id.add_const v)) (measurableSet_singleton 0)
      exact (h1.iff hZm).compl
    have hind : Measurable (B.indicator (1 : (Fin d → ℝ) → ℝ≥0∞)) := measurable_one.indicator hBm
    have hm : Measurable (uncurry fun (x : Fin d → ℝ) (t : ℝ) =>
        B.indicator (1 : (Fin d → ℝ) → ℝ≥0∞) (x + t • v)) := hind.comp (hmv v)
    have h0 : ∫⁻ x, ∫⁻ t in Icc (0 : ℝ) 1, B.indicator (1 : (Fin d → ℝ) → ℝ≥0∞) (x + t • v) = 0 := by
      refine lintegral_eq_zero_of_ae_eq_zero ?_
      filter_upwards [hdich v] with x hx
      refine lintegral_eq_zero_of_ae_eq_zero (ae_restrict_of_ae ?_)
      have hshift : ∀ {q : ℝ → Prop}, (∀ᵐ t, q t) → ∀ᵐ t, q (t + 1) := fun h =>
        (measurePreserving_add_right volume (1 : ℝ)).quasiMeasurePreserving.ae h
      have e : ∀ t : ℝ, x + t • v + v = x + (t + 1) • v := fun t => by
        rw [add_smul, one_smul, add_assoc]
      rcases hx with h | h
      · filter_upwards [h, hshift h] with t h1 h2
        refine indicator_of_notMem ?_ _
        simp only [hB, mem_ofPred_eq, not_not, e, h1, h2]
      · filter_upwards [h, hshift h] with t h1 h2
        refine indicator_of_notMem ?_ _
        simp only [hB, mem_ofPred_eq, not_not, e, h1, h2]
    have hB0 : volume B = 0 := by
      rw [lintegral_lintegral_swap hm.aemeasurable] at h0
      have e : ∀ t : ℝ, ∫⁻ x, B.indicator (1 : (Fin d → ℝ) → ℝ≥0∞) (x + t • v) = volume B :=
        fun t => by
          rw [lintegral_add_right_eq_self (B.indicator (1 : (Fin d → ℝ) → ℝ≥0∞)),
            lintegral_indicator_one hBm]
      simpa [e] using h0
    rw [eventuallyEqSet_iff]
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 hB0] with x hx
    have h1 : f (x + v) = 0 ↔ f x = 0 := by
      by_contra hne
      exact hx hne
    change f (v + x) = 0 ↔ f x = 0
    rwa [add_comm]
  have := aeconst_of_forall_preimage_vadd_ae_eq (Fin d → ℝ) hZm.nullMeasurableSet hinv
  exact eventuallyEmptyOrUniv_iff.1 this

/-! ### Gaussians on `ℝ^d` -/

/-- The function `x ↦ exp (xᵀ A x + bᵀ x)` on `ℝ^d`. -/
def gaussianFun {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (x : Fin d → ℝ) : ℂ :=
  Complex.exp (∑ i, ∑ l, A i l * (x i : ℂ) * (x l : ℂ) + ∑ i, b i * (x i : ℂ))

/-- The Gaussians `x ↦ exp (xᵀ A x + bᵀ x)` on `ℝ^d` with complex symmetric `A` whose real part is
negative definite, and complex `b`. -/
def gaussiansD (d : ℕ) : Set ((Fin d → ℝ) → ℂ) :=
  {φ | ∃ (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ),
    A.IsSymm ∧ (-(A.map Complex.re)).PosDef ∧ φ = gaussianFun A b}

lemma gaussiansD_nonempty (d : ℕ) : (gaussiansD d).Nonempty := by
  refine ⟨_, -1, 0, ?_, ?_, rfl⟩
  · simp [Matrix.IsSymm]
  · have : -((-1 : Matrix (Fin d) (Fin d) ℂ).map Complex.re) = 1 := by
      ext i j
      by_cases h : i = j <;> simp [Matrix.one_apply, h]
    rw [this]
    exact Matrix.PosDef.one

lemma continuous_gaussianFun {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) :
    Continuous (gaussianFun A b) := by
  unfold gaussianFun
  fun_prop

lemma isLineExpSum_sum_gaussianFun {d k : ℕ} (A : Fin k → Matrix (Fin d) (Fin d) ℂ)
    (b : Fin k → Fin d → ℂ) (c : Fin k → ℂ) :
    IsLineExpSum k 2 0 fun x => ∑ j, c j * gaussianFun (A j) (b j) x := by
  intro x v
  let ℓ : Fin d → ℂ[X] := fun i => C (x i : ℂ) + C (v i : ℂ) * X
  have hℓ : ∀ i, (ℓ i).natDegree ≤ 1 := fun i =>
    (natDegree_add_le _ _).trans (max_le ((natDegree_C _).le.trans zero_le_one)
      ((natDegree_C_mul_le _ _).trans natDegree_X_le))
  refine ⟨fun j => ∑ i, ∑ l, C (A j i l) * ℓ i * ℓ l + ∑ i, C (b j i) * ℓ i, fun j => C (c j),
    fun j => ?_, fun j => (natDegree_C _).le, fun t => ?_⟩
  · refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
    · refine natDegree_sum_le_of_forall_le _ _ fun i _ =>
        natDegree_sum_le_of_forall_le _ _ fun l _ => natDegree_mul_le.trans ?_
      have h1 : (C (A j i l) * ℓ i).natDegree ≤ 1 := (natDegree_C_mul_le _ _).trans (hℓ i)
      have h2 := hℓ l
      omega
    · exact natDegree_sum_le_of_forall_le _ _ fun i _ =>
        (natDegree_C_mul_le _ _).trans ((hℓ i).trans one_le_two)
  · simp only [expSum, gaussianFun, eval_add, eval_finsetSum, eval_mul, eval_C, eval_X, ℓ,
      Pi.add_apply, Pi.smul_apply, smul_eq_mul, Complex.ofReal_add, Complex.ofReal_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [mul_comm (t : ℂ)]

/-- `L²(ℝ^d)` with complex values. -/
abbrev L2D (d : ℕ) := Lp ℂ 2 (volume : Measure (Fin d → ℝ))

/-- A nonzero `ψ ∈ L²(ℝ^d)` that vanishes a.e. on a set of positive measure is not a limit of sums of `k`
Gaussians. -/
theorem notMem_closure_gaussianSumsD {d : ℕ} {ψ : L2D d} (hψ : ψ ≠ 0) {Z : Set (Fin d → ℝ)}
    (hZ : volume Z ≠ 0) (h : ∀ᵐ x, x ∈ Z → ψ x = 0) (k : ℕ) :
    ψ ∉ closure (dictSums (gaussiansD d) k) := by
  intro hcl
  obtain ⟨g, hg, hlim⟩ := mem_closure_iff_seq_limit.1 hcl
  choose φ c hφ hgae using hg
  choose A b _ _ hAb using hφ
  have hfm : Measurable (ψ : (Fin d → ℝ) → ℂ) := (Lp.stronglyMeasurable ψ).measurable
  have hgae' : ∀ n, g n =ᵐ[volume] fun x => ∑ j, c n j * gaussianFun (A n j) (b n j) x := by
    intro n
    filter_upwards [hgae n] with x hx
    rw [hx]
    simp only [hAb]
  have hdist : Tendsto (fun n => ∫⁻ x, ‖(∑ j, c n j * gaussianFun (A n j) (b n j) x) - ψ x‖ₑ ^ (2 : ℝ))
      atTop (𝓝 0) := by
    have h1 : Tendsto (fun n => edist (g n) ψ) atTop (𝓝 0) := tendsto_iff_edist_tendsto_0.1 hlim
    have h2 := ((ENNReal.continuous_rpow_const (y := (2 : ℝ))).tendsto 0).comp h1
    have h3 : (0 : ℝ≥0∞) ^ (2 : ℝ) = 0 := by simp
    rw [h3] at h2
    refine h2.congr fun n => ?_
    simp only [comp_apply]
    rw [Lp.edist_def, eLpNorm_eq_lintegral_rpow_enorm_toReal two_ne_zero ENNReal.ofNat_ne_top
      ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _)), ENNReal.toReal_ofNat,
      ← ENNReal.rpow_mul]
    norm_num
    refine lintegral_congr_ae ?_
    filter_upwards [hgae' n] with x hx
    rw [hx]
  have hdich := ae_zero_or_ae_ne_zero
    (F := fun n x => ∑ j, c n j * gaussianFun (A n j) (b n j) x)
    (fun n => continuous_finsetSum _ fun j _ => continuous_const.mul (continuous_gaussianFun _ _))
    (fun n => isLineExpSum_sum_gaussianFun (A n) (b n) (c n)) hfm hdist
  rcases hdich with h0 | h0
  · apply hψ
    rw [Lp.eq_zero_iff_ae_eq_zero]
    exact h0
  · apply hZ
    rw [measure_eq_zero_iff_ae_notMem]
    filter_upwards [h, h0] with x h1 h2 h3
    exact h2 (h1 h3)

/-- **Divergence of the number of Gaussians, `d` variables.** -/
theorem tendsto_approxCost_gaussiansD {d : ℕ} {ψ : L2D d} (hψ : ψ ≠ 0) {Z : Set (Fin d → ℝ)}
    (hZ : volume Z ≠ 0) (h : ∀ᵐ x, x ∈ Z → ψ x = 0) :
    Tendsto (approxCost (dictSums (gaussiansD d)) ψ) (𝓝[>] 0) (𝓝 ⊤) :=
  tendsto_approxCost (dictSums_mono (gaussiansD_nonempty d)) (notMem_closure_gaussianSumsD hψ hZ h)

/-- **Divergence of the number of Gaussians defined by the fidelity, `d` variables.** -/
theorem tendsto_fidelityCost_gaussiansD {d : ℕ} {ψ : L2D d} (hψ : ‖ψ‖ = 1) {Z : Set (Fin d → ℝ)}
    (hZ : volume Z ≠ 0) (h : ∀ᵐ x, x ∈ Z → ψ x = 0) :
    Tendsto (fidelityCost (dictSums (gaussiansD d)) ψ) (𝓝[>] 0) (𝓝 ⊤) :=
  tendsto_fidelityCost (dictSums_mono (gaussiansD_nonempty d))
    (fun _ z _ hg => smul_mem_dictSums z hg) hψ
    (notMem_closure_gaussianSumsD (fun h0 => by simp [h0] at hψ) hZ h)

end GaussianClosure
