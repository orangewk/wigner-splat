module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Algebra.Order.Field

/-!
# Subsequences that converge or escape to infinity
-/

@[expose] public section

open Filter Topology

namespace GaussianLimits

/-- Along a subsequence every component converges, or its norm tends to infinity and the normalized
component converges. -/
theorem exists_subseq_tendsto_or_escape {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {ι : Type*} [Finite ι] (a : ℕ → ι → E) :
    ∃ θ : ℕ → ℕ, StrictMono θ ∧ ∀ j, (∃ b, Tendsto (fun n => a (θ n) j) atTop (𝓝 b)) ∨
      (Tendsto (fun n => ‖a (θ n) j‖) atTop atTop ∧
        ∃ b, ‖b‖ = 1 ∧ Tendsto (fun n => ‖a (θ n) j‖⁻¹ • a (θ n) j) atTop (𝓝 b)) := by
  have := FiniteDimensional.proper ℝ E
  have hpos : ∀ n j, 0 < 1 + ‖a n j‖ := fun n j => by positivity
  let x : ℕ → ι → ℝ × E := fun n j => ((1 + ‖a n j‖)⁻¹, (1 + ‖a n j‖)⁻¹ • a n j)
  have hcomp : IsCompact (Set.univ.pi fun _ : ι => Set.Icc (0 : ℝ) 1 ×ˢ Metric.closedBall (0 : E) 1) :=
    isCompact_univ_pi fun _ => isCompact_Icc.prod (isCompact_closedBall _ _)
  obtain ⟨u, -, θ, hθ, hu⟩ := hcomp.tendsto_subseq (x := x) fun n j _ => by
    refine ⟨⟨(inv_pos.2 (hpos n j)).le, inv_le_one_of_one_le₀ (by linarith [norm_nonneg (a n j)])⟩, ?_⟩
    rw [mem_closedBall_zero_iff, norm_smul, norm_inv, Real.norm_of_nonneg (hpos n j).le,
      inv_mul_le_one₀ (hpos n j)]
    linarith
  refine ⟨θ, hθ, fun j => ?_⟩
  have h1 : Tendsto (fun n => (1 + ‖a (θ n) j‖)⁻¹) atTop (𝓝 (u j).1) :=
    (continuous_fst.tendsto _).comp ((tendsto_pi_nhds.1 hu) j)
  have h2 : Tendsto (fun n => (1 + ‖a (θ n) j‖)⁻¹ • a (θ n) j) atTop (𝓝 (u j).2) :=
    (continuous_snd.tendsto _).comp ((tendsto_pi_nhds.1 hu) j)
  by_cases h0 : (u j).1 = 0
  · right
    rw [h0] at h1
    have h3 : Tendsto (fun n => 1 + ‖a (θ n) j‖) atTop atTop := by
      have h4 : Tendsto (fun n => (1 + ‖a (θ n) j‖)⁻¹) atTop (𝓝[>] 0) :=
        tendsto_nhdsWithin_iff.2 ⟨h1, Eventually.of_forall fun n => inv_pos.2 (hpos _ _)⟩
      exact h4.inv_tendsto_nhdsGT_zero.congr fun n => by simp
    have h5 : Tendsto (fun n => ‖a (θ n) j‖) atTop atTop := by
      simpa using tendsto_atTop_add_const_left atTop (-1 : ℝ) h3
    have h6 : Tendsto (fun n => ‖a (θ n) j‖⁻¹ + 1) atTop (𝓝 (0 + 1)) :=
      (tendsto_inv_atTop_zero.comp h5).add_const 1
    have h7 : Tendsto (fun n => ‖a (θ n) j‖⁻¹ • a (θ n) j) atTop (𝓝 (u j).2) := by
      have h8 := h6.smul h2
      rw [zero_add, one_smul] at h8
      refine h8.congr' ?_
      filter_upwards [h5.eventually_gt_atTop 0] with n hn
      rw [smul_smul]
      congr 1
      have := (hpos (θ n) j).ne'
      field_simp
    refine ⟨h5, (u j).2, ?_, h7⟩
    refine tendsto_nhds_unique h7.norm (tendsto_const_nhds.congr' ?_)
    filter_upwards [h5.eventually_gt_atTop 0] with n hn
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
  · left
    refine ⟨(u j).1⁻¹ • (u j).2, ((h1.inv₀ h0).smul h2).congr fun n => ?_⟩
    rw [inv_inv, smul_smul, mul_inv_cancel₀ (hpos _ _).ne', one_smul]

end GaussianLimits
