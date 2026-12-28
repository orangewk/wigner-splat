module

public import GaussianCount.Basic
public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.Calculus.LogDeriv
public import Mathlib.Analysis.Complex.CauchyIntegral
public import Mathlib.Analysis.Complex.Liouville

/-!
# Products of first-order operators on shrinking neighbourhoods (Lemma 4.1 of the paper)
-/

@[expose] public section

open Set Metric

namespace GaussianCount

/-- The operator `(∂ - r_{n-1}) ⋯ (∂ - r_0)`. -/
noncomputable def iter (r : ℕ → ℂ → ℂ) : ℕ → (ℂ → ℂ) → ℂ → ℂ
  | 0, u => u
  | n + 1, u => step (r n) (iter r n u)

lemma op_eq_iter (t : ℕ → Term) (n : ℕ) (u : ℂ → ℂ) : op t n u = iter (rr t) n u := by
  induction n with
  | zero => rfl
  | succ n ih => rw [op_succ, ih]; rfl

lemma iter_add (r : ℕ → ℂ → ℂ) (n m : ℕ) (u : ℂ → ℂ) :
    iter r (n + m) u = iter (fun i => r (n + i)) m (iter r n u) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    change step (r (n + m)) (iter r (n + m) u) = step (r (n + m)) (iter (fun i => r (n + i)) m (iter r n u))
    rw [ih]

variable {U : Set ℂ} {r : ℕ → ℂ → ℂ}

lemma analyticOnNhd_step {f u : ℂ → ℂ} (hf : AnalyticOnNhd ℂ f U) (hu : AnalyticOnNhd ℂ u U) :
    AnalyticOnNhd ℂ (step f u) U := hu.deriv.sub (hf.mul hu)

lemma analyticOnNhd_iter {n : ℕ} (hr : ∀ i < n, AnalyticOnNhd ℂ (r i) U) {u : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u U) :
    AnalyticOnNhd ℂ (iter r n u) U := by
  induction n with
  | zero => exact hu
  | succ n ih => exact analyticOnNhd_step (hr n n.lt_succ_self) (ih fun i hi => hr i (hi.trans n.lt_succ_self))

/-- The points at distance at most `δ` from `J`. -/
def nb (J : Set ℂ) (δ : ℝ) : Set ℂ := {z | ∃ y ∈ J, ‖z - y‖ ≤ δ}

lemma nb_mono {J : Set ℂ} {δ δ' : ℝ} (h : δ ≤ δ') : nb J δ ⊆ nb J δ' := fun _ ⟨y, hy, hz⟩ => ⟨y, hy, hz.trans h⟩

lemma subset_nb {J : Set ℂ} {δ : ℝ} (h : 0 ≤ δ) : J ⊆ nb J δ := fun y hy => ⟨y, hy, by simpa using h⟩

lemma norm_deriv_le_nb {J : Set ℂ} {δ ε M : ℝ} (hε : 0 < ε) {f : ℂ → ℂ} (hf : ∀ z ∈ nb J (δ + ε), DifferentiableAt ℂ f z)
    (hM : ∀ z ∈ nb J (δ + ε), ‖f z‖ ≤ M) {z : ℂ} (hz : z ∈ nb J δ) : ‖deriv f z‖ ≤ M / ε := by
  obtain ⟨y, hy, hzy⟩ := hz
  have hsub : closedBall z ε ⊆ nb J (δ + ε) := by
    intro w hw
    rw [mem_closedBall, dist_eq_norm] at hw
    refine ⟨y, hy, ?_⟩
    calc ‖w - y‖ = ‖(w - z) + (z - y)‖ := by congr 1; ring
      _ ≤ _ := (norm_add_le _ _).trans (by linarith)
  refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hε ?_ fun w hw => hM w (hsub (sphere_subset_closedBall hw))
  have h1 : DifferentiableOn ℂ f (closedBall z ε) := fun w hw => (hf w (hsub hw)).differentiableWithinAt
  exact h1.diffContOnCl_ball subset_rfl

/-- Bounds for a sequence of functions, each of which is bounded by its predecessor and the derivative of
the predecessor. -/
lemma iterate_bound {J : Set ℂ} {Δ : ℝ} (hΔ : 0 < Δ) {M : ℕ} {X : ℕ → ℂ → ℂ} {a b : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i)
    (hb : ∀ i, 0 ≤ b i) (hX : ∀ i < M, ∀ z ∈ nb J Δ, DifferentiableAt ℂ (X i) z)
    (hstep : ∀ i < M, ∀ z ∈ nb J Δ, ‖X (i + 1) z‖ ≤ a i * ‖X i z‖ + b i * ‖deriv (X i) z‖) {G : ℝ}
    (hG : ∀ z ∈ nb J Δ, ‖X 0 z‖ ≤ G) :
    ∀ i ≤ M, ∀ z ∈ nb J (Δ * (1 - i / M)), ‖X i z‖ ≤ (∏ j ∈ Finset.range i, (a j + b j * (M / Δ))) * G := by
  intro i
  induction i with
  | zero =>
    intro _ z hz
    rw [Finset.prod_range_zero, one_mul]
    exact hG z (by simpa using hz)
  | succ i ih =>
    intro hi z hz
    have hM : (0 : ℝ) < M := by exact_mod_cast Nat.zero_lt_of_lt hi
    have hi0 : (0 : ℝ) ≤ i / M := by positivity
    have hε : 0 < Δ / M := by positivity
    have e1 : Δ * (1 - i / M) = Δ * (1 - ((i + 1 : ℕ) : ℝ) / M) + Δ / M := by push_cast; field_simp; ring
    have hsub : nb J (Δ * (1 - i / M)) ⊆ nb J Δ := nb_mono (by nlinarith)
    have h1 := ih (Nat.le_of_succ_le hi)
    set P := ∏ j ∈ Finset.range i, (a j + b j * (M / Δ)) with hP
    have hz' : z ∈ nb J (Δ * (1 - i / M)) := nb_mono (by rw [e1]; linarith) hz
    have h2 : ‖deriv (X i) z‖ ≤ P * G / (Δ / M) := by
      refine norm_deriv_le_nb (J := J) (δ := Δ * (1 - ((i + 1 : ℕ) : ℝ) / M)) hε ?_ ?_ hz
      · rw [← e1]; exact fun w hw => hX i hi w (hsub hw)
      · rw [← e1]; exact h1
    rw [Finset.prod_range_succ, ← hP]
    calc ‖X (i + 1) z‖ ≤ a i * ‖X i z‖ + b i * ‖deriv (X i) z‖ := hstep i hi z (hsub hz')
      _ ≤ a i * (P * G) + b i * (P * G / (Δ / M)) :=
          add_le_add (mul_le_mul_of_nonneg_left (h1 z hz') (ha i)) (mul_le_mul_of_nonneg_left h2 (hb i))
      _ = P * (a i + b i * (M / Δ)) * G := by field_simp

/-- The same for steps that are close to the identity: a bound for the difference from the first function. -/
lemma iterate_sub_bound {J : Set ℂ} {Δ : ℝ} (hΔ : 0 < Δ) {M : ℕ} {X : ℕ → ℂ → ℂ} {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hX : ∀ i < M, ∀ z ∈ nb J Δ, DifferentiableAt ℂ (X i) z)
    (hstep : ∀ i < M, ∀ z ∈ nb J Δ, ‖X (i + 1) z - X i z‖ ≤ a * ‖X i z‖ + b * ‖deriv (X i) z‖) {G : ℝ}
    (hG : ∀ z ∈ nb J Δ, ‖X 0 z‖ ≤ G) :
    ∀ i ≤ M, ∀ z ∈ nb J (Δ * (1 - i / M)), ‖X i z - X 0 z‖ ≤ ((1 + a + b * (M / Δ)) ^ i - 1) * G := by
  have hbd := iterate_bound hΔ (M := M) (X := X) (a := fun _ => 1 + a) (b := fun _ => b) (fun _ => by positivity)
    (fun _ => hb) hX (fun i hi z hz => by
      calc ‖X (i + 1) z‖ = ‖X i z + (X (i + 1) z - X i z)‖ := by congr 1; ring
        _ ≤ ‖X i z‖ + (a * ‖X i z‖ + b * ‖deriv (X i) z‖) := (norm_add_le _ _).trans (add_le_add le_rfl (hstep i hi z hz))
        _ = _ := by ring) hG
  intro i
  induction i with
  | zero => intro _ z _; simp
  | succ i ih =>
    intro hi z hz
    have hM : (0 : ℝ) < M := by exact_mod_cast Nat.zero_lt_of_lt hi
    have hi0 : (0 : ℝ) ≤ i / M := by positivity
    have hε : 0 < Δ / M := by positivity
    have e1 : Δ * (1 - i / M) = Δ * (1 - ((i + 1 : ℕ) : ℝ) / M) + Δ / M := by push_cast; field_simp; ring
    have hsub : nb J (Δ * (1 - i / M)) ⊆ nb J Δ := nb_mono (by nlinarith)
    have hz' : z ∈ nb J (Δ * (1 - i / M)) := nb_mono (by rw [e1]; linarith) hz
    have h1 := hbd i (Nat.le_of_succ_le hi)
    rw [Finset.prod_const, Finset.card_range] at h1
    set q := 1 + a + b * (M / Δ) with hq
    have h2 : ‖deriv (X i) z‖ ≤ q ^ i * G / (Δ / M) := by
      refine norm_deriv_le_nb (J := J) (δ := Δ * (1 - ((i + 1 : ℕ) : ℝ) / M)) hε ?_ ?_ hz
      · rw [← e1]; exact fun w hw => hX i hi w (hsub hw)
      · rw [← e1]; exact h1
    calc ‖X (i + 1) z - X 0 z‖ = ‖(X (i + 1) z - X i z) + (X i z - X 0 z)‖ := by congr 1; ring
      _ ≤ (a * (q ^ i * G) + b * (q ^ i * G / (Δ / M))) + (q ^ i - 1) * G :=
          (norm_add_le _ _).trans (add_le_add ((hstep i hi z (hsub hz')).trans
            (add_le_add (mul_le_mul_of_nonneg_left (h1 z hz') ha) (mul_le_mul_of_nonneg_left h2 hb)))
            (ih (Nat.le_of_succ_le hi) z hz'))
      _ = (q ^ (i + 1) - 1) * G := by rw [pow_succ, hq]; field_simp; ring

/-! ### Fast factors -/

/-- The product `(-r_0) ⋯ (-r_{i-1})`. -/
noncomputable def lead (r : ℕ → ℂ → ℂ) (i : ℕ) (x : ℂ) : ℂ := ∏ j ∈ Finset.range i, -(r j x)

lemma lead_succ (r : ℕ → ℂ → ℂ) (i : ℕ) (x : ℂ) : lead r (i + 1) x = lead r i x * -(r i x) := Finset.prod_range_succ _ _

/-- Hypotheses on the coefficients of fast factors at a point. -/
structure FastAt (r : ℕ → ℂ → ℂ) (m : ℕ) (θ η : ℝ) (x : ℂ) : Prop where
  analytic : ∀ i < m, AnalyticAt ℂ (r i) x
  large : ∀ i < m, 1 ≤ θ * ‖r i x‖
  deriv_le : ∀ i < m, ‖deriv (r i) x‖ ≤ η * ‖r i x‖

variable {m : ℕ} {θ η : ℝ} {x : ℂ}

lemma FastAt.ne_zero (h : FastAt r m θ η x) {i : ℕ} (hi : i < m) : r i x ≠ 0 := fun h0 => by
  have := h.large i hi
  rw [h0, norm_zero, mul_zero] at this
  linarith

lemma FastAt.norm_inv_le (h : FastAt r m θ η x) {i : ℕ} (hi : i < m) : ‖(r i x)⁻¹‖ ≤ θ := by
  rw [norm_inv, inv_le_iff_one_le_mul₀ (norm_pos_iff.2 (h.ne_zero hi))]
  exact h.large i hi

lemma FastAt.lead_ne_zero (h : FastAt r m θ η x) {i : ℕ} (hi : i ≤ m) : lead r i x ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun _ hj => neg_ne_zero.2 (h.ne_zero ((Finset.mem_range.1 hj).trans_le hi))

lemma FastAt.analyticAt_lead (h : FastAt r m θ η x) {i : ℕ} (hi : i ≤ m) : AnalyticAt ℂ (lead r i) x := by
  unfold lead
  exact Finset.analyticAt_fun_prod _ fun j hj => (h.analytic j ((Finset.mem_range.1 hj).trans_le hi)).neg

lemma FastAt.norm_logDeriv_lead_le (h : FastAt r m θ η x) (hη : 0 ≤ η) {i : ℕ} (hi : i ≤ m) :
    ‖deriv (lead r i) x‖ ≤ m * η * ‖lead r i x‖ := by
  have hj : ∀ j ∈ Finset.range i, j < m := fun j hj => (Finset.mem_range.1 hj).trans_le hi
  have h1 : logDeriv (lead r i) x = ∑ j ∈ Finset.range i, logDeriv (fun x => -(r j x)) x :=
    logDeriv_fun_prod (f := fun j x => -(r j x)) (fun j hj' => neg_ne_zero.2 (h.ne_zero (hj j hj')))
      fun j hj' => (h.analytic j (hj j hj')).differentiableAt.neg
  have h2 : ‖logDeriv (lead r i) x‖ ≤ m * η := by
    rw [h1]
    calc ‖∑ j ∈ Finset.range i, logDeriv (fun x => -(r j x)) x‖ ≤ ∑ _j ∈ Finset.range i, η := by
          refine norm_sum_le_of_le _ fun j hj' => ?_
          rw [logDeriv_apply, deriv.fun_neg, norm_div, norm_neg, norm_neg,
            div_le_iff₀ (norm_pos_iff.2 (h.ne_zero (hj j hj')))]
          exact h.deriv_le j (hj j hj')
      _ = i * η := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      _ ≤ m * η := mul_le_mul_of_nonneg_right (by exact_mod_cast hi) hη
  rwa [logDeriv_apply, norm_div, div_le_iff₀ (norm_pos_iff.2 (h.lead_ne_zero hi))] at h2

/-- **Lemma 4.1**: fast factors act almost like the multiplication by the product of the `-r_i`. -/
theorem iter_fast {J : Set ℂ} {Δ : ℝ} (hΔ : 0 < Δ) (hη : 0 ≤ η) (hθ : 0 ≤ θ) {v : ℂ → ℂ}
    (hfast : ∀ z ∈ nb J Δ, FastAt r m θ η z) (hv : ∀ z ∈ nb J Δ, AnalyticAt ℂ v z) {G : ℝ}
    (hG : ∀ z ∈ nb J Δ, ‖v z‖ ≤ G) {z : ℂ} (hz : z ∈ J) :
    ‖iter r m v z / lead r m z - v z‖ ≤ ((1 + θ * (m * η) + θ * (m / Δ)) ^ m - 1) * G := by
  have han : ∀ i ≤ m, ∀ z ∈ nb J Δ, AnalyticAt ℂ (iter r i v) z := by
    intro i hi z hz
    have h1 := analyticOnNhd_iter (U := {z}) (r := r) (n := i) (u := v)
      (fun j hj w hw => by rw [mem_singleton_iff.1 hw]; exact (hfast z hz).analytic j (hj.trans_le hi))
      (fun w hw => by rw [mem_singleton_iff.1 hw]; exact hv z hz)
    exact h1 z rfl
  have key := iterate_sub_bound (J := J) hΔ (M := m) (X := fun i z => iter r i v z / lead r i z) (a := θ * (m * η)) (b := θ)
    (by positivity) hθ
    (fun i hi z hz => ((han i hi.le z hz).div ((hfast z hz).analyticAt_lead hi.le) ((hfast z hz).lead_ne_zero hi.le)).differentiableAt)
    (fun i hi z hz => ?_) (G := G) (fun z hz => by simpa [iter, lead] using hG z hz) m le_rfl z ?_
  · simpa [iter, lead] using key
  · have hf := hfast z hz
    have hL := hf.lead_ne_zero hi.le
    have hri := hf.ne_zero hi
    have hd1 := (han i hi.le z hz).differentiableAt.hasDerivAt
    have hd2 := (hf.analyticAt_lead hi.le).differentiableAt.hasDerivAt
    have hd : deriv (fun z => iter r i v z / lead r i z) z
        = (deriv (iter r i v) z * lead r i z - iter r i v z * deriv (lead r i) z) / lead r i z ^ 2 := (hd1.div hd2 hL).deriv
    have e1 : iter r (i + 1) v z / lead r (i + 1) z - iter r i v z / lead r i z
        = -((r i z)⁻¹ * (deriv (fun z => iter r i v z / lead r i z) z
            + deriv (lead r i) z / lead r i z * (iter r i v z / lead r i z))) := by
      rw [hd, lead_succ]
      change (deriv (iter r i v) z - r i z * iter r i v z) / _ - _ = _
      field_simp
      ring
    have h3 : ‖deriv (lead r i) z / lead r i z‖ ≤ m * η := by
      rw [norm_div, div_le_iff₀ (norm_pos_iff.2 hL)]
      exact hf.norm_logDeriv_lead_le hη hi.le
    rw [e1, norm_neg, norm_mul]
    calc ‖(r i z)⁻¹‖ * _ ≤ θ * (‖deriv (fun z => iter r i v z / lead r i z) z‖ + m * η * ‖iter r i v z / lead r i z‖) := by
          refine mul_le_mul (hf.norm_inv_le hi) ((norm_add_le _ _).trans (add_le_add le_rfl ?_)) (norm_nonneg _) hθ
          rw [norm_mul]
          exact mul_le_mul_of_nonneg_right h3 (norm_nonneg _)
      _ = _ := by ring
  · rcases Nat.eq_zero_or_pos m with h0 | h0
    · subst h0; exact subset_nb (by simpa using hΔ.le) hz
    · have hm : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.2 h0.ne'
      exact subset_nb (by rw [div_self hm]; simp) hz

end GaussianCount
