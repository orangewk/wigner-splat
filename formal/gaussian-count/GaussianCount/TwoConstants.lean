module

public import GaussianCount.Interpolation
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# A two-constants estimate (it replaces Lemma 5.1 of the paper)

An entire function that is bounded by `M` for `‖x‖ ≤ 8ρ` and by `η` on a subset of `[ρ, 2ρ]` of measure at least
`0.4ρ` is bounded by `C η^χ M^(1-χ)` for `‖x‖ ≤ ρ`.  The paper uses harmonic measure for this.  The proof here
interpolates the function at `N` separated points of the subset and applies the maximum principle to the quotient
of the error by the nodal polynomial.
-/

@[expose] public section

open Set MeasureTheory

namespace GaussianCount

/-- The estimate for a fixed number `N` of nodes. -/
lemma two_constants_aux {ρ : ℝ} (hρ : 0 < ρ) {Ψ : ℂ → ℂ} (hΨ : Differentiable ℂ Ψ) {M η : ℝ} (hη : 0 ≤ η) {E : Set ℝ}
    (hE : E ⊆ Icc ρ (2 * ρ)) (hvol : ENNReal.ofReal (2 / 5 * ρ) ≤ volume E)
    (hM : ∀ x, ‖x‖ ≤ 8 * ρ → ‖Ψ x‖ ≤ M) (hEη : ∀ t ∈ E, ‖Ψ (t : ℂ)‖ ≤ η) {N : ℕ} (hN : 0 < N) {x : ℂ} (hx : ‖x‖ ≤ ρ) :
    ‖Ψ x‖ ≤ 2 * η * 600 ^ N + M / 2 ^ N := by
  obtain ⟨p, hpE, hp⟩ := exists_separated (by positivity) hvol hN
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  have hpI : ∀ i < N, p i ∈ Icc ρ (2 * ρ) := fun i hi => hE (hpE i hi)
  set v : ℕ → ℂ := fun j => (p j : ℂ) with hv
  have hvn : ∀ j < N, ‖v j‖ = p j := fun j hj => by
    rw [hv]; simp only [Complex.norm_real]
    exact Real.norm_of_nonneg (hρ.le.trans (hpI j hj).1)
  have hinj : Set.InjOn v (Finset.range N) := by
    intro i hi j hj hij
    have hij' : p i = p j := Complex.ofReal_injective hij
    have hi' := Finset.mem_range.1 hi
    have hj' := Finset.mem_range.1 hj
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have h1 := hp i j h hj'
      have h2 : (0 : ℝ) < (j : ℝ) - i := sub_pos.2 (by exact_mod_cast h)
      have h3 : 0 < ((j : ℝ) - i) * (2 / 5 * ρ / (2 * N)) := by positivity
      linarith
    · have h1 := hp j i h hi'
      have h2 : (0 : ℝ) < (i : ℝ) - j := sub_pos.2 (by exact_mod_cast h)
      have h3 : 0 < ((i : ℝ) - j) * (2 / 5 * ρ / (2 * N)) := by positivity
      linarith
  -- the interpolating polynomial
  set P := Lagrange.interpolate (Finset.range N) v (fun i => Ψ (v i)) with hP
  have hPv : ∀ i < N, P.eval (v i) = Ψ (v i) := fun i hi =>
    Lagrange.eval_interpolate_at_node _ hinj (Finset.mem_range.2 hi)
  have hPle : ∀ y : ℂ, ‖y‖ ≤ 8 * ρ → ‖P.eval y‖ ≤ η * 600 ^ N := by
    intro y hy
    have hb : ∀ i ∈ Finset.range N, ‖(Lagrange.basis (Finset.range N) v i).eval y‖ ≤ 100 ^ (N - 1) * Real.exp N := by
      intro i hi
      have h1 := norm_basis_le (p := p) (L := 2 / 5 * ρ) (R := 10 * ρ) (by positivity) hp (Finset.mem_range.1 hi) (x := y)
        (fun j hj => by
          refine (norm_sub_le _ _).trans ?_
          have h2 := hvn j hj
          rw [hv] at h2
          simp only at h2
          rw [h2]
          linarith [(hpI j hj).2])
      have h2 : 4 * (10 * ρ) / (2 / 5 * ρ) = 100 := by field_simp; norm_num
      rwa [h2] at h1
    rw [hP, Lagrange.interpolate_apply, Polynomial.eval_finsetSum]
    calc ‖∑ i ∈ Finset.range N, (Polynomial.C (Ψ (v i)) * Lagrange.basis (Finset.range N) v i).eval y‖
        ≤ ∑ i ∈ Finset.range N, η * (100 ^ (N - 1) * Real.exp N) := by
          refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
          rw [Polynomial.eval_mul, Polynomial.eval_C, norm_mul]
          exact mul_le_mul (hEη _ (hpE i (Finset.mem_range.1 hi))) (hb i hi) (norm_nonneg _) hη
      _ = η * (N * 100 ^ (N - 1) * Real.exp N) := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
      _ ≤ η * 600 ^ N := by
          refine mul_le_mul_of_nonneg_left ?_ hη
          have h1 : (N : ℝ) ≤ 2 ^ N := by exact_mod_cast Nat.lt_two_pow_self.le
          have h2 : (100 : ℝ) ^ (N - 1) ≤ 100 ^ N := pow_le_pow_right₀ (by norm_num) (Nat.sub_le _ _)
          have h3 : Real.exp N ≤ 3 ^ N := by
            rw [← Real.exp_one_pow]
            exact pow_le_pow_left₀ (Real.exp_pos 1).le (by linarith [Real.exp_one_lt_d9]) N
          calc (N : ℝ) * 100 ^ (N - 1) * Real.exp N ≤ 2 ^ N * 100 ^ N * 3 ^ N := by gcongr
            _ = 600 ^ N := by rw [← mul_pow, ← mul_pow]; norm_num
  -- the error is divisible by the nodal polynomial
  obtain ⟨q, hq, hfq⟩ := exists_eq_prod_mul ((Finset.range N).image v) (f := fun y => Ψ y - P.eval y)
    (hΨ.sub P.differentiable) (by
      intro a ha
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ha
      rw [hPv i (Finset.mem_range.1 hi), sub_self])
  have hfq' : ∀ y, Ψ y - P.eval y = (∏ i ∈ Finset.range N, (y - v i)) * q y := fun y => by
    rw [← Finset.prod_image (g := v) (f := fun a => y - a) hinj]; exact hfq y
  set Q : ℝ := (M + η * 600 ^ N) / (6 * ρ) ^ N with hQ
  have hqle : ∀ y : ℂ, ‖y‖ ≤ 8 * ρ → ‖q y‖ ≤ Q := by
    intro y hy
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := Metric.ball 0 (8 * ρ)) Metric.isBounded_ball
      hq.diffContOnCl (fun z hz => ?_) (by rw [closure_ball _ (by positivity)]; simpa using hy)
    rw [frontier_ball _ (by positivity), mem_sphere_zero_iff_norm] at hz
    have h1 : (6 * ρ) ^ N ≤ ‖∏ i ∈ Finset.range N, (z - v i)‖ := by
      rw [norm_prod]
      calc (6 * ρ) ^ N = ∏ _i ∈ Finset.range N, 6 * ρ := by rw [Finset.prod_const, Finset.card_range]
        _ ≤ _ := Finset.prod_le_prod₀ (fun _ _ => by positivity) fun i hi => by
            have h2 := norm_sub_norm_le z (v i)
            rw [hz, hvn i (Finset.mem_range.1 hi)] at h2
            linarith [(hpI i (Finset.mem_range.1 hi)).2]
    have h2 : ‖∏ i ∈ Finset.range N, (z - v i)‖ * ‖q z‖ ≤ M + η * 600 ^ N := by
      rw [← norm_mul, ← hfq' z]
      exact (norm_sub_le _ _).trans (add_le_add (hM z hz.le) (hPle z hz.le))
    rw [hQ, le_div_iff₀ (by positivity)]
    calc ‖q z‖ * (6 * ρ) ^ N ≤ ‖q z‖ * ‖∏ i ∈ Finset.range N, (z - v i)‖ := mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
      _ ≤ _ := by rw [mul_comm]; exact h2
  have hx8 : ‖x‖ ≤ 8 * ρ := by linarith
  have h1 : ‖∏ i ∈ Finset.range N, (x - v i)‖ ≤ (3 * ρ) ^ N := by
    rw [norm_prod]
    calc _ ≤ ∏ _i ∈ Finset.range N, 3 * ρ := Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i hi => by
            have h2 := norm_sub_le x (v i)
            rw [hvn i (Finset.mem_range.1 hi)] at h2
            linarith [(hpI i (Finset.mem_range.1 hi)).2]
      _ = _ := by rw [Finset.prod_const, Finset.card_range]
  have h2 : ‖Ψ x‖ ≤ ‖P.eval x‖ + ‖∏ i ∈ Finset.range N, (x - v i)‖ * ‖q x‖ := by
    rw [← norm_mul, ← hfq' x]
    calc ‖Ψ x‖ = ‖P.eval x + (Ψ x - P.eval x)‖ := by congr 1; ring
      _ ≤ _ := norm_add_le _ _
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 (by simpa using by positivity))
  have h3 : (3 * ρ) ^ N * Q = (M + η * 600 ^ N) / 2 ^ N := by
    rw [hQ, show 6 * ρ = 2 * (3 * ρ) by ring, mul_pow 2]
    field_simp
  have h4 : (1 : ℝ) ≤ 2 ^ N := one_le_pow₀ (by norm_num)
  calc ‖Ψ x‖ ≤ η * 600 ^ N + (3 * ρ) ^ N * Q :=
        h2.trans (add_le_add (hPle x hx8) (mul_le_mul h1 (hqle x hx8) (norm_nonneg _) (by positivity)))
    _ = η * 600 ^ N + M / 2 ^ N + η * 600 ^ N / 2 ^ N := by rw [h3]; ring
    _ ≤ η * 600 ^ N + M / 2 ^ N + η * 600 ^ N := by gcongr; exact div_le_self (by positivity) h4
    _ = _ := by ring

/-- **Two-constants estimate**, in the place of Lemma 5.1. -/
theorem two_constants : ∃ χ ∈ Ioo (0 : ℝ) 1, ∃ C : ℝ, 1 ≤ C ∧ ∀ {ρ : ℝ}, 0 < ρ → ∀ {Ψ : ℂ → ℂ}, Differentiable ℂ Ψ →
    ∀ {M η : ℝ}, 0 < η → η ≤ M → ∀ {E : Set ℝ}, E ⊆ Icc ρ (2 * ρ) → ENNReal.ofReal (2 / 5 * ρ) ≤ volume E →
    (∀ x, ‖x‖ ≤ 8 * ρ → ‖Ψ x‖ ≤ M) → (∀ t ∈ E, ‖Ψ (t : ℂ)‖ ≤ η) → ∀ x, ‖x‖ ≤ ρ →
    ‖Ψ x‖ ≤ C * (η ^ χ * M ^ (1 - χ)) := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl : Real.log 2 < Real.log 1200 := Real.log_lt_log (by norm_num) (by norm_num)
  have hl0 : 0 < Real.log 1200 := hl2.trans hl
  set χ : ℝ := Real.log 2 / Real.log 1200 with hχ
  refine ⟨χ, ⟨by positivity, (div_lt_one hl0).2 hl⟩, 1201, by norm_num, ?_⟩
  intro ρ hρ Ψ hΨ M η hη hηM E hE hvol hM hEη x hx
  have hM0 : 0 < M := hη.trans_le hηM
  set u : ℝ := M / η with hu
  have hu1 : 1 ≤ u := (one_le_div hη).2 hηM
  have hu0 : 0 < u := by positivity
  set w : ℝ := Real.log u / Real.log 1200 with hw
  have hw0 : 0 ≤ w := div_nonneg (Real.log_nonneg hu1) hl0.le
  set N : ℕ := ⌊w⌋₊ + 1 with hN
  have hwN : w ≤ N := by rw [hN]; push_cast; exact (Nat.lt_floor_add_one w).le
  have hNw : (N : ℝ) ≤ w + 1 := by rw [hN]; push_cast; linarith [Nat.floor_le hw0]
  have key := two_constants_aux hρ hΨ hη.le hE hvol hM hEη (N := N) (Nat.succ_pos _) hx
  have h1 : (600 : ℝ) ^ N ≤ 600 * u ^ (1 - χ) := by
    have h2 : (600 : ℝ) ^ (w : ℝ) = u ^ (1 - χ) := by
      rw [Real.rpow_def_of_pos (by norm_num), Real.rpow_def_of_pos hu0]
      congr 1
      have h3 : Real.log 600 = Real.log 1200 - Real.log 2 := by
        rw [← Real.log_div (by norm_num) (by norm_num)]; norm_num
      rw [h3, hw, hχ]
      field_simp
    calc (600 : ℝ) ^ N = (600 : ℝ) ^ (N : ℝ) := (Real.rpow_natCast _ _).symm
      _ ≤ (600 : ℝ) ^ (w + 1) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hNw
      _ = 600 * u ^ (1 - χ) := by rw [Real.rpow_add (by norm_num), h2, Real.rpow_one, mul_comm]
  have h2 : u ^ χ ≤ 2 ^ N := by
    have h3 : (2 : ℝ) ^ (w : ℝ) = u ^ χ := by
      rw [Real.rpow_def_of_pos (by norm_num), Real.rpow_def_of_pos hu0]
      congr 1
      rw [hw, hχ]
      ring
    calc u ^ χ = (2 : ℝ) ^ (w : ℝ) := h3.symm
      _ ≤ (2 : ℝ) ^ (N : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hwN
      _ = 2 ^ N := Real.rpow_natCast _ _
  have h3 : η * u ^ (1 - χ) = η ^ χ * M ^ (1 - χ) := by
    rw [hu, Real.div_rpow hM0.le hη.le, mul_div_assoc', mul_comm, mul_div_assoc]
    rw [show η / η ^ (1 - χ) = η ^ χ by
      rw [div_eq_iff (Real.rpow_pos_of_pos hη _).ne', ← Real.rpow_add hη]; simp]
    ring
  have h4 : M / u ^ χ = η ^ χ * M ^ (1 - χ) := by
    rw [hu, Real.div_rpow hM0.le hη.le, div_div_eq_mul_div, mul_comm, mul_div_assoc]
    rw [show M / M ^ χ = M ^ (1 - χ) by
      rw [div_eq_iff (Real.rpow_pos_of_pos hM0 _).ne', ← Real.rpow_add hM0]; simp]
  calc ‖Ψ x‖ ≤ 2 * η * 600 ^ N + M / 2 ^ N := key
    _ ≤ 2 * η * (600 * u ^ (1 - χ)) + M / u ^ χ := by gcongr
    _ = 1200 * (η * u ^ (1 - χ)) + M / u ^ χ := by ring
    _ = 1201 * (η ^ χ * M ^ (1 - χ)) := by rw [h3, h4]; ring

end GaussianCount
