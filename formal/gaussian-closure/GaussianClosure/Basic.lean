import Mathlib

/-!
# Limits of `k`-term sums of generalized Gaussians that vanish on an interval

Dictionary: functions `x ↦ P x * exp (p x)` with complex polynomials `P`, `p` of bounded degree
(`deg p ≤ 2`, `deg P = 0` is the case of Gaussians with complex width, centre and amplitude).

Main result (`ae_eq_zero_of_tendsto_expSum`): let `F n` be a sum of `k` such terms, with `k` and the
degree bounds fixed and **no bound on the coefficients**, and let `F n → f` in the sense of
distributions on an open interval `I`, with `f` locally integrable on `I`.  If `f = 0` a.e. on a
nonempty open subset `J` of `I`, then `f = 0` a.e. on `I`.

The proof: each term is annihilated by a first order operator; the product of these operators, with
multiplicities, annihilates the sum in *every* order; normalise the operators, pass to a limit, and
put the factors whose derivative term is lost first.
-/

open MeasureTheory Filter Topology Set Function Polynomial
open scoped ContDiff

noncomputable section

namespace GaussianClosure

/-! ### The dictionary -/

/-- `expSum P p x = ∑ j, P j x * exp (p j x)`. -/
def expSum {k : ℕ} (P p : Fin k → ℂ[X]) (x : ℝ) : ℂ :=
  ∑ j, (P j).eval (x : ℂ) * Complex.exp ((p j).eval (x : ℂ))

lemma contDiff_polyEval (r : ℂ[X]) : ContDiff ℝ ∞ (fun x : ℝ => r.eval (x : ℂ)) := by
  have h1 : ContDiff ℂ ∞ (fun z : ℂ => r.eval z) := by
    simpa using r.contDiff_aeval (𝕜 := ℂ) (R := ℂ) ∞
  exact (h1.restrict_scalars ℝ).comp Complex.ofRealCLM.contDiff

lemma hasDerivAt_polyEval (r : ℂ[X]) (x : ℝ) :
    HasDerivAt (fun x : ℝ => r.eval (x : ℂ)) ((derivative r).eval (x : ℂ)) x :=
  (r.hasDerivAt (x : ℂ)).comp_ofReal

lemma continuous_polyEval (r : ℂ[X]) : Continuous (fun x : ℝ => r.eval (x : ℂ)) :=
  (contDiff_polyEval r).continuous

lemma continuous_expSum {k : ℕ} (P p : Fin k → ℂ[X]) : Continuous (expSum P p) := by
  unfold expSum
  refine continuous_finsetSum _ fun j _ => ?_
  exact (continuous_polyEval (P j)).mul (Complex.continuous_exp.comp (continuous_polyEval (p j)))

lemma hasDerivAt_expSum {k : ℕ} (P p : Fin k → ℂ[X]) (x : ℝ) :
    HasDerivAt (expSum P p)
      (expSum (fun j => derivative (P j) + derivative (p j) * P j) p x) x := by
  unfold expSum
  refine HasDerivAt.fun_sum fun j _ => ?_
  have h1 := hasDerivAt_polyEval (P j) x
  have h2 := (hasDerivAt_polyEval (p j) x).cexp
  convert h1.mul h2 using 1
  simp only [eval_add, eval_mul]
  ring

/-! ### Test functions -/

/-- Smooth functions `ℝ → ℂ` with compact support contained in `I`. -/
def testSpace (I : Set ℝ) : Submodule ℂ (ℝ → ℂ) where
  carrier := {φ | ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧ tsupport φ ⊆ I}
  zero_mem' := by
    refine ⟨contDiff_const, HasCompactSupport.zero, ?_⟩
    have : tsupport (0 : ℝ → ℂ) = ∅ := tsupport_eq_empty_iff.2 rfl
    simp [this]
  add_mem' := by
    rintro φ ψ ⟨h1, h2, h3⟩ ⟨h1', h2', h3'⟩
    exact ⟨h1.add h1', h2.add h2', (tsupport_add φ ψ).trans (union_subset h3 h3')⟩
  smul_mem' := by
    rintro c φ ⟨h1, h2, h3⟩
    have hs : tsupport (c • φ) ⊆ tsupport φ :=
      closure_mono (fun x hx => by
        simp only [mem_support, Pi.smul_apply, smul_eq_mul, ne_eq, mul_eq_zero, not_or] at hx
        exact hx.2)
    exact ⟨contDiff_const.smul h1, h2.mono' ((subset_tsupport _).trans hs), hs.trans h3⟩

variable {I : Set ℝ}

lemma testSpace.differentiable (φ : testSpace I) : Differentiable ℝ φ.1 :=
  φ.2.1.differentiable (by simp)

/-- Differentiation of test functions. -/
def D : testSpace I →ₗ[ℂ] testSpace I where
  toFun φ := ⟨deriv φ.1, (contDiff_infty_iff_deriv.1 φ.2.1).2, φ.2.2.1.deriv,
    tsupport_deriv_subset.trans φ.2.2.2⟩
  map_add' φ ψ := by
    ext x
    exact deriv_add (testSpace.differentiable φ x) (testSpace.differentiable ψ x)
  map_smul' c φ := by
    ext x
    exact deriv_const_smul c (testSpace.differentiable φ x)

/-- Multiplication of test functions by a polynomial. -/
def mulPoly (r : ℂ[X]) : testSpace I →ₗ[ℂ] testSpace I where
  toFun φ := ⟨fun x => r.eval (x : ℂ) * φ.1 x, (contDiff_polyEval r).mul φ.2.1,
    φ.2.2.1.mul_left, tsupport_mul_subset_right.trans φ.2.2.2⟩
  map_add' φ ψ := by
    ext x
    simp [mul_add]
  map_smul' c φ := by
    ext x
    simp [mul_left_comm]

@[simp] lemma D_apply (φ : testSpace I) (x : ℝ) : (D φ).1 x = deriv φ.1 x := rfl

@[simp] lemma mulPoly_apply (r : ℂ[X]) (φ : testSpace I) (x : ℝ) :
    (mulPoly r φ).1 x = r.eval (x : ℂ) * φ.1 x := rfl

/-! ### First order operators and their transposes -/

/-- Parameters `(α, u)` of the operator `α ∂ - ∑ i, u i * x ^ i`. -/
abbrev Par (m : ℕ) := ℂ × (Fin (m + 1) → ℂ)

/-- The polynomial with coefficients `u`. -/
def toPoly {m : ℕ} (u : Fin (m + 1) → ℂ) : ℂ[X] := ∑ i, C (u i) * X ^ (i : ℕ)

lemma toPoly_coeff {m : ℕ} (u : Fin (m + 1) → ℂ) (i : Fin (m + 1)) :
    (toPoly u).coeff i = u i := by
  simp only [toPoly, finsetSum_coeff, coeff_C_mul, coeff_X_pow]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    have : (i : ℕ) ≠ (j : ℕ) := fun h => hj (Fin.ext h.symm)
    simp [this]
  · simp

lemma toPoly_ne_zero {m : ℕ} {u : Fin (m + 1) → ℂ} (hu : u ≠ 0) : toPoly u ≠ 0 := by
  intro h
  apply hu
  ext i
  rw [← toPoly_coeff u i, h]
  simp

lemma toPoly_smul {m : ℕ} (c : ℂ) (u : Fin (m + 1) → ℂ) : toPoly (c • u) = C c * toPoly u := by
  simp only [toPoly, Finset.mul_sum, Pi.smul_apply, smul_eq_mul, C_mul, mul_assoc]

lemma toPoly_coeffs {m : ℕ} {q : ℂ[X]} (hq : q.natDegree ≤ m) :
    toPoly (fun i : Fin (m + 1) => q.coeff i) = q := by
  conv_rhs => rw [q.as_sum_range_C_mul_X_pow' (Nat.lt_succ_of_le hq)]
  rw [toPoly, Fin.sum_univ_eq_sum_range (fun i => C (q.coeff i) * X ^ i) (m + 1)]

/-- The transpose of `α ∂ - r`, i.e. `φ ↦ -α φ' - r φ`, on test functions. -/
def adj {m : ℕ} (v : Par m) : Module.End ℂ (testSpace I) :=
  -(v.1 • D) - ∑ i, v.2 i • mulPoly (X ^ (i : ℕ))

lemma adj_apply {m : ℕ} (v : Par m) (φ : testSpace I) (x : ℝ) :
    (adj v φ).1 x = -(v.1 * deriv φ.1 x) - (toPoly v.2).eval (x : ℂ) * φ.1 x := by
  simp [adj, toPoly, eval_finsetSum, Finset.sum_mul, mul_assoc]

lemma adj_eq_mulPoly {m : ℕ} {v : Par m} (hv : v.1 = 0) :
    (adj v : Module.End ℂ (testSpace I)) = mulPoly (-toPoly v.2) := by
  ext φ x
  rw [adj_apply]
  simp [hv]

/-! ### The functional `φ ↦ ∫ F φ` -/

lemma integrable_mul_test {F : ℝ → ℂ} (hF : LocallyIntegrableOn F I) (φ : testSpace I) :
    Integrable (fun x => F x * φ.1 x) := by
  have hK : IsCompact (tsupport φ.1) := φ.2.2.1
  have h1 : IntegrableOn F (tsupport φ.1) := hF.integrableOn_compact_subset φ.2.2.2 hK
  have h2 : IntegrableOn (fun x => F x * φ.1 x) (tsupport φ.1) :=
    h1.mul_continuousOn φ.2.1.continuous.continuousOn hK
  refine (integrableOn_iff_integrable_of_support_subset ?_).1 h2
  intro x hx
  apply subset_tsupport
  intro h0
  apply hx
  simp [h0]

/-- The linear functional `φ ↦ ∫ F φ` on test functions. -/
def lam (F : ℝ → ℂ) (hF : LocallyIntegrableOn F I) : testSpace I →ₗ[ℂ] ℂ where
  toFun φ := ∫ x, F x * φ.1 x
  map_add' φ ψ := by
    rw [← integral_add (integrable_mul_test hF φ) (integrable_mul_test hF ψ)]
    simp [mul_add]
  map_smul' c φ := by
    simp only [RingHom.id_apply, smul_eq_mul]
    rw [← integral_const_mul]
    congr 1
    ext x
    simp [mul_left_comm]

lemma lam_apply (F : ℝ → ℂ) (hF : LocallyIntegrableOn F I) (φ : testSpace I) :
    lam F hF φ = ∫ x, F x * φ.1 x := rfl

/-- Products of operators with convergent parameters: the pairings converge. -/
lemma tendsto_prod_adj {k m : ℕ} (Λn : ℕ → testSpace I →ₗ[ℂ] ℂ) (Λ : testSpace I →ₗ[ℂ] ℂ)
    (h : ∀ φ, Tendsto (fun n => Λn n φ) atTop (𝓝 (Λ φ)))
    {vn : ℕ → Fin k → Par m} {v : Fin k → Par m} (hv : Tendsto vn atTop (𝓝 v))
    (l : List (Fin k)) :
    ∀ φ, Tendsto (fun n => Λn n ((l.map fun j => adj (vn n j)).prod φ)) atTop
      (𝓝 (Λ ((l.map fun j => adj (v j)).prod φ))) := by
  induction l generalizing Λn Λ with
  | nil => simpa using h
  | cons j l ih =>
    intro φ
    have key : ∀ ψ, Tendsto (fun n => (Λn n ∘ₗ adj (vn n j)) ψ) atTop
        (𝓝 ((Λ ∘ₗ adj (v j)) ψ)) := by
      intro ψ
      have hj : Tendsto (fun n => vn n j) atTop (𝓝 (v j)) := (tendsto_pi_nhds.1 hv) j
      have h1 : Tendsto (fun n => (vn n j).1) atTop (𝓝 (v j).1) :=
        (continuous_fst.tendsto _).comp hj
      have h2 : ∀ i, Tendsto (fun n => (vn n j).2 i) atTop (𝓝 ((v j).2 i)) := fun i =>
        (((continuous_apply i).comp continuous_snd).tendsto _).comp hj
      have h3 := ((h1.mul (h (D ψ))).neg).sub
        (tendsto_finsetSum Finset.univ fun i _ => (h2 i).mul (h (mulPoly (X ^ (i : ℕ)) ψ)))
      simpa [adj] using h3
    simpa using ih _ _ key φ

/-! ### Annihilation in every order -/

/-- Effect of `α ∂ - r` on the prefactors. -/
def step {k m : ℕ} (v : Par m) (p P : Fin k → ℂ[X]) : Fin k → ℂ[X] := fun i =>
  C v.1 * derivative (P i) + (C v.1 * derivative (p i) - toPoly v.2) * P i

lemma expSum_step {k m : ℕ} (v : Par m) (p P : Fin k → ℂ[X]) (x : ℝ) :
    expSum (step v p P) p x =
      v.1 * expSum (fun j => derivative (P j) + derivative (p j) * P j) p x
        - (toPoly v.2).eval (x : ℂ) * expSum P p x := by
  simp only [expSum, step, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [eval_add, eval_mul, eval_sub, eval_C]
  ring

lemma locallyIntegrableOn_expSum {k : ℕ} (P p : Fin k → ℂ[X]) :
    LocallyIntegrableOn (expSum P p) I :=
  ((continuous_expSum P p).locallyIntegrable).locallyIntegrableOn I

lemma lam_adj {k m : ℕ} (v : Par m) (p P : Fin k → ℂ[X]) (φ : testSpace I) :
    lam (expSum P p) (locallyIntegrableOn_expSum P p) (adj v φ) =
      lam (expSum (step v p P) p) (locallyIntegrableOn_expSum _ p) φ := by
  set F := expSum P p with hF
  set F' := expSum (fun j => derivative (P j) + derivative (p j) * P j) p with hF'
  have hFc : LocallyIntegrableOn F I := locallyIntegrableOn_expSum P p
  have hF'c : LocallyIntegrableOn F' I := locallyIntegrableOn_expSum _ p
  have ibp : ∫ x, F x * deriv φ.1 x = -∫ x, F' x * φ.1 x :=
    integral_mul_deriv_eq_deriv_mul_of_integrable
      (fun x _ => hasDerivAt_expSum P p x)
      (fun x _ => (testSpace.differentiable φ x).hasDerivAt)
      (integrable_mul_test hFc (D φ)) (integrable_mul_test hF'c φ) (integrable_mul_test hFc φ)
  have i1 : Integrable (fun x => F x * deriv φ.1 x) := integrable_mul_test hFc (D φ)
  have i2 : Integrable (fun x => F' x * φ.1 x) := integrable_mul_test hF'c φ
  have i3 : Integrable (fun x => F x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) :=
    integrable_mul_test hFc (mulPoly (toPoly v.2) φ)
  rw [lam_apply, lam_apply]
  calc ∫ x, F x * (adj v φ).1 x
      = ∫ x, (-v.1 * (F x * deriv φ.1 x) - F x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) := by
        congr 1; ext x; rw [adj_apply]; ring
    _ = -v.1 * (∫ x, F x * deriv φ.1 x) - ∫ x, F x * ((toPoly v.2).eval (x : ℂ) * φ.1 x) := by
        rw [integral_sub (i1.const_mul _) i3, integral_const_mul]
    _ = v.1 * (∫ x, F' x * φ.1 x) - ∫ x, F x * ((toPoly v.2).eval (x : ℂ) * φ.1 x) := by
        rw [ibp]; ring
    _ = ∫ x, (v.1 * (F' x * φ.1 x) - F x * ((toPoly v.2).eval (x : ℂ) * φ.1 x)) := by
        rw [integral_sub (i2.const_mul _) i3, integral_const_mul]
    _ = ∫ x, expSum (step v p P) p x * φ.1 x := by
        congr 1; ext x; rw [expSum_step]; ring

/-- Successive application of the operators with indices in the list. -/
def stepL {k m : ℕ} (v : Fin k → Par m) (p : Fin k → ℂ[X]) :
    List (Fin k) → (Fin k → ℂ[X]) → (Fin k → ℂ[X])
  | [], P => P
  | j :: l, P => stepL v p l (step (v j) p P)

lemma stepL_append {k m : ℕ} (v : Fin k → Par m) (p : Fin k → ℂ[X]) (l₁ l₂ : List (Fin k))
    (P : Fin k → ℂ[X]) : stepL v p (l₁ ++ l₂) P = stepL v p l₂ (stepL v p l₁ P) := by
  induction l₁ generalizing P with
  | nil => rfl
  | cons j l ih => simp [stepL, ih]

lemma stepL_replicate {k m : ℕ} (v : Fin k → Par m) (p : Fin k → ℂ[X]) (n : ℕ) (j : Fin k)
    (P : Fin k → ℂ[X]) : stepL v p (List.replicate n j) P = (step (v j) p)^[n] P := by
  induction n generalizing P with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, stepL, ih]

lemma lam_prod_adj {k m : ℕ} (v : Fin k → Par m) (p : Fin k → ℂ[X]) (l : List (Fin k))
    (P : Fin k → ℂ[X]) (φ : testSpace I) :
    lam (expSum P p) (locallyIntegrableOn_expSum P p) ((l.map fun j => adj (v j)).prod φ) =
      lam (expSum (stepL v p l P) p) (locallyIntegrableOn_expSum _ p) φ := by
  induction l generalizing P with
  | nil => simp [stepL]
  | cons j l ih =>
    simp only [List.map_cons, List.prod_cons, Module.End.mul_apply]
    rw [lam_adj, ih]
    rfl

/-- The list of indices with multiplicities: the first atom `d + 1` times, and so on. -/
def blocks {k : ℕ} (m : ℕ) : ℕ → List (Fin k) → List (Fin k)
  | _, [] => []
  | d, j :: js => List.replicate (d + 1) j ++ blocks m (d + m * (d + 1)) js

lemma mem_of_mem_blocks {k m : ℕ} {j : Fin k} {js : List (Fin k)} :
    ∀ {d : ℕ}, j ∈ blocks m d js → j ∈ js := by
  induction js with
  | nil => intro d h; simp [blocks] at h
  | cons i js ih =>
    intro d h
    simp only [blocks, List.mem_append, List.mem_replicate] at h
    rcases h with ⟨_, rfl⟩ | h
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (ih h)

lemma blocks_append {k m : ℕ} (js₁ js₂ : List (Fin k)) :
    ∀ d : ℕ, ∃ d', blocks m d (js₁ ++ js₂) = blocks m d js₁ ++ blocks m d' js₂ := by
  induction js₁ with
  | nil => exact fun d => ⟨d, rfl⟩
  | cons j js ih =>
    intro d
    obtain ⟨d', hd'⟩ := ih (d + m * (d + 1))
    exact ⟨d', by simp [blocks, hd']⟩

section kill

variable {k m : ℕ} {v : Fin k → Par m} {p : Fin k → ℂ[X]}

lemma natDegree_step_le (hv : ∀ j, toPoly (v j).2 = C (v j).1 * derivative (p j))
    (hp : ∀ j, (p j).natDegree ≤ m) (j i : Fin k) (P : Fin k → ℂ[X]) :
    (step (v j) p P i).natDegree ≤ (P i).natDegree + m := by
  have hd : ∀ q : ℂ[X], q.natDegree ≤ m → (derivative q).natDegree ≤ m := fun q hq =>
    (natDegree_derivative_le q).trans ((Nat.sub_le _ _).trans hq)
  unfold step
  rw [hv j, ← mul_sub]
  refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
  · refine (natDegree_C_mul_le _ _).trans ((natDegree_derivative_le _).trans ?_)
    omega
  · refine natDegree_mul_le.trans ?_
    have h1 : (C (v j).1 * (derivative (p i) - derivative (p j))).natDegree ≤ m :=
      (natDegree_C_mul_le _ _).trans ((natDegree_sub_le _ _).trans (max_le (hd _ (hp i)) (hd _ (hp j))))
    omega

lemma natDegree_iterate_step_le (hv : ∀ j, toPoly (v j).2 = C (v j).1 * derivative (p j))
    (hp : ∀ j, (p j).natDegree ≤ m) (j i : Fin k) (n : ℕ) (P : Fin k → ℂ[X]) :
    ((step (v j) p)^[n] P i).natDegree ≤ (P i).natDegree + m * n := by
  induction n generalizing P with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply]
    refine (ih _).trans ?_
    have := natDegree_step_le hv hp j i P
    rw [Nat.mul_succ]
    omega

lemma iterate_step_self (hv : ∀ j, toPoly (v j).2 = C (v j).1 * derivative (p j)) (j : Fin k)
    (n : ℕ) (P : Fin k → ℂ[X]) :
    (step (v j) p)^[n] P j = C ((v j).1 ^ n) * derivative^[n] (P j) := by
  induction n generalizing P with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply, ih, step, hv j, sub_self, zero_mul, add_zero,
      iterate_derivative_C_mul, ← iterate_succ_apply, ← mul_assoc, ← C_mul, pow_succ]

lemma iterate_step_zero (j i : Fin k) (n : ℕ) {P : Fin k → ℂ[X]} (h : P i = 0) :
    (step (v j) p)^[n] P i = 0 := by
  induction n generalizing P with
  | zero => simpa using h
  | succ n ih =>
    rw [iterate_succ_apply]
    exact ih (by simp [step, h])

/-- **Annihilation in every order.** -/
lemma stepL_blocks (hv : ∀ j, toPoly (v j).2 = C (v j).1 * derivative (p j))
    (hp : ∀ j, (p j).natDegree ≤ m) (js : List (Fin k)) :
    ∀ (d : ℕ) (P : Fin k → ℂ[X]), (∀ i, (P i).natDegree ≤ d) → (∀ i, P i = 0 ∨ i ∈ js) →
      stepL v p (blocks m d js) P = 0 := by
  induction js with
  | nil =>
    intro d P _ h
    ext1 i
    simpa [blocks, stepL] using h i
  | cons j js ih =>
    intro d P hd h
    rw [blocks, stepL_append, stepL_replicate]
    refine ih _ _ (fun i => ?_) (fun i => ?_)
    · have := natDegree_iterate_step_le hv hp j i (d + 1) P
      have := hd i
      omega
    · rcases h i with h0 | hi
      · exact Or.inl (iterate_step_zero j i _ h0)
      · rcases List.mem_cons.1 hi with rfl | hi
        · left
          rw [iterate_step_self hv, iterate_derivative_eq_zero (Nat.lt_succ_of_le (hd i)), mul_zero]
        · exact Or.inr hi

end kill

end GaussianClosure
