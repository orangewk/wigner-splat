module

public import GaussianCount.Main
public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Mathlib.Geometry.Euclidean.Volume.Measure
public import Mathlib.MeasureTheory.Function.LpSeminorm.CompareExp
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.Topology.Algebra.Polynomial

@[expose] public section

open MeasureTheory Polynomial Set Matrix
open scoped ENNReal

namespace GaussianCount

private noncomputable def quadratic (a b c : ℂ) : ℂ[X] :=
  C a * X ^ 2 + C b * X + C c

private theorem quadratic_natDegree (a b c : ℂ) : (quadratic a b c).natDegree ≤ 2 := by
  apply natDegree_add_le_of_degree_le
  · apply natDegree_add_le_of_degree_le
    · exact (natDegree_C_mul_le _ _).trans (natDegree_X_pow_le _)
    · exact (natDegree_C_mul_le _ _).trans (by simp)
  · simp

private theorem quadratic_eval (a b c x : ℂ) :
    (quadratic a b c).eval x = a * x ^ 2 + b * x + c := by
  simp [quadratic]

private noncomputable def expSum {k : ℕ} (c : Fin k → ℂ) (q : Fin k → ℂ[X]) (x : ℝ) : ℂ :=
  ∑ j, c j * Complex.exp ((q j).eval (x : ℂ))

private theorem continuous_expSum {k : ℕ} (c : Fin k → ℂ) (q : Fin k → ℂ[X]) :
    Continuous (expSum c q) := by
  exact continuous_finsetSum _ fun j _ =>
    continuous_const.mul (Complex.continuous_exp.comp
      ((q j).continuous.comp Complex.continuous_ofReal))

private theorem local_error_le {u : ℝ → ℂ} {δ E : ℝ} (hδ : δ ≤ 1) (hE : 0 ≤ E)
    (hu : MemLp u 2 volume) (hbound : eLpNorm u 2 volume ≤ ENNReal.ofReal E) :
    IntegrableOn u (Ioo (-δ) δ) ∧
      (∫ x in Ioo (-δ) δ, ‖u x‖) ≤ 2 * E := by
  let I := Ioo (-δ) δ
  let μ : Measure ℝ := volume.restrict I
  have hμ : μ univ = ENNReal.ofReal (δ - -δ) := by
    simp [μ, I, Real.volume_Ioo]
  let : IsFiniteMeasure μ := ⟨by rw [hμ]; exact ENNReal.ofReal_lt_top⟩
  have hu' : MemLp u 2 μ := hu.mono_measure Measure.restrict_le_self
  have hi : Integrable u μ := memLp_one_iff_integrable.mp (hu'.mono_exponent (by norm_num))
  refine ⟨hi, (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp ?_⟩
  change ENNReal.ofReal (∫ x, ‖u x‖ ∂μ) ≤ ENNReal.ofReal (2 * E)
  rw [ofReal_integral_norm_eq_lintegral_enorm hi,
    ← eLpNorm_one_eq_lintegral_enorm hi.aestronglyMeasurable]
  have hvol : μ univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal) ≤
      ENNReal.ofReal 2 := by
    have hexp : 1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal = 1 / 2 := by norm_num
    rw [hexp]
    calc
      μ univ ^ (1 / 2 : ℝ) ≤ (ENNReal.ofReal 2) ^ (1 / 2 : ℝ) :=
        ENNReal.rpow_le_rpow (by rw [hμ]; exact ENNReal.ofReal_le_ofReal (by linarith)) (by norm_num)
      _ ≤ ENNReal.ofReal 2 := by
        calc
          (ENNReal.ofReal 2) ^ (1 / 2 : ℝ) ≤ (ENNReal.ofReal 2) ^ (1 : ℝ) :=
            ENNReal.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
          _ = _ := ENNReal.rpow_one _
  calc
    eLpNorm u 1 μ ≤ eLpNorm u 2 μ * μ univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal) :=
      eLpNorm_le_eLpNorm_mul_rpow_measure_univ (by norm_num) hu'.aestronglyMeasurable
    _ ≤ ENNReal.ofReal E * ENNReal.ofReal 2 :=
      mul_le_mul' ((eLpNorm_mono_measure u Measure.restrict_le_self).trans hbound) hvol
    _ = ENNReal.ofReal (2 * E) := by rw [← ENNReal.ofReal_mul hE, mul_comm]

private theorem jump_error_bound {s : ℕ} {γ δ C₀ a₀ D K : ℝ}
    (hδ : δ ≤ 1)
    (lower : ∀ (f : ℝ → ℂ) (p : ℂ[X]) (aR aL : ℂ),
      IntegrableOn f (Ioo (-δ) δ) → HasJump f 0 s γ δ C₀ p aR aL →
      a₀ ≤ ‖aR - aL‖ → ∀ k : ℕ, 1 ≤ k → ∀ (c : Fin k → ℂ) (q : Fin k → ℂ[X]),
      (∀ j, (q j).natDegree ≤ 2) →
      Real.exp (-(D * (k : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * k)) - K)
        ≤ ∫ x in Ioo (-δ) δ, ‖f x - expSum c q x‖)
    {g : ℝ → ℂ} {t₀ : ℝ} {p : ℂ[X]} {aR aL : ℂ}
    (hj : HasJump g t₀ s γ δ C₀ p aR aL) (ha : a₀ ≤ ‖aR - aL‖)
    {k : ℕ} (c : Fin k → ℂ) (q : Fin k → ℂ[X]) (hq : ∀ j, (q j).natDegree ≤ 2)
    {E : ℝ} (hE : 0 ≤ E)
    (hbound : eLpNorm (fun x => g x - expSum c q x) 2 volume ≤ ENNReal.ofReal E) :
    Real.exp (-(D * ((k + 1 : ℕ) : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * ((k + 1 : ℕ) : ℝ))) - K)
      ≤ 2 * E := by
  -- Appending a zero coefficient lets the same estimate cover the empty sum.
  let c' : Fin (k + 1) → ℂ := Fin.snoc c 0
  let q' : Fin (k + 1) → ℂ[X] := Fin.snoc
    (fun j => (q j).comp (C (t₀ : ℂ) + X)) 0
  have hq' : ∀ j, (q' j).natDegree ≤ 2 := by
    intro j
    refine Fin.lastCases (by simp [q']) (fun i => ?_) j
    simp only [q', Fin.snoc_castSucc]
    have hshift : (C (t₀ : ℂ) + X).natDegree ≤ 1 :=
      natDegree_add_le_of_degree_le (by simp) (by simp)
    exact (natDegree_comp_le.trans (Nat.mul_le_mul (hq i) hshift)).trans (by norm_num)
  have hF : ∀ x : ℝ, expSum c' q' x = expSum c q (t₀ + x) := by
    intro x
    simp [expSum, Fin.sum_univ_castSucc, c', q', eval_comp]
  have hm : MeasurePreserving (fun x : ℝ => t₀ + x) volume volume :=
    measurePreserving_add_left volume t₀
  have hu : MemLp (fun x => g x - expSum c q x) 2 volume :=
    memLp_iff.mpr (hbound.trans_lt ENNReal.ofReal_lt_top)
  have hu' : MemLp (fun x => g (t₀ + x) - expSum c' q' x) 2 volume := by
    simpa only [hF, Function.comp_def] using hu.comp_measurePreserving hm
  have hb' : eLpNorm (fun x => g (t₀ + x) - expSum c' q' x) 2 volume ≤ ENNReal.ofReal E := by
    simpa only [hF, Function.comp_def] using
      (eLpNorm_comp_measurePreserving hu.aestronglyMeasurable hm).trans_le hbound
  obtain ⟨hi, hb⟩ := local_error_le hδ hE hu' hb'
  have hgi : IntegrableOn (fun x => g (t₀ + x)) (Ioo (-δ) δ) := by
    have hFi : IntegrableOn (expSum c' q') (Ioo (-δ) δ) :=
      (continuous_expSum c' q').continuousOn.integrableOn_Icc.mono_set Ioo_subset_Icc_self
    simpa only [Pi.add_def, sub_add_cancel] using hi.add hFi
  have hj' : HasJump (fun x => g (t₀ + x)) 0 s γ δ C₀ p aR aL := by
    exact ⟨hj.degree_lt, by simpa only [zero_add] using hj.right,
      by simpa only [zero_add] using hj.left⟩
  exact (lower _ p aR aL hgi hj' ha _ (by omega) c' q' hq').trans hb

private theorem exp_error_mono {D D' K : ℝ} (hD : D ≤ D') (k : ℕ) :
    Real.exp (-(D' * ((k + 1 : ℕ) : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * ((k + 1 : ℕ) : ℝ))) - K)
      ≤ Real.exp (-(D * ((k + 1 : ℕ) : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * ((k + 1 : ℕ) : ℝ))) - K) := by
  have hn : (1 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos k
  have hlog : 0 ≤ Real.log (2 * ((k + 1 : ℕ) : ℝ)) := Real.log_nonneg (by linarith)
  gcongr

private theorem count_from_error {D : ℝ} (hD : 1 ≤ D) (K M : ℝ) (hM : 0 < M) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ k : ℕ,
      Real.exp (-(D * ((k + 1 : ℕ) : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * ((k + 1 : ℕ) : ℝ))) - K)
        ≤ 2 * (ε * M) →
      (1 / (6 * D)) ^ (3 / 2 : ℝ) / 2 *
        (Real.log (1 / ε) / Real.log (Real.log (1 / ε))) ^ (3 / 2 : ℝ) ≤ k := by
  let K' := K + Real.log (2 * M)
  let T := max (Real.exp 1) (max (2 * K') (D * Real.log 2 + K'))
  refine ⟨Real.exp (-T), Real.exp_pos _, ?_⟩
  intro ε hε hε₀ k herr
  let L := Real.log (1 / ε)
  have hL : L = -Real.log ε := by simp [L, one_div]
  have hTL : T < L := by
    have hh := (Real.log_lt_iff_lt_exp hε).2 hε₀
    linarith
  have h_exp : Real.exp 1 ≤ L := (le_max_left _ _).trans hTL.le
  have hL2 : 2 ≤ L := (by linarith [Real.add_one_le_exp (1 : ℝ)] : 2 ≤ Real.exp 1).trans h_exp
  have hlogL : 1 ≤ Real.log L := (Real.le_log_iff_exp_le (by linarith)).2 h_exp
  have hlog := Real.log_le_log (Real.exp_pos _) herr
  rw [Real.log_exp, show 2 * (ε * M) = ε * (2 * M) by ring,
    Real.log_mul hε.ne' (by positivity : 2 * M ≠ 0)] at hlog
  let n : ℝ := (k + 1 : ℕ)
  have hn : 1 ≤ n := by dsimp [n]; exact_mod_cast Nat.succ_pos k
  have hmain : L ≤ D * n ^ (2 / 3 : ℝ) * Real.log (2 * n) + K' := by
    dsimp [K', n]
    push_cast at hlog ⊢
    linarith
  have hk : k ≠ 0 := by
    intro hk
    have ht : D * Real.log 2 + K' < L :=
      ((le_max_right _ _).trans (le_max_right _ _)).trans_lt hTL
    simp [n, hk] at hmain
    linarith
  have hn_le : n ≤ 2 * (k : ℝ) := by
    have h : (1 : ℝ) ≤ k := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hk
    simp [n]
    linarith
  have hDpos : 0 < D := by linarith
  have hfrac : 0 ≤ L / Real.log L := div_nonneg (by linarith) (by linarith)
  have hgoal : (1 / (6 * D)) ^ (3 / 2 : ℝ) * (L / Real.log L) ^ (3 / 2 : ℝ) ≤ n := by
    rw [← Real.mul_rpow (by positivity) hfrac]
    by_cases h : n ≤ L ^ (2 : ℕ)
    · have h2n : 0 < 2 * n := by linarith
      have hlogn : Real.log (2 * n) ≤ 3 * Real.log L := by
        calc
          Real.log (2 * n) ≤ Real.log (L ^ (3 : ℕ)) :=
            Real.log_le_log h2n (by nlinarith)
          _ = 3 * Real.log L := by rw [Real.log_pow]; norm_num
      have hK : 2 * K' ≤ L := ((le_max_left _ _).trans (le_max_right _ _)).trans hTL.le
      have hmul := mul_le_mul_of_nonneg_left hlogn
        (show 0 ≤ D * n ^ (2 / 3 : ℝ) by positivity)
      have hh : 1 / (6 * D) * (L / Real.log L) ≤ n ^ (2 / 3 : ℝ) := by
        rw [one_div, inv_mul_eq_div, div_div, div_le_iff₀ (by positivity : 0 < Real.log L * (6 * D))]
        nlinarith
      calc
        (1 / (6 * D) * (L / Real.log L)) ^ (3 / 2 : ℝ) ≤
            (n ^ (2 / 3 : ℝ)) ^ (3 / 2 : ℝ) := Real.rpow_le_rpow (by positivity) hh (by norm_num)
        _ = n := by rw [← Real.rpow_mul (by positivity)]; norm_num
    · have hratio : L / Real.log L ≤ L :=
        div_le_self (by linarith) hlogL
      have hfactor : 1 / (6 * D) ≤ 1 := (div_le_iff₀ (by positivity)).2 (by linarith)
      calc
        (1 / (6 * D) * (L / Real.log L)) ^ (3 / 2 : ℝ) ≤ L ^ (3 / 2 : ℝ) :=
          Real.rpow_le_rpow (by positivity)
            ((mul_le_of_le_one_left hfrac hfactor).trans hratio) (by norm_num)
        _ ≤ L ^ (2 : ℕ) := by
          rw [← Real.rpow_natCast]
          exact Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
        _ ≤ n := le_of_lt (lt_of_not_ge h)
  change (1 / (6 * D)) ^ (3 / 2 : ℝ) / 2 * (L / Real.log L) ^ (3 / 2 : ℝ) ≤ (k : ℝ)
  linarith

private theorem norm_lt_ofReal_succ {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℂ} (hf : MemLp f 2 μ) :
    eLpNorm f 2 μ < ENNReal.ofReal ((eLpNorm f 2 μ).toReal + 1) := by
  nth_rw 1 [← ENNReal.ofReal_toReal ((memLp_iff.mp hf).ne)]
  exact (ENNReal.ofReal_lt_ofReal_iff (by positivity)).2 (by linarith)

private theorem eLpNorm_two_rpow {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℂ} (hf : AEStronglyMeasurable f μ) :
    eLpNorm f 2 μ ^ (2 : ℝ) = ∫⁻ x, ‖f x‖ₑ ^ (2 : ℝ) ∂μ := by
  simpa using eLpNorm_nnreal_pow_eq_lintegral (p := 2) (by norm_num) hf

private theorem measurePreserving_lines {d : ℕ} (e : Rd d) (he : ‖e‖ = 1) :
    MeasurePreserving (fun z : ℝ × (Submodule.span ℝ {e})ᗮ => (z.2 : Rd d) + z.1 • e)
      ((volume : Measure ℝ).prod volume) volume := by
  let S := Submodule.span ℝ {e}
  let L := LinearIsometryEquiv.toSpanUnitSingleton (𝕜 := ℝ) e he
  have hL : MeasurePreserving (L : ℝ → S) volume volume := L.measurePreserving
  have hS : MeasurePreserving (S.measurableEquivProd (0 : Rd d)) volume
      ((volume : Measure S).prod volume) := by
    simpa only [InnerProductSpace.euclideanHausdorffMeasure_eq_volume, Measure.volume_eq_prod] using
      S.measurePreserving_measurableEquivProd (0 : Rd d)
  convert hS.symm.comp (hL.prod (MeasurePreserving.id volume)) using 1
  funext z
  simp [L, add_comm]

private theorem exists_line_error {d : ℕ} {e : Rd d} (he : ‖e‖ = 1)
    {B : Set (Submodule.span ℝ {e})ᗮ} (hB : MeasurableSet B)
    (hBpos : 0 < volume B) (hBfin : volume B < ∞)
    {u : Rd d → ℂ} {E : ℝ} (hE : 0 < E)
    (hsmall : eLpNorm u 2 volume < ENNReal.ofReal E) :
    ∃ y ∈ B, eLpNorm (fun t : ℝ => u ((y : Rd d) + t • e)) 2 volume ≤
      ENNReal.ofReal (E / Real.sqrt (volume B).toReal) := by
  let w := fun z : ℝ × (Submodule.span ℝ {e})ᗮ => u ((z.2 : Rd d) + z.1 • e)
  let J := fun y => ∫⁻ t : ℝ, ‖w (t, y)‖ₑ ^ (2 : ℝ)
  have hu : AEStronglyMeasurable u volume :=
    (memLp_iff.mpr (hsmall.trans ENNReal.ofReal_lt_top)).aestronglyMeasurable
  have hm := measurePreserving_lines e he
  have hw := hu.comp_quasiMeasurePreserving hm.quasiMeasurePreserving
  have hw' : AEStronglyMeasurable w ((volume : Measure ℝ).prod volume) := hw
  have htotal : ∫⁻ y, J y < ENNReal.ofReal E ^ (2 : ℝ) := by
    rw [← lintegral_prod_symm (fun z => ‖w z‖ₑ ^ (2 : ℝ)) (hw'.enorm.pow_const _),
      ← eLpNorm_two_rpow hw']
    change eLpNorm (u ∘ _) 2 _ ^ (2 : ℝ) < _
    rw [eLpNorm_comp_measurePreserving hu hm]
    exact ENNReal.rpow_lt_rpow hsmall (by norm_num)
  let m := (volume B).toReal
  have hmpos : 0 < m := ENNReal.toReal_pos hBpos.ne' hBfin.ne
  let R := E / Real.sqrt m
  have hR : 0 ≤ R := by dsimp [R]; positivity
  have hmass : ENNReal.ofReal R ^ (2 : ℝ) * volume B = ENNReal.ofReal E ^ (2 : ℝ) := by
    rw [ENNReal.ofReal_rpow_of_nonneg (p := 2) hR (by norm_num),
      ENNReal.ofReal_rpow_of_nonneg (p := 2) hE.le (by norm_num)]
    rw [show volume B = ENNReal.ofReal m from (ENNReal.ofReal_toReal hBfin.ne).symm,
      ← ENNReal.ofReal_mul (Real.rpow_nonneg hR _)]
    congr 1
    simp only [Real.rpow_two, R, div_pow, Real.sq_sqrt hmpos.le]
    exact div_mul_cancel₀ _ hmpos.ne'
  -- If every section exceeded the bound, its square would already exhaust the global budget.
  by_contra! h
  have ha := hw'.prodMk_right.filter_mono (ae_mono (Measure.restrict_le_self (s := B)))
  have hpoint : ∀ᵐ y ∂volume.restrict B, ENNReal.ofReal R ^ (2 : ℝ) ≤ J y := by
    filter_upwards [ha, ae_restrict_mem hB] with y hy hyB
    rw [show J y = eLpNorm (fun t => w (t, y)) 2 volume ^ (2 : ℝ) from
      (eLpNorm_two_rpow hy).symm]
    exact ENNReal.rpow_le_rpow (h y hyB).le (by norm_num)
  have hle := lintegral_mono_ae hpoint
  rw [lintegral_const, Measure.restrict_apply_univ, hmass] at hle
  exact (hle.trans (setLIntegral_le_lintegral B J)).not_gt htotal

private theorem gaussian_on_line {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ)
    (b : Fin d → ℂ) (y e : Rd d) :
    ∃ q : ℂ[X], q.natDegree ≤ 2 ∧ ∀ t : ℝ,
      gaussian A b (y + t • e) = Complex.exp (q.eval (t : ℂ)) := by
  let v (i : Fin d) := (y i : ℂ)
  let u (i : Fin d) := (e i : ℂ)
  let a := 1 / 2 * (u ⬝ᵥ A *ᵥ u)
  let l := 1 / 2 * (u ⬝ᵥ A *ᵥ v + v ⬝ᵥ A *ᵥ u) + b ⬝ᵥ u
  let c := 1 / 2 * (v ⬝ᵥ A *ᵥ v) + b ⬝ᵥ v
  refine ⟨quadratic a l c, quadratic_natDegree .., fun t => ?_⟩
  have hx : (fun i => ((y + t • e) i : ℂ)) = v + (t : ℂ) • u := by
    ext i
    simp [v, u, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  rw [gaussian, hx, quadratic_eval]
  congr 1
  simp only [a, l, c, Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
    smul_dotProduct, dotProduct_smul, smul_eq_mul]
  ring

/-- **Corollary 1.2 (a).** -/
theorem count_lower_bound_real (s : ℕ) {γ : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1) :
    ∃ c : ℝ, 0 < c ∧ ∀ (f : ℝ → ℂ), MemLp f 2 volume →
      ∀ (x₀ δ C₀ : ℝ) (p : ℂ[X]) (aR aL : ℂ), 0 < δ → δ ≤ 1 → 0 ≤ C₀ → aR ≠ aL → HasJump f x₀ s γ δ C₀ p aR aL →
        ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ k : ℕ, ApproxReal f ε k →
          c * (Real.log (1 / ε) / Real.log (Real.log (1 / ε))) ^ (3 / 2 : ℝ) ≤ k := by
  obtain ⟨D, hD⟩ := error_lower_bound s hγ hγ1
  let D' := max 1 D
  have hD' : 1 ≤ D' := le_max_left _ _
  have hDpos : 0 < D' := zero_lt_one.trans_le hD'
  refine ⟨(1 / (6 * D')) ^ (3 / 2 : ℝ) / 2, by positivity, ?_⟩
  intro f hf x₀ δ C₀ p aR aL hδ hδ1 hC₀ ha hj
  have ha₀ : 0 < ‖aR - aL‖ := norm_pos_iff.mpr (sub_ne_zero.mpr ha)
  obtain ⟨K, hK⟩ := hD δ C₀ ‖aR - aL‖ hδ hδ1 hC₀ ha₀
  let M := (eLpNorm f 2 volume).toReal + 1
  obtain ⟨ε₀, hε₀, hcount⟩ := count_from_error hD' K M (by dsimp [M]; positivity)
  refine ⟨ε₀, hε₀, fun ε hε hlt k happ => hcount ε hε hlt k ?_⟩
  obtain ⟨c, a, b, _, happ⟩ := happ
  let q := fun j => quadratic (a j / 2) (b j) 0
  have heq : ∀ x : ℝ, expSum c q x =
      ∑ j, c j * Complex.exp (a j * (x : ℂ) ^ 2 / 2 + b j * x) := by
    intro x
    simp only [expSum, q, quadratic_eval, add_zero]
    congr 1
    ext j
    congr 2
    ring
  have hb : eLpNorm (fun x => f x - expSum c q x) 2 volume ≤ ENNReal.ofReal (ε * M) := by
    simp_rw [heq]
    rw [ENNReal.ofReal_mul hε.le]
    exact happ.trans (by gcongr; exact (norm_lt_ofReal_succ hf).le)
  have he := jump_error_bound hδ1 hK hj (le_refl _) c q (fun j => quadratic_natDegree ..)
    (by positivity : 0 ≤ ε * M) hb
  exact (exp_error_mono (le_max_right 1 D) k).trans he

/-- **Corollary 1.2 (b).** `(ℝ ∙ e)ᗮ` is the hyperplane through `0` that is orthogonal to `e`, with its
`(d - 1)`-dimensional Lebesgue measure. -/
theorem count_lower_bound (s : ℕ) {γ : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1) :
    ∃ c : ℝ, 0 < c ∧ ∀ (d : ℕ) (f : Rd d → ℂ), MemLp f 2 volume →
      ∀ (e : Rd d) (B : Set (Submodule.span ℝ {e})ᗮ) (δ C₀ a₀ : ℝ), ‖e‖ = 1 → MeasurableSet B → 0 < volume B →
        0 < δ → δ ≤ 1 → 0 ≤ C₀ → 0 < a₀ →
        (∀ b ∈ B, ∃ (t₀ : ℝ) (p : ℂ[X]) (aR aL : ℂ), a₀ ≤ ‖aR - aL‖ ∧
          HasJump (fun t : ℝ => f ((b : Rd d) + t • e)) t₀ s γ δ C₀ p aR aL) →
        ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ k : ℕ, Approx f ε k →
          c * (Real.log (1 / ε) / Real.log (Real.log (1 / ε))) ^ (3 / 2 : ℝ) ≤ k := by
  obtain ⟨D, hD⟩ := error_lower_bound s hγ hγ1
  let D' := max 1 D
  have hD' : 1 ≤ D' := le_max_left _ _
  have hDpos : 0 < D' := zero_lt_one.trans_le hD'
  refine ⟨(1 / (6 * D')) ^ (3 / 2 : ℝ) / 2, by positivity, ?_⟩
  intro d f hf e B δ C₀ a₀ he hB hBpos hδ hδ1 hC₀ ha₀ hj
  obtain ⟨n, hn⟩ := (Measure.exists_measure_inter_spanningSets_pos B).2 hBpos
  let B' := B ∩ spanningSets volume n
  have hB'm : MeasurableSet B' := hB.inter (measurableSet_spanningSets _ _)
  have hB'fin : volume B' < ∞ :=
    (measure_mono inter_subset_right).trans_lt (measure_spanningSets_lt_top _ _)
  let N := (eLpNorm f 2 volume).toReal + 1
  have hN : 0 < N := by dsimp [N]; positivity
  let M := N / Real.sqrt (volume B').toReal
  have hM : 0 < M := div_pos hN (Real.sqrt_pos.mpr (ENNReal.toReal_pos hn.ne' hB'fin.ne))
  obtain ⟨K, hK⟩ := hD δ C₀ a₀ hδ hδ1 hC₀ ha₀
  obtain ⟨ε₀, hε₀, hcount⟩ := count_from_error hD' K M hM
  refine ⟨ε₀, hε₀, fun ε hε hlt k happ => hcount ε hε hlt k ?_⟩
  obtain ⟨c, A, b, _, happ⟩ := happ
  let u := fun x => f x - ∑ j, c j * gaussian (A j) (b j) x
  have hsmall : eLpNorm u 2 volume < ENNReal.ofReal (ε * N) := by
    rw [ENNReal.ofReal_mul hε.le]
    exact happ.trans_lt ((ENNReal.mul_lt_mul_iff_right (ENNReal.ofReal_pos.mpr hε).ne'
      ENNReal.ofReal_ne_top).2 (norm_lt_ofReal_succ hf))
  obtain ⟨y, hy, hline⟩ := exists_line_error he hB'm hn hB'fin (mul_pos hε hN) hsmall
  obtain ⟨t₀, p, aR, aL, ha, hjy⟩ := hj y hy.1
  choose q hq hqeval using fun j => gaussian_on_line (A j) (b j) (y : Rd d) e
  have hb : eLpNorm (fun t => f ((y : Rd d) + t • e) - expSum c q t) 2 volume ≤
      ENNReal.ofReal (ε * M) := by
    simpa only [u, hqeval, expSum, M, mul_div_assoc] using hline
  exact (exp_error_mono (le_max_right 1 D) k).trans
    (jump_error_bound hδ1 hK hjy ha c q hq (mul_pos hε hM).le hb)

end GaussianCount
