import GaussianClosure.Main

/-!
# Limits are real analytic

The limit `f` of the main theorem satisfies `Q f = H` a.e. on `I` with a nonzero polynomial `Q` and an
entire function `H` (`exists_entire_of_tendsto_expSum`); since `f` is locally integrable, the quotient
`H / Q` has no poles on `I`, so `f` agrees a.e. on `I` with a real analytic function
(`exists_analyticOnNhd_of_tendsto_expSum`).  In particular, if `f` vanishes on a set of positive measure,
then `f = 0` a.e. on `I` (`ae_eq_zero_of_tendsto_expSum_of_measure_ne_zero`).
-/

open MeasureTheory Filter Topology Set Function Polynomial
open scoped ContDiff

noncomputable section

namespace GaussianClosure

variable {I : Set ℝ}

lemma Differentiable.continuous_ofReal {H : ℂ → ℂ} (hH : Differentiable ℂ H) :
    Continuous fun x : ℝ => H x :=
  hH.continuous.comp Complex.continuous_ofReal

lemma differentiable_polyEval (r : ℂ[X]) : Differentiable ℂ fun z : ℂ => r.eval z :=
  r.differentiable

/-- One step: if `T ∘ (α ∂ - r)ᵗ` is given by an entire function and `α ≠ 0`, then so is `T`.
(`T` is any linear functional on test functions.) -/
lemma exists_entire_of_comp_adj {m : ℕ} (hIo : IsOpen I) (hI : I.OrdConnected) (hIn : I.Nonempty)
    {v : Par m} (hv : v.1 ≠ 0) {T : testSpace I →ₗ[ℂ] ℂ} {G : ℂ → ℂ} (hG : Differentiable ℂ G)
    (hT : ∀ φ, T (adj v φ) = ∫ x : ℝ, G x * φ.1 x) :
    ∃ H : ℂ → ℂ, Differentiable ℂ H ∧ ∀ φ, T φ = ∫ x : ℝ, H x * φ.1 x := by
  obtain ⟨R, hR⟩ := exists_antiderivative (C v.1⁻¹ * toPoly v.2)
  have hRe : ∀ z : ℂ, v.1 * (derivative R).eval z = (toPoly v.2).eval z := by
    intro z
    rw [hR, eval_mul, eval_C, ← mul_assoc, mul_inv_cancel₀ hv, one_mul]
  -- an entire solution `H₀` of `α H₀' - r H₀ = G`
  have hE : Differentiable ℂ fun z : ℂ => Complex.exp (R.eval z) := R.differentiable.cexp
  have hg : Differentiable ℂ fun z : ℂ => v.1⁻¹ * (Complex.exp (-(R.eval z)) * G z) :=
    (R.differentiable.neg.cexp.mul hG).const_mul _
  obtain ⟨W, hW⟩ := hg.isExactOn_univ
  have hW' : ∀ z, HasDerivAt W (v.1⁻¹ * (Complex.exp (-(R.eval z)) * G z)) z := fun z =>
    hW z (mem_univ z)
  set H₀ : ℂ → ℂ := fun z => Complex.exp (R.eval z) * W z with hH₀
  set H₁ : ℂ → ℂ := fun z => Complex.exp (R.eval z) * (derivative R).eval z * W z
    + Complex.exp (R.eval z) * (v.1⁻¹ * (Complex.exp (-(R.eval z)) * G z)) with hH₁
  have hd : ∀ z, HasDerivAt H₀ (H₁ z) z := fun z => ((R.hasDerivAt z).cexp).mul (hW' z)
  have hH₀d : Differentiable ℂ H₀ := fun z => (hd z).differentiableAt
  have hW'd : Differentiable ℂ W := fun z => (hW' z).differentiableAt
  have hH₁d : Differentiable ℂ H₁ :=
    ((hE.mul (derivative R).differentiable).mul hW'd).add (hE.mul hg)
  have hode : ∀ z, v.1 * H₁ z - (toPoly v.2).eval z * H₀ z = G z := by
    intro z
    have h1 : Complex.exp (R.eval z) * Complex.exp (-(R.eval z)) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    have h2 : v.1 * v.1⁻¹ = 1 := mul_inv_cancel₀ hv
    rw [← hRe z]
    simp only [hH₁, hH₀]
    linear_combination (G z) * h1 + (Complex.exp (R.eval z) * Complex.exp (-(R.eval z)) * G z) * h2
  have lc : ∀ {F : ℂ → ℂ}, Differentiable ℂ F → LocallyIntegrableOn (fun x : ℝ => F x) I := fun hF =>
    (Differentiable.continuous_ofReal hF).locallyIntegrable.locallyIntegrableOn I
  -- integration by parts
  have hibp : ∀ φ : testSpace I, ∫ x : ℝ, H₀ x * (adj v φ).1 x = ∫ x : ℝ, G x * φ.1 x := by
    intro φ
    have i1 : Integrable (fun x : ℝ => H₀ x * deriv φ.1 x) := integrable_mul_test (lc hH₀d) (D φ)
    have i2 : Integrable (fun x : ℝ => H₁ x * φ.1 x) := integrable_mul_test (lc hH₁d) φ
    have i3 : Integrable (fun x : ℝ => H₀ x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) :=
      integrable_mul_test (lc hH₀d) (mulPoly (toPoly v.2) φ)
    have ibp : ∫ x : ℝ, H₀ x * deriv φ.1 x = -∫ x : ℝ, H₁ x * φ.1 x :=
      integral_mul_deriv_eq_deriv_mul_of_integrable
        (fun x _ => (hd x).comp_ofReal)
        (fun x _ => (testSpace.differentiable φ x).hasDerivAt) i1 i2
        (integrable_mul_test (lc hH₀d) φ)
    calc ∫ x : ℝ, H₀ x * (adj v φ).1 x
        = ∫ x : ℝ, (-v.1 * (H₀ x * deriv φ.1 x) - H₀ x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) := by
          congr 1; ext x; rw [adj_apply]; ring
      _ = -v.1 * (∫ x : ℝ, H₀ x * deriv φ.1 x)
            - ∫ x : ℝ, H₀ x * ((toPoly v.2).eval (x : ℂ) * φ.1 x) := by
          rw [integral_sub (i1.const_mul _) i3, integral_const_mul]
      _ = v.1 * (∫ x : ℝ, H₁ x * φ.1 x) - ∫ x : ℝ, H₀ x * ((toPoly v.2).eval (x : ℂ) * φ.1 x) := by
          rw [ibp]; ring
      _ = ∫ x : ℝ, (v.1 * (H₁ x * φ.1 x) - H₀ x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) := by
          rw [integral_sub (i2.const_mul _) i3, integral_const_mul]
      _ = ∫ x : ℝ, G x * φ.1 x := by
          congr 1; ext x; rw [← hode x]; ring
  -- the remaining functional is a multiple of `exp R`
  obtain ⟨e, -, he⟩ := solve_one_explicit hI hIo hIn (Subset.refl I) hv hR
  set c : ℂ := T e - ∫ x : ℝ, H₀ x * e.1 x with hc
  refine ⟨fun z => H₀ z + c * Complex.exp (R.eval z), hH₀d.add (hE.const_mul c), fun ψ => ?_⟩
  obtain ⟨φ, hφ⟩ := he ψ
  set K : ℂ := ∫ x : ℝ, Complex.exp (R.eval (x : ℂ)) * ψ.1 x with hK
  have hψ : ψ = adj v φ + K • e := by rw [hφ]; abel
  have j1 : Integrable (fun x : ℝ => H₀ x * ψ.1 x) := integrable_mul_test (lc hH₀d) ψ
  have j2 : Integrable (fun x : ℝ => Complex.exp (R.eval (x : ℂ)) * ψ.1 x) :=
    integrable_mul_test (lc hE) ψ
  have j3 : Integrable (fun x : ℝ => H₀ x * (adj v φ).1 x) := integrable_mul_test (lc hH₀d) (adj v φ)
  have j4 : Integrable (fun x : ℝ => H₀ x * e.1 x) := integrable_mul_test (lc hH₀d) e
  have h1 : ∫ x : ℝ, H₀ x * ψ.1 x
      = (∫ x : ℝ, H₀ x * (adj v φ).1 x) + K * ∫ x : ℝ, H₀ x * e.1 x := by
    rw [← integral_const_mul, ← integral_add j3 (j4.const_mul K)]
    congr 1
    ext x
    have : ψ.1 x = (adj v φ).1 x + K * e.1 x := by
      conv_lhs => rw [hψ]
      rfl
    rw [this]; ring
  have h2 : T ψ = (∫ x : ℝ, G x * φ.1 x) + K * T e := by
    conv_lhs => rw [hψ]
    rw [map_add, map_smul, hT, smul_eq_mul]
  have h3 : ∫ x : ℝ, (H₀ x + c * Complex.exp (R.eval (x : ℂ))) * ψ.1 x
      = (∫ x : ℝ, H₀ x * ψ.1 x) + c * K := by
    rw [hK, ← integral_const_mul, ← integral_add j1 (j2.const_mul c)]
    congr 1
    ext x
    ring
  rw [h2, h3, h1, hibp φ, hc]
  ring

/-- The same for a product of operators with nonzero leading coefficients. -/
lemma exists_entire_of_comp_prod {k m : ℕ} (hIo : IsOpen I) (hI : I.OrdConnected) (hIn : I.Nonempty)
    {v : Fin k → Par m} (l : List (Fin k)) (hl : ∀ j ∈ l, (v j).1 ≠ 0) :
    ∀ (T : testSpace I →ₗ[ℂ] ℂ) (G : ℂ → ℂ), Differentiable ℂ G →
      (∀ φ, T ((l.map fun j => adj (v j)).prod φ) = ∫ x : ℝ, G x * φ.1 x) →
      ∃ H : ℂ → ℂ, Differentiable ℂ H ∧ ∀ φ, T φ = ∫ x : ℝ, H x * φ.1 x := by
  induction l with
  | nil => exact fun T G hG hT => ⟨G, hG, fun φ => by simpa using hT φ⟩
  | cons j l ih =>
    intro T G hG hT
    obtain ⟨H', hH', h'⟩ := ih (fun i hi => hl i (List.mem_cons_of_mem _ hi)) (T ∘ₗ adj (v j)) G hG
      fun φ => by simpa using hT φ
    exact exists_entire_of_comp_adj hIo hI hIn (hl j List.mem_cons_self) hH' fun φ => h' φ

/-- **The limit times a polynomial is entire.** -/
theorem exists_entire_of_tendsto_expSum {k m s : ℕ} (hIo : IsOpen I) (hI : I.OrdConnected)
    (p P : ℕ → Fin k → ℂ[X]) (hp : ∀ n j, (p n j).natDegree ≤ m) (hP : ∀ n j, (P n j).natDegree ≤ s)
    {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    (hlim : ∀ φ : ℝ → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ I →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * φ x) atTop (𝓝 (∫ x, f x * φ x))) :
    ∃ (Q : ℂ[X]) (H : ℂ → ℂ), Q ≠ 0 ∧ Differentiable ℂ H ∧
      ∀ᵐ x : ℝ, x ∈ I → Q.eval (x : ℂ) * f x = H x := by
  rcases I.eq_empty_or_nonempty with hIe | hIn
  · exact ⟨1, fun _ => 0, one_ne_zero, differentiable_const _, by simp [hIe]⟩
  obtain ⟨u, l, Q, hl, hQ, h⟩ := exists_limit_equation p P hp hP hf hlim
  obtain ⟨H, hH, hrep⟩ := exists_entire_of_comp_prod hIo hI hIn l hl (lam f hf ∘ₗ mulPoly Q)
    (fun _ => 0) (differentiable_const _) fun φ => by simpa using h φ
  exact ⟨Q, H, hQ, hH, ae_eq_of_lam_mulPoly_eq hIo hf Q (Differentiable.continuous_ofReal hH) hrep⟩

/-! ### No poles -/

lemma analyticAt_ofReal_of_differentiable {H : ℂ → ℂ} (hH : Differentiable ℂ H) (x : ℝ) :
    AnalyticAt ℝ (fun x : ℝ => H x) x := by
  have h1 : AnalyticAt ℝ H (x : ℂ) := (hH.analyticAt (x : ℂ)).restrictScalars
  exact h1.comp (Complex.ofRealCLM.analyticAt x)

/-- If `Q f = H` a.e. on `I` with `f` locally integrable, then `H` vanishes at the zeros of `Q` in `I`. -/
lemma eq_zero_of_poly_mul_ae_eq (hIo : IsOpen I) {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    {Q : ℂ[X]} (hQ : Q ≠ 0) {H : ℂ → ℂ} (hH : Differentiable ℂ H)
    (h : ∀ᵐ x : ℝ, x ∈ I → Q.eval (x : ℂ) * f x = H x) {x₀ : ℝ} (hx₀ : x₀ ∈ I)
    (hQ0 : Q.eval (x₀ : ℂ) = 0) : H x₀ = 0 := by
  by_contra hne
  obtain ⟨Q₁, hQ₁⟩ := dvd_iff_isRoot.2 hQ0
  -- a small interval around `x₀` in `I`
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hIo x₀ hx₀
  have hsub : Icc (x₀ - δ / 2) (x₀ + δ / 2) ⊆ I := fun x hx => hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> [linarith [hx.1]; linarith [hx.2]])
  have hab : x₀ - δ / 2 ≤ x₀ + δ / 2 := by linarith
  set F : ℝ → ℂ := fun x => H x / Q.eval (x : ℂ) with hF
  have hFint : IntervalIntegrable F volume (x₀ - δ / 2) (x₀ + δ / 2) := by
    have h1 : IntegrableOn f (Icc (x₀ - δ / 2) (x₀ + δ / 2)) :=
      hf.integrableOn_compact_subset hsub isCompact_Icc
    have h2 : IntegrableOn F (Icc (x₀ - δ / 2) (x₀ + δ / 2)) := by
      refine h1.congr ?_
      rw [EventuallyEq, ae_restrict_iff' measurableSet_Icc]
      filter_upwards [h, ae_eval_ne_zero hQ] with x hx hx' hxI
      rw [hF]
      simp only
      rw [← hx (hsub hxI), mul_div_cancel_left₀ _ hx']
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact h2
  refine not_intervalIntegrable_of_sub_inv_isBigO_punctured (c := x₀) ?_ (by linarith) ?_ hFint
  · -- `1 / (x - x₀) = F x * (Q₁ x / H x)` near `x₀`
    have hcont : ContinuousAt (fun x : ℝ => Q₁.eval (x : ℂ) / H x) x₀ :=
      (continuous_polyEval Q₁).continuousAt.div (Differentiable.continuous_ofReal hH).continuousAt hne
    have hb : (fun x : ℝ => Q₁.eval (x : ℂ) / H x) =O[𝓝[≠] x₀] fun _ => (1 : ℂ) :=
      (hcont.tendsto.mono_left nhdsWithin_le_nhds).isBigO_one ℂ
    have hfin : ∀ᶠ x : ℝ in 𝓝[≠] x₀, Q.eval (x : ℂ) ≠ 0 := by
      have hs : {x : ℝ | Q.eval (x : ℂ) = 0}.Finite := by
        have : {x : ℝ | Q.eval (x : ℂ) = 0}
            = (fun x : ℝ => (x : ℂ)) ⁻¹' (Q.roots.toFinset : Set ℂ) := by
          ext x
          simp [hQ]
        rw [this]
        exact Q.roots.toFinset.finite_toSet.preimage Complex.ofReal_injective.injOn
      have := (hs.subset (sdiff_subset (t := {x₀}))).isClosed.isOpen_compl.mem_nhds
        (x := x₀) (by simp)
      filter_upwards [nhdsWithin_le_nhds this, self_mem_nhdsWithin] with x hx hx'
      intro h0
      exact hx ⟨h0, hx'⟩
    have hHne : ∀ᶠ x : ℝ in 𝓝[≠] x₀, H (x : ℂ) ≠ 0 :=
      nhdsWithin_le_nhds ((Differentiable.continuous_ofReal hH).continuousAt.eventually_ne hne)
    have h1 : (fun x : ℝ => F x * (Q₁.eval (x : ℂ) / H x)) =O[𝓝[≠] x₀] fun x => F x := by
      simpa using (Asymptotics.isBigO_refl F (𝓝[≠] x₀)).mul hb
    refine Asymptotics.IsBigO.of_norm_left (h1.norm_left.congr' ?_ EventuallyEq.rfl)
    · filter_upwards [hfin, hHne, self_mem_nhdsWithin] with x hx1 hx2 hx3
      have hx4 : ((x : ℂ) - x₀) ≠ 0 := by
        rw [sub_ne_zero]; exact_mod_cast hx3
      have hQx : Q.eval (x : ℂ) = ((x : ℂ) - x₀) * Q₁.eval (x : ℂ) := by rw [hQ₁]; simp
      have hQ1x : Q₁.eval (x : ℂ) ≠ 0 := fun h0 => hx1 (by rw [hQx, h0, mul_zero])
      have : F x * (Q₁.eval (x : ℂ) / H x) = (((x - x₀)⁻¹ : ℝ) : ℂ) := by
        rw [hF]
        simp only
        rw [hQx]
        push_cast
        field_simp
      rw [this, Complex.norm_real]
  · rw [uIcc_of_le hab]
    exact ⟨by linarith, by linarith⟩

lemma exists_analyticOnNhd_of_poly_mul (hIo : IsOpen I) {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I) :
    ∀ (n : ℕ) (Q : ℂ[X]) (H : ℂ → ℂ), Q.natDegree = n → Q ≠ 0 → Differentiable ℂ H →
      (∀ᵐ x : ℝ, x ∈ I → Q.eval (x : ℂ) * f x = H x) →
      ∃ g : ℝ → ℂ, AnalyticOnNhd ℝ g I ∧ ∀ᵐ x : ℝ, x ∈ I → f x = g x := by
  intro n
  induction n with
  | zero =>
    intro Q H hn hQ hH h
    obtain ⟨c, hc⟩ := natDegree_eq_zero.1 hn
    have hc0 : c ≠ 0 := fun h0 => hQ (by rw [← hc, h0, C_0])
    refine ⟨fun x => c⁻¹ * H x,
      fun x _ => analyticAt_const.mul (analyticAt_ofReal_of_differentiable hH x), ?_⟩
    filter_upwards [h] with x hx hxI
    rw [← hx hxI, ← hc, eval_C, inv_mul_cancel_left₀ hc0]
  | succ n ih =>
    intro Q H hn hQ hH h
    by_cases hz : ∃ x₀ ∈ I, Q.eval ((x₀ : ℝ) : ℂ) = 0
    · obtain ⟨x₀, hx₀, hQ0⟩ := hz
      have hH0 := eq_zero_of_poly_mul_ae_eq hIo hf hQ hH h hx₀ hQ0
      obtain ⟨Q₁, hQ₁⟩ := dvd_iff_isRoot.2 hQ0
      have hQ₁0 : Q₁ ≠ 0 := fun h0 => hQ (by rw [hQ₁, h0, mul_zero])
      have hdeg : Q₁.natDegree = n := by
        have := hn
        rw [hQ₁, natDegree_mul (X_sub_C_ne_zero _) hQ₁0, natDegree_X_sub_C] at this
        omega
      have hH₁ : Differentiable ℂ (dslope H (x₀ : ℂ)) := by
        rw [← differentiableOn_univ, Complex.differentiableOn_dslope univ_mem]
        exact hH.differentiableOn
      refine ih Q₁ (dslope H (x₀ : ℂ)) hdeg hQ₁0 hH₁ ?_
      have hne : ∀ᵐ x : ℝ, x ≠ x₀ := by
        rw [ae_iff]
        simp
      filter_upwards [h, hne] with x hx hx' hxI
      have hx4 : ((x : ℂ) - x₀) ≠ 0 := by
        rw [sub_ne_zero]; exact_mod_cast hx'
      have e1 : ((x : ℂ) - x₀) * dslope H (x₀ : ℂ) x = H x := by
        have := sub_smul_dslope H (x₀ : ℂ) (x : ℂ)
        rw [smul_eq_mul, hH0, sub_zero] at this
        exact this
      have e2 := hx hxI
      rw [hQ₁, ← e1] at e2
      simp only [eval_mul, eval_sub, eval_X, eval_C] at e2
      rw [mul_assoc] at e2
      exact mul_left_cancel₀ hx4 e2
    · push Not at hz
      refine ⟨fun x => H x / Q.eval (x : ℂ), fun x hx =>
        (analyticAt_ofReal_of_differentiable hH x).div
          (analyticAt_ofReal_of_differentiable Q.differentiable x) (hz x hx), ?_⟩
      filter_upwards [h] with x hx hxI
      rw [← hx hxI, mul_div_cancel_left₀ _ (hz x hxI)]

/-- **The limit is real analytic.**  Under the assumptions of the main theorem (but with no assumption
on the zeros of `f`), `f` agrees a.e. on `I` with a function that is real analytic on `I`. -/
theorem exists_analyticOnNhd_of_tendsto_expSum {k m s : ℕ} (hIo : IsOpen I) (hI : I.OrdConnected)
    (p P : ℕ → Fin k → ℂ[X]) (hp : ∀ n j, (p n j).natDegree ≤ m) (hP : ∀ n j, (P n j).natDegree ≤ s)
    {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    (hlim : ∀ φ : ℝ → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ I →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * φ x) atTop (𝓝 (∫ x, f x * φ x))) :
    ∃ g : ℝ → ℂ, AnalyticOnNhd ℝ g I ∧ ∀ᵐ x : ℝ, x ∈ I → f x = g x := by
  obtain ⟨Q, H, hQ, hH, h⟩ := exists_entire_of_tendsto_expSum hIo hI p P hp hP hf hlim
  exact exists_analyticOnNhd_of_poly_mul hIo hf _ Q H rfl hQ hH h

/-- An entire function that vanishes a.e. on a set of real numbers of positive measure is zero. -/
lemma eq_zero_of_ae_eq_zero {H : ℂ → ℂ} (hH : Differentiable ℂ H) {Z : Set ℝ} (hZ : volume Z ≠ 0)
    (h : ∀ᵐ x : ℝ, x ∈ Z → H x = 0) (x : ℝ) : H x = 0 := by
  by_contra hx
  have ha : AnalyticOnNhd ℝ (fun x : ℝ => H x) univ := fun x _ => analyticAt_ofReal_of_differentiable hH x
  have h1 := ha.preimage_zero_mem_codiscrete (x := x) hx
  have h2 : ∀ᵐ y : ℝ, H y ≠ 0 := by
    have := ae_restrict_le_codiscreteWithin (μ := (volume : Measure ℝ)) MeasurableSet.univ h1
    rwa [Measure.restrict_univ] at this
  apply hZ
  rw [measure_eq_zero_iff_ae_notMem]
  filter_upwards [h, h2] with y hy1 hy2 hy3
  exact hy2 (hy1 hy3)

/-- **Main theorem, with a set of positive measure.**  Under the assumptions of the main theorem, if
`f` vanishes a.e. on a set `Z ⊆ I` of positive measure, then `f` vanishes a.e. on `I`. -/
theorem ae_eq_zero_of_tendsto_expSum_of_measure_ne_zero {k m s : ℕ} (hIo : IsOpen I)
    (hI : I.OrdConnected) {Z : Set ℝ} (hZI : Z ⊆ I) (hZ : volume Z ≠ 0)
    (p P : ℕ → Fin k → ℂ[X]) (hp : ∀ n j, (p n j).natDegree ≤ m) (hP : ∀ n j, (P n j).natDegree ≤ s)
    {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    (hlim : ∀ φ : ℝ → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ I →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * φ x) atTop (𝓝 (∫ x, f x * φ x)))
    (hfZ : ∀ᵐ x, x ∈ Z → f x = 0) :
    ∀ᵐ x, x ∈ I → f x = 0 := by
  obtain ⟨Q, H, hQ, hH, h⟩ := exists_entire_of_tendsto_expSum hIo hI p P hp hP hf hlim
  have hH0 : ∀ x : ℝ, H x = 0 := eq_zero_of_ae_eq_zero hH hZ (by
    filter_upwards [h, hfZ] with x h1 h2 hxZ
    rw [← h1 (hZI hxZ), h2 hxZ, mul_zero])
  filter_upwards [h, ae_eval_ne_zero hQ] with x h1 h2 hxI
  have := h1 hxI
  rw [hH0 x] at this
  exact (mul_eq_zero.1 this).resolve_left h2

end GaussianClosure
