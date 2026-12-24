import GaussianClosure.Basic

/-!
# The main theorem and its consequence for sums of Gaussians
-/

open MeasureTheory Filter Topology Set Function Polynomial
open scoped ContDiff

noncomputable section

namespace GaussianClosure

variable {I : Set ℝ}

/-! ### The operators that lose their derivative term -/

lemma mulPoly_mul (a b : ℂ[X]) :
    (mulPoly a * mulPoly b : Module.End ℂ (testSpace I)) = mulPoly (a * b) := by
  ext φ x
  simp [mul_assoc]

lemma mulPoly_one : (mulPoly 1 : Module.End ℂ (testSpace I)) = 1 := by
  ext φ x
  simp

lemma prod_adj_degenerate {k m : ℕ} {v : Fin k → Par m} (hv : ∀ j, v j ≠ 0) (l : List (Fin k))
    (hl : ∀ j ∈ l, (v j).1 = 0) :
    ∃ Q : ℂ[X], Q ≠ 0 ∧ ((l.map fun j => adj (v j)).prod : Module.End ℂ (testSpace I)) = mulPoly Q := by
  induction l with
  | nil => exact ⟨1, one_ne_zero, by simp [mulPoly_one]⟩
  | cons j l ih =>
    obtain ⟨Q, hQ, h⟩ := ih fun i hi => hl i (List.mem_cons_of_mem _ hi)
    have h0 : (v j).1 = 0 := hl j List.mem_cons_self
    have h2 : (v j).2 ≠ 0 := fun h2 => hv j (Prod.ext h0 h2)
    refine ⟨-toPoly (v j).2 * Q, mul_ne_zero (neg_ne_zero.2 (toPoly_ne_zero h2)) hQ, ?_⟩
    rw [List.map_cons, List.prod_cons, h, adj_eq_mulPoly h0, mulPoly_mul]

/-! ### The dual equation -/

/-- A polynomial antiderivative. -/
lemma exists_antiderivative (r : ℂ[X]) : ∃ R : ℂ[X], derivative R = r := by
  refine ⟨∑ n ∈ r.support, C (r.coeff n / (n + 1)) * X ^ (n + 1), ?_⟩
  conv_rhs => rw [r.as_sum_support_C_mul_X_pow]
  rw [derivative_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  have hn : ((n : ℂ) + 1) ≠ 0 := Nat.cast_add_one_ne_zero n
  rw [derivative_C_mul_X_pow, Nat.add_sub_cancel]
  push_cast
  rw [div_mul_cancel₀ _ hn]

/-- A smooth function with compact support in an interval and integral zero has a smooth
antiderivative with compact support in that interval. -/
lemma exists_compact_antiderivative (hI : I.OrdConnected) {h : ℝ → ℂ} (h1 : ContDiff ℝ ∞ h)
    (h2 : HasCompactSupport h) (h3 : tsupport h ⊆ I) (h0 : ∫ x, h x = 0) :
    ∃ G : testSpace I, ∀ x, HasDerivAt G.1 (h x) x := by
  rcases (tsupport h).eq_empty_or_nonempty with he | hne
  · have : h = 0 := tsupport_eq_empty_iff.1 he
    refine ⟨0, fun x => ?_⟩
    rw [this]
    exact hasDerivAt_const x (0 : ℂ)
  obtain ⟨a, ha, ha'⟩ := h2.exists_isLeast hne
  obtain ⟨b, hb, hb'⟩ := h2.exists_isGreatest hne
  have hc : Continuous h := h1.continuous
  have hzl : ∀ x, x < a → h x = 0 := fun x hx =>
    image_eq_zero_of_notMem_tsupport fun hx' => not_lt.2 (ha' hx') hx
  have hzr : ∀ x, b < x → h x = 0 := fun x hx =>
    image_eq_zero_of_notMem_tsupport fun hx' => not_lt.2 (hb' hx') hx
  set G : ℝ → ℂ := fun x => ∫ t in Iic x, h t with hG
  have hint : Integrable h := hc.integrable_of_hasCompactSupport h2
  have hd : ∀ x, HasDerivAt G (h x) x := by
    intro x
    have hE : G = fun y => (∫ t in Iic x, h t) + ∫ t in x..y, h t := by
      ext y
      rw [intervalIntegral.integral_Iic_sub_Iic hint.integrableOn hint.integrableOn |>.symm]
      ring
    rw [hE]
    simpa using (intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable x x)
      hc.aestronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt).const_add
        (∫ t in Iic x, h t)
  have hGl : ∀ x, x < a → G x = 0 := by
    intro x hx
    refine setIntegral_eq_zero_of_forall_eq_zero fun t ht => hzl t (lt_of_le_of_lt ht hx)
  have hGr : ∀ x, b < x → G x = 0 := by
    intro x hx
    have : G x = ∫ t, h t := by
      refine setIntegral_eq_integral_of_forall_compl_eq_zero fun t ht => ?_
      exact hzr t (hx.trans (not_le.1 ht))
    rw [this, h0]
  have hsupp : tsupport G ⊆ Icc a b := by
    refine closure_minimal (fun x hx => ?_) isClosed_Icc
    by_contra hx'
    rw [mem_Icc, not_and_or, not_le, not_le] at hx'
    exact hx (hx'.elim (hGl x) (hGr x))
  have hsm : ContDiff ℝ ∞ G := by
    rw [contDiff_infty_iff_deriv]
    refine ⟨fun x => (hd x).differentiableAt, ?_⟩
    have : deriv G = h := funext fun x => (hd x).deriv
    rw [this]
    exact h1
  exact ⟨⟨G, hsm, isCompact_Icc.of_isClosed_subset (isClosed_tsupport G) hsupp,
    hsupp.trans (hI.out (h3 ha) (h3 hb))⟩, hd⟩

/-- Solvability of the transposed equation, explicit form: there is one test function `e`, supported
in `J`, such that `ψ - (∫ exp R * ψ) • e` is in the range of the transposed operator for every test
function `ψ`.  Here `R` is a polynomial with `R' = α⁻¹ r`. -/
lemma solve_one_explicit {m : ℕ} (hI : I.OrdConnected) {J : Set ℝ} (hJo : IsOpen J)
    (hJn : J.Nonempty) (hJI : J ⊆ I) {v : Par m} (hv : v.1 ≠ 0) {R : ℂ[X]}
    (hR : derivative R = C v.1⁻¹ * toPoly v.2) :
    ∃ e : testSpace I, tsupport e.1 ⊆ J ∧ ∀ ψ : testSpace I, ∃ φ : testSpace I,
      adj v φ = ψ - (∫ x : ℝ, Complex.exp (R.eval (x : ℂ)) * ψ.1 x) • e := by
  have hRe : ∀ x : ℝ, v.1 * (derivative R).eval (x : ℂ) = (toPoly v.2).eval (x : ℂ) := by
    intro x
    rw [hR, eval_mul, eval_C, ← mul_assoc, mul_inv_cancel₀ hv, one_mul]
  -- the weights `e⁺ = exp R` and `e⁻ = exp (-R)`
  set ep : ℝ → ℂ := fun x => Complex.exp (R.eval (x : ℂ)) with hep
  set en : ℝ → ℂ := fun x => Complex.exp (-(R.eval (x : ℂ))) with hen
  have epen : ∀ x, ep x * en x = 1 := fun x => by
    simp only [hep, hen]; rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  have epd : ContDiff ℝ ∞ ep := (contDiff_polyEval R).cexp
  have end' : ContDiff ℝ ∞ en := (contDiff_polyEval R).neg.cexp
  have enD : ∀ x : ℝ, HasDerivAt en (-((derivative R).eval (x : ℂ)) * en x) x := fun x => by
    have := (hasDerivAt_polyEval R x).neg.cexp
    simpa [hen, mul_comm] using this
  -- a bump in `J`
  obtain ⟨x₀, hx₀⟩ := hJn
  obtain ⟨χ, hχs, hχc, hχd, hχr, hχ1⟩ := exists_contDiff_tsupport_subset (n := ⊤) (hJo.mem_nhds hx₀)
  have hχn : ∀ x, 0 ≤ χ x := fun x => (hχr ⟨x, rfl⟩).1
  have hχi : 0 < ∫ x, χ x := by
    refine hχd.continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero hχc hχn (x := x₀) ?_
    rw [hχ1]; exact one_ne_zero
  set M : ℂ := ((∫ x, χ x : ℝ) : ℂ) with hM
  have hM0 : M ≠ 0 := by rw [hM]; exact_mod_cast hχi.ne'
  have hχC : ContDiff ℝ ∞ (fun x => (χ x : ℂ)) := Complex.ofRealCLM.contDiff.comp hχd
  have hχsupp : tsupport (fun x => M⁻¹ * (en x * (χ x : ℂ))) ⊆ tsupport χ := by
    refine closure_mono fun x hx => ?_
    simp only [mem_support, ne_eq, mul_eq_zero, not_or, Complex.ofReal_eq_zero] at hx
    exact hx.2.2
  have hχcs : HasCompactSupport (fun x => M⁻¹ * (en x * (χ x : ℂ))) :=
    hχc.isCompact.of_isClosed_subset (isClosed_tsupport _) hχsupp
  let e : testSpace I := ⟨fun x => M⁻¹ * (en x * (χ x : ℂ)),
    contDiff_const.mul (end'.mul hχC), hχcs, hχsupp.trans (hχs.trans hJI)⟩
  refine ⟨e, hχsupp.trans hχs, fun ψ => ?_⟩
  set K : ℂ := ∫ x : ℝ, ep x * ψ.1 x with hK
  -- `h = e⁺ (ψ - K e)` has integral zero
  let h : ℝ → ℂ := fun x => ep x * (ψ - K • e).1 x
  have hh1 : ContDiff ℝ ∞ h := epd.mul (ψ - K • e).2.1
  have hh2 : HasCompactSupport h := (ψ - K • e).2.2.1.mul_left
  have hh3 : tsupport h ⊆ I := tsupport_mul_subset_right.trans (ψ - K • e).2.2.2
  have hh0 : ∫ x, h x = 0 := by
    have i1 : Integrable (fun x => ep x * ψ.1 x) :=
      (epd.continuous.mul ψ.2.1.continuous).integrable_of_hasCompactSupport ψ.2.2.1.mul_left
    have i2 : Integrable (fun x => K * M⁻¹ * (χ x : ℂ)) :=
      ((hχd.continuous.integrable_of_hasCompactSupport hχc).ofReal).const_mul _
    have : h = fun x => ep x * ψ.1 x - K * M⁻¹ * (χ x : ℂ) := by
      ext x
      have hx := epen x
      change ep x * (ψ.1 x - K * (M⁻¹ * (en x * (χ x : ℂ)))) = _
      linear_combination (-(K * M⁻¹) * (χ x : ℂ)) * hx
    have hMi : ∫ x, (χ x : ℂ) = M := integral_complex_ofReal
    rw [this, integral_sub i1 i2, integral_const_mul, hMi, ← hK, inv_mul_cancel_right₀ hM0, sub_self]
  obtain ⟨G, hG⟩ := exists_compact_antiderivative hI hh1 hh2 hh3 hh0
  -- `φ = -α⁻¹ e⁻ G`
  have hφ1 : ContDiff ℝ ∞ (fun x => -v.1⁻¹ * (en x * G.1 x)) := contDiff_const.mul (end'.mul G.2.1)
  have hφ2 : tsupport (fun x => -v.1⁻¹ * (en x * G.1 x)) ⊆ tsupport G.1 := by
    refine closure_mono fun x hx => ?_
    simp only [mem_support, ne_eq, mul_eq_zero, not_or] at hx
    exact hx.2.2
  have hφ3 : HasCompactSupport (fun x => -v.1⁻¹ * (en x * G.1 x)) :=
    G.2.2.1.isCompact.of_isClosed_subset (isClosed_tsupport _) hφ2
  let φ : testSpace I := ⟨fun x => -v.1⁻¹ * (en x * G.1 x), hφ1, hφ3, hφ2.trans G.2.2.2⟩
  refine ⟨φ, ?_⟩
  ext x
  have hd : HasDerivAt φ.1
      (-v.1⁻¹ * (-((derivative R).eval (x : ℂ)) * en x * G.1 x + en x * h x)) x :=
    ((enD x).mul (hG x)).const_mul _
  rw [adj_apply, hd.deriv]
  have hx := epen x
  have hr := hRe x
  change -(v.1 * (-v.1⁻¹ * (-((derivative R).eval (x : ℂ)) * en x * G.1 x
    + en x * (ep x * (ψ - K • e).1 x)))) - (toPoly v.2).eval (x : ℂ) * (-v.1⁻¹ * (en x * G.1 x))
      = (ψ - K • e).1 x
  have hvi : v.1 * v.1⁻¹ = 1 := mul_inv_cancel₀ hv
  rw [← hr]
  linear_combination ((ψ - K • e).1 x) * hx + (ep x * en x * (ψ - K • e).1 x) * hvi

/-- Solvability of the transposed equation up to an error supported in `J`. -/
lemma solve_one {m : ℕ} (hI : I.OrdConnected) {J : Set ℝ} (hJo : IsOpen J) (hJn : J.Nonempty)
    (hJI : J ⊆ I) {v : Par m} (hv : v.1 ≠ 0) (ψ : testSpace I) :
    ∃ φ : testSpace I, tsupport (adj v φ - ψ).1 ⊆ J := by
  obtain ⟨R, hR⟩ := exists_antiderivative (C v.1⁻¹ * toPoly v.2)
  obtain ⟨e, he, h⟩ := solve_one_explicit hI hJo hJn hJI hv hR
  obtain ⟨φ, hφ⟩ := h ψ
  refine ⟨φ, Subset.trans (closure_mono fun x hx => ?_) he⟩
  rw [hφ] at hx
  intro h0
  apply hx
  simp [h0]

lemma tsupport_adj_subset {m : ℕ} (v : Par m) {J : Set ℝ} {w : testSpace I}
    (hw : tsupport w.1 ⊆ J) : tsupport (adj v w).1 ⊆ J := by
  refine Subset.trans (closure_minimal (fun x hx => ?_) (isClosed_tsupport w.1)) hw
  by_contra hx'
  apply hx
  have h1 : w.1 x = 0 := image_eq_zero_of_notMem_tsupport hx'
  have h2 : deriv w.1 x = 0 :=
    image_eq_zero_of_notMem_tsupport fun h => hx' (tsupport_deriv_subset h)
  rw [adj_apply, h1, h2]
  simp

lemma solve_list {k m : ℕ} (hI : I.OrdConnected) {J : Set ℝ} (hJo : IsOpen J) (hJn : J.Nonempty)
    (hJI : J ⊆ I) {v : Fin k → Par m} (l : List (Fin k)) (hl : ∀ j ∈ l, (v j).1 ≠ 0) :
    ∀ ψ : testSpace I, ∃ φ : testSpace I,
      tsupport ((l.map fun j => adj (v j)).prod φ - ψ).1 ⊆ J := by
  induction l with
  | nil =>
    refine fun ψ => ⟨ψ, ?_⟩
    have : tsupport (0 : ℝ → ℂ) = ∅ := tsupport_eq_empty_iff.2 rfl
    simp [this]
  | cons j l ih =>
    intro ψ
    obtain ⟨φ₁, h1⟩ := solve_one hI hJo hJn hJI (hl j List.mem_cons_self) ψ
    obtain ⟨φ, h2⟩ := ih (fun i hi => hl i (List.mem_cons_of_mem _ hi)) φ₁
    refine ⟨φ, ?_⟩
    have : ((List.map (fun j => adj (v j)) (j :: l)).prod φ - ψ : testSpace I)
        = adj (v j) ((l.map fun j => adj (v j)).prod φ - φ₁) + (adj (v j) φ₁ - ψ) := by
      rw [List.map_cons, List.prod_cons, Module.End.mul_apply, map_sub]
      abel
    rw [this]
    exact (tsupport_add _ _).trans (union_subset (tsupport_adj_subset _ h2) h1)

/-! ### The limit equation -/

/-- **The limit equation.**  Under the assumptions of the main theorem there are a nonzero polynomial
`Q` and first order operators `α ∂ - r` with `α ≠ 0` whose product annihilates `Q f` in the sense of
distributions on `I`.  (The factors that lose their derivative term are applied first; they give `Q`.) -/
lemma exists_limit_equation {k m s : ℕ} (p P : ℕ → Fin k → ℂ[X])
    (hp : ∀ n j, (p n j).natDegree ≤ m) (hP : ∀ n j, (P n j).natDegree ≤ s)
    {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    (hlim : ∀ φ : ℝ → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ I →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * φ x) atTop (𝓝 (∫ x, f x * φ x))) :
    ∃ (u : Fin k → Par m) (l : List (Fin k)) (Q : ℂ[X]), (∀ j ∈ l, (u j).1 ≠ 0) ∧ Q ≠ 0 ∧
      ∀ φ : testSpace I, lam f hf (mulPoly Q ((l.map fun j => adj (u j)).prod φ)) = 0 := by
  classical
  -- normalised parameters
  let w : ℕ → Fin k → Par m := fun n j => (1, fun i => (derivative (p n j)).coeff i)
  have hw : ∀ n j, w n j ≠ 0 := fun n j h => one_ne_zero (congrArg Prod.fst h : (1 : ℂ) = 0)
  let v : ℕ → Fin k → Par m := fun n j => ((‖w n j‖⁻¹ : ℝ) : ℂ) • w n j
  have hv1 : ∀ n j, ‖v n j‖ = 1 := by
    intro n j
    have h0 : ‖w n j‖ ≠ 0 := norm_ne_zero_iff.2 (hw n j)
    simp only [v, norm_smul, Complex.norm_real, norm_inv, norm_norm]
    exact inv_mul_cancel₀ h0
  have hvp : ∀ n j, toPoly (v n j).2 = C (v n j).1 * derivative (p n j) := by
    intro n j
    have hdeg : (derivative (p n j)).natDegree ≤ m :=
      (natDegree_derivative_le _).trans ((Nat.sub_le _ _).trans (hp n j))
    have e2 : (v n j).2 = ((‖w n j‖⁻¹ : ℝ) : ℂ) • (w n j).2 := rfl
    have e1 : (v n j).1 = ((‖w n j‖⁻¹ : ℝ) : ℂ) := by
      change ((‖w n j‖⁻¹ : ℝ) : ℂ) • (1 : ℂ) = _
      simp
    rw [e1, e2, toPoly_smul]
    congr 1
    exact toPoly_coeffs hdeg
  -- a convergent subsequence
  have hcomp : IsCompact (Set.univ.pi fun _ : Fin k => Metric.sphere (0 : Par m) 1) :=
    isCompact_univ_pi fun _ => isCompact_sphere _ _
  obtain ⟨u, hu, θ, hθ, hvu⟩ := hcomp.tendsto_subseq (x := v) fun n j _ => by
    simpa using hv1 n j
  have hu0 : ∀ j, u j ≠ 0 := by
    intro j h
    have : ‖u j‖ = 1 := by simpa using hu j (mem_univ j)
    rw [h, norm_zero] at this
    exact zero_ne_one this
  -- the atoms that lose the derivative term come first
  let js₀ := (Finset.univ.filter fun j => (u j).1 = 0).toList
  let js₁ := (Finset.univ.filter fun j => ¬ (u j).1 = 0).toList
  obtain ⟨d', hd'⟩ := blocks_append (m := m) js₀ js₁ s
  set l₀ := blocks m s js₀ with hl₀
  set l₁ := blocks m d' js₁ with hl₁
  have hcover : ∀ j, j ∈ js₀ ++ js₁ := by
    intro j
    by_cases h : (u j).1 = 0
    · exact List.mem_append_left _ (by simp [js₀, h])
    · exact List.mem_append_right _ (by simp [js₁, h])
  have hmem₀ : ∀ j ∈ l₀, (u j).1 = 0 := fun j hj => by
    have := mem_of_mem_blocks hj
    simpa [js₀] using this
  have hmem₁ : ∀ j ∈ l₁, (u j).1 ≠ 0 := fun j hj => by
    have := mem_of_mem_blocks hj
    simpa [js₁] using this
  -- the limit equation
  have hzero : ∀ φ : testSpace I,
      lam f hf (((l₀ ++ l₁).map fun j => adj (u j)).prod φ) = 0 := by
    intro φ
    have ht := tendsto_prod_adj
      (fun n => lam (expSum (P (θ n)) (p (θ n))) (locallyIntegrableOn_expSum _ _)) (lam f hf)
      (fun ψ => (hlim ψ.1 ψ.2.1 ψ.2.2.1 ψ.2.2.2).comp hθ.tendsto_atTop) hvu (l₀ ++ l₁) φ
    refine tendsto_nhds_unique ht (tendsto_const_nhds.congr fun n => ?_)
    symm
    change lam (expSum (P (θ n)) (p (θ n))) (locallyIntegrableOn_expSum _ _)
      (((l₀ ++ l₁).map fun j => adj (v (θ n) j)).prod φ) = 0
    rw [lam_prod_adj, lam_apply, ← hd',
      stepL_blocks (hvp (θ n)) (hp (θ n)) _ s (P (θ n)) (hP (θ n)) fun i => Or.inr (hcover i)]
    simp [expSum]
  obtain ⟨Q, hQ, hQl⟩ := prod_adj_degenerate (I := I) hu0 l₀ hmem₀
  have hzero' : ∀ φ : testSpace I,
      lam f hf (mulPoly Q ((l₁.map fun j => adj (u j)).prod φ)) = 0 := by
    intro φ
    have := hzero φ
    rwa [List.map_append, List.prod_append, Module.End.mul_apply, hQl] at this
  exact ⟨u, l₁, Q, hmem₁, hQ, hzero'⟩

/-- If `f Q` and a continuous function `H` agree as distributions on `I`, they agree a.e. on `I`. -/
lemma ae_eq_of_lam_mulPoly_eq (hIo : IsOpen I) {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I) (Q : ℂ[X])
    {H : ℝ → ℂ} (hH : Continuous H)
    (h : ∀ ψ : testSpace I, lam f hf (mulPoly Q ψ) = ∫ x, H x * ψ.1 x) :
    ∀ᵐ x : ℝ, x ∈ I → Q.eval (x : ℂ) * f x = H x := by
  have hloc : LocallyIntegrableOn (fun x : ℝ => Q.eval (x : ℂ) * f x) I :=
    hf.continuousOn_mul (continuous_polyEval Q).continuousOn hIo.isLocallyClosed
  have hHl : LocallyIntegrableOn H I := hH.locallyIntegrable.locallyIntegrableOn I
  have hae := hIo.ae_eq_zero_of_integral_contDiff_smul_eq_zero (hloc.sub hHl) fun g hg1 hg2 hg3 => by
    let ψ : testSpace I := ⟨fun x => (g x : ℂ), Complex.ofRealCLM.contDiff.comp hg1,
      hg2.comp_left Complex.ofReal_zero,
      (closure_mono fun x hx => by
        simpa using hx : tsupport (fun x => (g x : ℂ)) ⊆ tsupport g).trans hg3⟩
    have h1 := h ψ
    rw [lam_apply] at h1
    have i1 : Integrable (fun x => f x * (mulPoly Q ψ).1 x) := integrable_mul_test hf (mulPoly Q ψ)
    have i2 : Integrable (fun x => H x * ψ.1 x) := integrable_mul_test hHl ψ
    have : (fun x => g x • ((fun x : ℝ => Q.eval (x : ℂ) * f x) - H) x)
        = fun x => f x * (mulPoly Q ψ).1 x - H x * ψ.1 x := by
      ext x
      change g x • (Q.eval (x : ℂ) * f x - H x) = f x * (Q.eval (x : ℂ) * (g x : ℂ)) - H x * (g x : ℂ)
      rw [Complex.real_smul]
      ring
    rw [this, integral_sub i1 i2, h1, sub_self]
  filter_upwards [hae] with x hx hxI
  exact sub_eq_zero.1 (hx hxI)

/-- A nonzero polynomial vanishes only on a null set of real points. -/
lemma ae_eval_ne_zero {Q : ℂ[X]} (hQ : Q ≠ 0) : ∀ᵐ x : ℝ, Q.eval (x : ℂ) ≠ 0 := by
  have hfin : {x : ℝ | Q.eval (x : ℂ) = 0}.Finite := by
    have : {x : ℝ | Q.eval (x : ℂ) = 0} = (fun x : ℝ => (x : ℂ)) ⁻¹' (Q.roots.toFinset : Set ℂ) := by
      ext x
      simp [hQ]
    rw [this]
    exact Q.roots.toFinset.finite_toSet.preimage Complex.ofReal_injective.injOn
  rw [ae_iff]
  simpa using hfin.measure_zero volume

/-! ### The main theorem -/

/-- **Main theorem.**  Let `F n x = ∑ j, P n j x * exp (p n j x)` be sums of `k` terms with
polynomials `p n j` of degree `≤ m` and `P n j` of degree `≤ s` (`k`, `m`, `s` fixed, no bound on
the coefficients), and let `F n → f` in the sense of distributions on the open interval `I`, where
`f` is locally integrable on `I`.  If `f` vanishes a.e. on a nonempty open set `J ⊆ I`, then `f`
vanishes a.e. on `I`. -/
theorem ae_eq_zero_of_tendsto_expSum {k m s : ℕ} (hIo : IsOpen I) (hI : I.OrdConnected)
    {J : Set ℝ} (hJo : IsOpen J) (hJn : J.Nonempty) (hJI : J ⊆ I)
    (p P : ℕ → Fin k → ℂ[X]) (hp : ∀ n j, (p n j).natDegree ≤ m) (hP : ∀ n j, (P n j).natDegree ≤ s)
    {f : ℝ → ℂ} (hf : LocallyIntegrableOn f I)
    (hlim : ∀ φ : ℝ → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ I →
      Tendsto (fun n => ∫ x, expSum (P n) (p n) x * φ x) atTop (𝓝 (∫ x, f x * φ x)))
    (hfJ : ∀ᵐ x, x ∈ J → f x = 0) :
    ∀ᵐ x, x ∈ I → f x = 0 := by
  obtain ⟨u, l₁, Q, hmem₁, hQ, hzero'⟩ := exists_limit_equation p P hp hP hf hlim
  -- `f Q` is orthogonal to all test functions
  have horth : ∀ ψ : testSpace I, lam f hf (mulPoly Q ψ) = 0 := by
    intro ψ
    obtain ⟨φ, hφ⟩ := solve_list hI hJo hJn hJI l₁ hmem₁ ψ
    set e : testSpace I := (l₁.map fun j => adj (u j)).prod φ - ψ with he
    have h1 : lam f hf (mulPoly Q e) = 0 := by
      rw [lam_apply]
      refine integral_eq_zero_of_ae ?_
      filter_upwards [hfJ] with x hx
      by_cases hxJ : x ∈ J
      · simp [hx hxJ]
      · have : e.1 x = 0 := image_eq_zero_of_notMem_tsupport fun h => hxJ (hφ h)
        simp [this]
    have h2 : ψ = (l₁.map fun j => adj (u j)).prod φ - e := by rw [he]; abel
    rw [h2, map_sub, map_sub, hzero' φ, h1, sub_zero]
  -- conclusion
  have hae := ae_eq_of_lam_mulPoly_eq hIo hf Q (H := fun _ => 0) continuous_const fun ψ => by
    simpa using horth ψ
  filter_upwards [hae, ae_eval_ne_zero hQ] with x h1 h2 hxI
  exact (mul_eq_zero.1 (h1 hxI)).resolve_left h2

end GaussianClosure
