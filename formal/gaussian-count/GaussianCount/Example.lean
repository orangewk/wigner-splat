module

public import GaussianCount.Count

/-!
# The hypotheses of the theorems can be satisfied

Examples with a jump of order `0`: the characteristic function of an interval, and the characteristic function of a
cylinder in `ℝ^d` with an arbitrary axis.  For the interval the theorems are also applied.
-/

@[expose] public section

open MeasureTheory Polynomial Set
open scoped RealInnerProductSpace

namespace GaussianCount

/-- A function that is `1` on `(0, 1)` and `0` on `(-1, 0)` has a jump of order `0`. -/
lemma hasJump_of_eq {f : ℝ → ℂ} (h1 : ∀ x ∈ Ioo (0 : ℝ) 1, f x = 1) (h0 : ∀ x ∈ Ioo (-1 : ℝ) 0, f x = 0) :
    HasJump f 0 0 1 1 0 0 1 0 := by
  refine ⟨?_, Filter.Eventually.of_forall fun x hx hx1 => ?_, Filter.Eventually.of_forall fun x hx hx1 => ?_⟩
  · rw [degree_zero]
    exact WithBot.bot_lt_coe _
  · rw [zero_add, h1 x ⟨hx, hx1⟩]
    simp
  · rw [zero_add, h0 x ⟨hx, hx1⟩]
    simp

/-- The hypotheses of `error_lower_bound` and of `count_lower_bound_real` hold for the characteristic function of `(0, 1)`. -/
theorem interval_hasJump :
    MemLp ((Ioo (0 : ℝ) 1).indicator fun _ => (1 : ℂ)) 2 volume ∧
      IntegrableOn ((Ioo (0 : ℝ) 1).indicator fun _ => (1 : ℂ)) (Ioo (-1) 1) ∧
      HasJump ((Ioo (0 : ℝ) 1).indicator fun _ => (1 : ℂ)) 0 0 1 1 0 0 1 0 := by
  have hfin : volume (Ioo (0 : ℝ) 1) ≠ ⊤ := by simp
  refine ⟨memLp_indicator_const 2 measurableSet_Ioo.nullMeasurableSet 1 (Or.inr hfin), ?_, hasJump_of_eq (fun x hx => ?_) fun x hx => ?_⟩
  · exact ((integrable_indicator_iff measurableSet_Ioo).2 (integrableOn_const hfin)).integrableOn
  · exact indicator_of_mem hx _
  · exact indicator_of_notMem (fun h => absurd h.1 (not_lt.2 hx.2.le)) _

/-- The hypotheses of `count_lower_bound` hold for the characteristic function of a cylinder with the axis `e`. -/
theorem cylinder_hasJump {d : ℕ} (e : Rd d) (he : ‖e‖ = 1) :
    ∃ (f : Rd d → ℂ) (B : Set (Submodule.span ℝ {e})ᗮ), MemLp f 2 volume ∧ MeasurableSet B ∧ 0 < volume B ∧
      ∀ b ∈ B, ∃ (t₀ : ℝ) (p : ℂ[X]) (aR aL : ℂ), 1 ≤ ‖aR - aL‖ ∧
        HasJump (fun t : ℝ => f ((b : Rd d) + t • e)) t₀ 0 1 1 0 p aR aL := by
  set A : Set (Rd d) := {x | 0 < ⟪e, x⟫ ∧ ⟪e, x⟫ < 1 ∧ ‖x - ⟪e, x⟫ • e‖ < 1} with hA
  have hcont : Continuous fun x : Rd d => ⟪e, x⟫ := continuous_const.inner continuous_id
  have hopen : IsOpen A := (isOpen_lt continuous_const hcont).inter ((isOpen_lt hcont continuous_const).inter
    (isOpen_lt (continuous_id.sub (hcont.smul continuous_const)).norm continuous_const))
  have hsub : A ⊆ Metric.ball 0 2 := by
    rintro x ⟨h1, h2, h3⟩
    rw [mem_ball_zero_iff]
    calc ‖x‖ = ‖(x - ⟪e, x⟫ • e) + ⟪e, x⟫ • e‖ := by rw [sub_add_cancel]
      _ ≤ ‖x - ⟪e, x⟫ • e‖ + ‖⟪e, x⟫ • e‖ := norm_add_le _ _
      _ < 1 + 1 := by
        refine add_lt_add h3 ?_
        rw [norm_smul, he, mul_one, Real.norm_of_nonneg h1.le]
        exact h2
      _ = 2 := by norm_num
  have hfin : volume A ≠ ⊤ := ((measure_mono hsub).trans_lt measure_ball_lt_top).ne
  have hee : ⟪e, e⟫ = 1 := by rw [real_inner_self_eq_norm_sq, he, one_pow]
  have hinner : ∀ (b : (Submodule.span ℝ {e})ᗮ) (t : ℝ), ⟪e, (b : Rd d) + t • e⟫ = t := fun b t => by
    rw [inner_add_right, inner_smul_right, hee, mul_one, Submodule.mem_orthogonal_singleton_iff_inner_right.1 b.2, zero_add]
  refine ⟨A.indicator fun _ => 1, Metric.ball 0 1, memLp_indicator_const 2 hopen.measurableSet.nullMeasurableSet 1 (Or.inr hfin),
    measurableSet_ball, Metric.measure_ball_pos _ _ one_pos, fun b hb => ⟨0, 0, 1, 0, by simp, hasJump_of_eq ?_ ?_⟩⟩
  · intro t ht
    refine indicator_of_mem ?_ _
    refine ⟨by rw [hinner]; exact ht.1, by rw [hinner]; exact ht.2, ?_⟩
    rw [hinner, add_sub_cancel_right]
    exact mem_ball_zero_iff.1 hb
  · intro t ht
    refine indicator_of_notMem (fun h => ?_) _
    have h1 := h.1
    rw [hinner] at h1
    linarith [ht.2]

/-- Theorem 1.1 for the characteristic function of `(0, 1)` on `(-1, 1)`. -/
theorem interval_error_lower_bound :
    ∃ C K : ℝ, ∀ k : ℕ, 1 ≤ k → ∀ (c : Fin k → ℂ) (q : Fin k → ℂ[X]), (∀ j, (q j).natDegree ≤ 2) →
      Real.exp (-(C * (k : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * k)) - K) ≤
        ∫ x in Ioo (-1 : ℝ) 1, ‖(Ioo (0 : ℝ) 1).indicator (fun _ => (1 : ℂ)) x - ∑ j, c j * Complex.exp ((q j).eval (x : ℂ))‖ := by
  obtain ⟨C, hC⟩ := error_lower_bound 0 one_pos le_rfl
  obtain ⟨K, hK⟩ := hC 1 0 1 one_pos le_rfl le_rfl one_pos
  obtain ⟨-, h1, h2⟩ := interval_hasJump
  exact ⟨C, K, fun k hk c q hq => hK _ 0 1 0 h1 h2 (by simp) k hk c q hq⟩

/-- Corollary 1.2 (a) for the characteristic function of `(0, 1)`. -/
theorem interval_count_lower_bound :
    ∃ c ε₀ : ℝ, 0 < c ∧ 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ k : ℕ,
      ApproxReal ((Ioo (0 : ℝ) 1).indicator fun _ => (1 : ℂ)) ε k →
        c * (Real.log (1 / ε) / Real.log (Real.log (1 / ε))) ^ (3 / 2 : ℝ) ≤ k := by
  obtain ⟨c, hc, h⟩ := count_lower_bound_real 0 one_pos le_rfl
  obtain ⟨h0, -, h2⟩ := interval_hasJump
  obtain ⟨ε₀, hε₀, h3⟩ := h _ h0 0 1 0 0 1 0 one_pos le_rfl le_rfl one_ne_zero h2
  exact ⟨c, ε₀, hc, hε₀, h3⟩

end GaussianCount
