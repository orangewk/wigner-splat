module

public import GaussianCount.Iterate
public import GaussianCount.TestFunction
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-!
# Elimination of the fast and the active terms (Lemma 4.2 of the paper)
-/

@[expose] public section

open Set Metric MeasureTheory

namespace GaussianCount

variable {r : ℕ → ℂ → ℂ} {n m : ℕ} {θ η B : ℝ}

/-- The transposed operators, applied one after the other: `φ ↦ -φ' - r_{M-1-j} φ`. -/
noncomputable def adj (r : ℕ → ℂ → ℂ) (M : ℕ) (φ : ℂ → ℂ) : ℕ → ℂ → ℂ
  | 0 => φ
  | j + 1 => fun z => -deriv (adj r M φ j) z - r (M - 1 - j) z * adj r M φ j z

/-- The transposed operators lower the order of a zero of `b` by at most one. -/
lemma adj_eq_pow_mul {U : Set ℂ} (hU : IsOpen U) {M N : ℕ} (hr : ∀ i < M, AnalyticOnNhd ℂ (r i) U) {b k φ : ℂ → ℂ}
    (hb : AnalyticOnNhd ℂ b U) (hk : AnalyticOnNhd ℂ k U) (hφ : ∀ z ∈ U, φ z = b z ^ (N + M) * k z) :
    ∀ j ≤ M, ∃ k' : ℂ → ℂ, AnalyticOnNhd ℂ k' U ∧ ∀ z ∈ U, adj r M φ j z = b z ^ (N + (M - j)) * k' z := by
  intro j
  induction j with
  | zero => exact fun _ => ⟨k, hk, by simpa [adj] using hφ⟩
  | succ j ih =>
    intro hj
    obtain ⟨k', hk', h⟩ := ih (Nat.le_of_succ_le hj)
    set e := N + (M - (j + 1)) with he
    have he' : N + (M - j) = e + 1 := by omega
    rw [he'] at h
    refine ⟨fun z => -((e + 1 : ℕ) * deriv b z * k' z) - b z * deriv k' z - r (M - 1 - j) z * b z * k' z, ?_, fun z hz => ?_⟩
    · exact (((analyticOnNhd_const.mul hb.deriv).mul hk').neg.sub (hb.mul hk'.deriv)).sub
        (((hr _ (by omega)).mul hb).mul hk')
    · have h1 : adj r M φ j =ᶠ[nhds z] fun z => b z ^ (e + 1) * k' z :=
        Filter.eventuallyEq_of_mem (hU.mem_nhds hz) h
      have h2 := ((hb z hz).differentiableAt.hasDerivAt.pow (e + 1)).mul (hk' z hz).differentiableAt.hasDerivAt
      have h3 : deriv (adj r M φ j) z = ((e + 1 : ℕ) * b z ^ e * deriv b z) * k' z + b z ^ (e + 1) * deriv k' z := by
        rw [h1.deriv_eq]
        have h4 := h2.deriv
        simp only [Nat.add_sub_cancel] at h4
        exact h4
      change -deriv (adj r M φ j) z - r (M - 1 - j) z * adj r M φ j z = _
      rw [h3, h z hz, pow_succ]
      ring

lemma analyticOnNhd_adj {U : Set ℂ} {M : ℕ} (hr : ∀ i < M, AnalyticOnNhd ℂ (r i) U) {φ : ℂ → ℂ} (hφ : AnalyticOnNhd ℂ φ U) :
    ∀ j ≤ M, AnalyticOnNhd ℂ (adj r M φ j) U := by
  intro j
  induction j with
  | zero => exact fun _ => hφ
  | succ j ih =>
    intro hj
    have h := ih (Nat.le_of_succ_le hj)
    exact h.deriv.neg.sub ((hr _ (by omega)).mul h)

/-- Integration by parts. -/
lemma integral_adj {U : Set ℂ} {M : ℕ} (hr : ∀ i < M, AnalyticOnNhd ℂ (r i) U) {φ w : ℂ → ℂ} (hφ : AnalyticOnNhd ℂ φ U)
    (hw : AnalyticOnNhd ℂ w U) {a b : ℝ} (hab : ∀ x ∈ uIcc a b, (x : ℂ) ∈ U)
    (h0 : ∀ j < M, adj r M φ j a = 0 ∧ adj r M φ j b = 0) :
    ∀ j ≤ M, ∫ x in a..b, φ x * iter r M w x = ∫ x in a..b, adj r M φ j x * iter r (M - j) w x := by
  intro j
  induction j with
  | zero => intro _; rfl
  | succ j ih =>
    intro hj
    rw [ih (Nat.le_of_succ_le hj)]
    obtain ⟨k, hk⟩ : ∃ k, M - j = k + 1 := ⟨M - j - 1, by omega⟩
    have hk1 : M - (j + 1) = k := by omega
    have hk2 : M - 1 - j = k := by omega
    have hkM : k < M := by omega
    rw [hk, hk1]
    have hψ := analyticOnNhd_adj hr hφ j (Nat.le_of_succ_le hj)
    have hW := analyticOnNhd_iter (n := k) (fun i hi => hr i (hi.trans hkM)) hw
    have hcont : ∀ {f : ℂ → ℂ}, AnalyticOnNhd ℂ f U → ContinuousOn (fun x : ℝ => f x) (uIcc a b) := fun hf x hx =>
      ((hf x (hab x hx)).continuousAt.comp Complex.continuous_ofReal.continuousAt).continuousWithinAt
    have hd : ∀ {f : ℂ → ℂ}, AnalyticOnNhd ℂ f U → ∀ x ∈ uIcc a b, HasDerivAt (fun x : ℝ => f x) (deriv f x) x := fun hf x hx =>
      ((hf x (hab x hx)).differentiableAt.hasDerivAt).comp_ofReal
    have hparts := intervalIntegral.integral_mul_deriv_eq_deriv_mul (hd hψ) (hd hW) (hcont hψ.deriv).intervalIntegrable
      (hcont hW.deriv).intervalIntegrable
    rw [(h0 j hj).1, (h0 j hj).2, zero_mul, zero_mul, sub_zero, zero_sub] at hparts
    have i1 : IntervalIntegrable (fun x : ℝ => adj r M φ j x * deriv (iter r k w) x) volume a b :=
      ((hcont hψ).mul (hcont hW.deriv)).intervalIntegrable
    have i2 : IntervalIntegrable (fun x : ℝ => adj r M φ j x * (r k x * iter r k w x)) volume a b :=
      ((hcont hψ).mul ((hcont (hr k hkM)).mul (hcont hW))).intervalIntegrable
    have i3 : IntervalIntegrable (fun x : ℝ => deriv (adj r M φ j) x * iter r k w x) volume a b :=
      ((hcont hψ.deriv).mul (hcont hW)).intervalIntegrable
    have i4 : IntervalIntegrable (fun x : ℝ => -(deriv (adj r M φ j) x * iter r k w x)) volume a b := i3.neg
    calc ∫ x in a..b, adj r M φ j x * iter r (k + 1) w x
        = ∫ x in a..b, (adj r M φ j x * deriv (iter r k w) x - adj r M φ j x * (r k x * iter r k w x)) := by
          refine intervalIntegral.integral_congr fun x _ => ?_
          change adj r M φ j x * (deriv (iter r k w) x - r k x * iter r k w x) = _
          ring
      _ = -(∫ x in a..b, deriv (adj r M φ j) x * iter r k w x)
            - ∫ x in a..b, adj r M φ j x * (r k x * iter r k w x) := by
          rw [intervalIntegral.integral_sub i1 i2, hparts]
      _ = ∫ x in a..b, adj r M φ (j + 1) x * iter r k w x := by
          rw [← intervalIntegral.integral_neg, ← intervalIntegral.integral_sub i4 i2]
          refine intervalIntegral.integral_congr fun x _ => ?_
          change -(deriv (adj r M φ j) x * iter r k w x) - adj r M φ j x * (r k x * iter r k w x)
            = (-deriv (adj r M φ j) x - r (M - 1 - j) x * adj r M φ j x) * iter r k w x
          rw [hk2]
          ring

/-- A bound for the transposed operators: the fast factors are close to the identity after the division by `lead`, and
each active factor costs at most the factor `B + M / Δ`. -/
lemma norm_adj_le {J : Set ℂ} {Δ : ℝ} (hΔ : 0 < Δ) (hη : 0 ≤ η) (hθ : 0 ≤ θ) (hB : 0 ≤ B) {φ : ℂ → ℂ}
    (hfast : ∀ z ∈ nb J Δ, FastAt (fun i => r (n + i)) m θ η z)
    (hact : ∀ z ∈ nb J Δ, ∀ i < n, AnalyticAt ℂ (r i) z ∧ ‖r i z‖ ≤ B) (hφ : ∀ z ∈ nb J Δ, AnalyticAt ℂ φ z) {G : ℝ}
    (hG : ∀ z ∈ nb J Δ, ‖φ z * lead (fun i => r (n + i)) m z‖ ≤ G) {z : ℂ} (hz : z ∈ J) :
    ‖adj r (n + m) φ (n + m) z‖
      ≤ (1 + θ * (m * η) + θ * ((n + m : ℕ) / Δ)) ^ m * (B + (n + m : ℕ) / Δ) ^ n * G := by
  set M := n + m with hM
  set l := lead (fun i => r (n + i)) with hl
  have hr : ∀ z ∈ nb J Δ, ∀ i < M, AnalyticAt ℂ (r i) z := by
    intro z hz i hi
    rcases lt_or_ge i n with h | h
    · exact (hact z hz i h).1
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
      exact (hfast z hz).analytic k (by omega)
  have han : ∀ j ≤ M, ∀ z ∈ nb J Δ, AnalyticAt ℂ (adj r M φ j) z := by
    intro j hj z hz
    have h1 := analyticOnNhd_adj (U := {z}) (r := r) (M := M) (φ := φ)
      (fun i hi w hw => by rw [mem_singleton_iff.1 hw]; exact hr z hz i hi)
      (fun w hw => by rw [mem_singleton_iff.1 hw]; exact hφ z hz) j hj
    exact h1 z rfl
  set a : ℕ → ℝ := fun j => if j < m then 1 + θ * (m * η) else B with ha
  set b : ℕ → ℝ := fun j => if j < m then θ else 1 with hb
  have key := iterate_bound (J := J) hΔ (M := M) (X := fun j z => adj r M φ j z * l (m - j) z) (a := a) (b := b)
    (fun j => by rw [ha]; simp only; split_ifs <;> positivity) (fun j => by rw [hb]; simp only; split_ifs <;> positivity)
    (fun j hj z hz => ((han j hj.le z hz).mul ((hfast z hz).analyticAt_lead (Nat.sub_le m j))).differentiableAt)
    (fun j hj z hz => ?_) (G := G) (fun z hz => by simpa [adj] using hG z hz) M le_rfl z ?_
  · have h1 : l (m - M) = fun _ => 1 := by
      rw [Nat.sub_eq_zero_of_le (by omega : m ≤ M)]
      funext z
      simp [hl, lead]
    have h2 : ∏ j ∈ Finset.range M, (a j + b j * ((M : ℕ) / Δ))
        = (1 + θ * (m * η) + θ * ((M : ℕ) / Δ)) ^ m * (B + (M : ℕ) / Δ) ^ n := by
      rw [hM, add_comm n m, Finset.prod_range_add]
      congr 1
      · rw [Finset.prod_congr rfl (g := fun _ => 1 + θ * (m * η) + θ * (((m + n : ℕ) : ℝ) / Δ)) fun j hj => by
          rw [ha, hb]; simp only [Finset.mem_range.1 hj, ite_true], Finset.prod_const, Finset.card_range]
      · rw [Finset.prod_congr rfl (g := fun _ => B + ((m + n : ℕ) : ℝ) / Δ) fun j _ => by
          rw [ha, hb]; simp only [Nat.not_lt.2 (Nat.le_add_right m j), ite_false, one_mul], Finset.prod_const, Finset.card_range]
    simp only [h1, mul_one] at key
    rwa [h2] at key
  · have hdψ := (han j hj.le z hz).differentiableAt.hasDerivAt
    rcases lt_or_ge j m with hjm | hjm
    · -- a fast factor
      obtain ⟨i, hi⟩ : ∃ i, m - j = i + 1 := ⟨m - j - 1, by omega⟩
      have hi1 : m - (j + 1) = i := by omega
      have hi2 : M - 1 - j = n + i := by omega
      have him : i < m := by omega
      have hf := hfast z hz
      have hL0 := hf.lead_ne_zero him.le
      have hL1 := hf.lead_ne_zero (show i + 1 ≤ m from him)
      have hri := hf.ne_zero him
      have hdl := (hf.analyticAt_lead (show i + 1 ≤ m from him)).differentiableAt.hasDerivAt
      have e0 : l (i + 1) z = l i z * -(r (n + i) z) := lead_succ _ i z
      have hd : deriv (fun z => adj r M φ j z * l (i + 1) z) z
          = deriv (adj r M φ j) z * l (i + 1) z + adj r M φ j z * deriv (l (i + 1)) z := (hdψ.mul hdl).deriv
      have e1 : adj r M φ (j + 1) z * l i z = adj r M φ j z * l (i + 1) z
          + (r (n + i) z)⁻¹ * (deriv (fun z => adj r M φ j z * l (i + 1) z) z
            - deriv (l (i + 1)) z / l (i + 1) z * (adj r M φ j z * l (i + 1) z)) := by
        rw [hd]
        have hL1' : l (i + 1) z ≠ 0 := hL1
        have e2 : deriv (adj r M φ j) z * l (i + 1) z + adj r M φ j z * deriv (l (i + 1)) z
            - deriv (l (i + 1)) z / l (i + 1) z * (adj r M φ j z * l (i + 1) z) = deriv (adj r M φ j) z * l (i + 1) z := by
          field_simp
          ring
        rw [e2]
        change (-deriv (adj r M φ j) z - r (M - 1 - j) z * adj r M φ j z) * l i z = _
        rw [hi2, e0]
        field_simp
        ring
      have h3 : ‖deriv (l (i + 1)) z / l (i + 1) z‖ ≤ m * η := by
        rw [norm_div, div_le_iff₀ (norm_pos_iff.2 hL1)]
        exact hf.norm_logDeriv_lead_le hη him
      have ha' : a j = 1 + θ * (m * η) := by rw [ha]; simp only [hjm, ite_true]
      have hb' : b j = θ := by rw [hb]; simp only [hjm, ite_true]
      simp only [hi1, hi]
      rw [e1, ha', hb']
      calc _ ≤ ‖adj r M φ j z * l (i + 1) z‖ + θ * (‖deriv (fun z => adj r M φ j z * l (i + 1) z) z‖
            + m * η * ‖adj r M φ j z * l (i + 1) z‖) := by
            refine (norm_add_le _ _).trans (add_le_add le_rfl ?_)
            rw [norm_mul]
            refine mul_le_mul (hf.norm_inv_le him) ((norm_sub_le _ _).trans (add_le_add le_rfl ?_)) (norm_nonneg _) hθ
            rw [norm_mul]
            exact mul_le_mul_of_nonneg_right h3 (norm_nonneg _)
        _ = _ := by ring
    · -- an active factor
      have h1 : ∀ i, m ≤ i → l (m - i) = fun _ => 1 := fun i hi => by
        rw [Nat.sub_eq_zero_of_le hi]
        funext z
        simp [hl, lead]
      have ha' : a j = B := by rw [ha]; simp only [Nat.not_lt.2 hjm, ite_false]
      have hb' : b j = 1 := by rw [hb]; simp only [Nat.not_lt.2 hjm, ite_false]
      simp only [h1 j hjm, h1 (j + 1) (Nat.le_succ_of_le hjm), mul_one]
      rw [ha', hb', one_mul]
      change ‖-deriv (adj r M φ j) z - r (M - 1 - j) z * adj r M φ j z‖ ≤ _
      refine (norm_sub_le _ _).trans ?_
      rw [norm_neg, norm_mul, add_comm]
      exact add_le_add (mul_le_mul_of_nonneg_right (hact z hz _ (by omega)).2 (norm_nonneg _)) le_rfl
  · rcases Nat.eq_zero_or_pos M with h0 | h0
    · rw [h0]; exact subset_nb (by simpa using hΔ.le) hz
    · have hm : (M : ℝ) ≠ 0 := Nat.cast_ne_zero.2 h0.ne'
      exact subset_nb (by rw [div_self hm]; simp) hz

end GaussianCount
