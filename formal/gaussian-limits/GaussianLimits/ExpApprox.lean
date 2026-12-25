module

public import GaussianLimits.Taylor
public import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

/-!
# Sums of exponentials whose exponents tend to zero

A sequential form of the estimate in `GaussianLimits.Taylor`.  If the exponents tend to zero and the
polynomials that approximate the sums converge, then the sums converge to a polynomial, and the error is
controlled on all of `ℂ^d`.
-/

@[expose] public section

open Filter Topology MvPolynomial

namespace GaussianLimits

variable {d : ℕ} {ι : Type*}

/-- `G n → G'` on `ℂ^d` with an error of at most `ε n (1 + |z|)^M exp (ε n (1 + |z|)^m)`, where `ε n → 0`. -/
def TendstoExp (m : ℕ) (G : ℕ → (Fin d → ℂ) → ℂ) (G' : (Fin d → ℂ) → ℂ) : Prop :=
  ∃ (M : ℕ) (ε : ℕ → ℝ), (∀ n, 0 ≤ ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
    ∀ n z, ‖G n z - G' z‖ ≤ ε n * (1 + ‖z‖) ^ M * Real.exp (ε n * (1 + ‖z‖) ^ m)

lemma TendstoExp.tendstoLocallyUniformly {m : ℕ} {G : ℕ → (Fin d → ℂ) → ℂ} {G' : (Fin d → ℂ) → ℂ}
    (h : TendstoExp m G G') : TendstoLocallyUniformly G G' atTop := by
  obtain ⟨M, ε, h0, hε, hb⟩ := h
  rw [tendstoLocallyUniformly_iff_forall_isCompact]
  intro K hK
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  rw [Metric.tendstoUniformlyOn_iff]
  intro δ hδ
  have h1 : Tendsto (fun n => ε n * (1 + |R|) ^ M * Real.exp (ε n * (1 + |R|) ^ m)) atTop (𝓝 0) := by
    have h2 := (hε.mul_const ((1 + |R|) ^ M)).mul
      ((Real.continuous_exp.tendsto _).comp (hε.mul_const ((1 + |R|) ^ m)))
    simpa using h2
  filter_upwards [h1.eventually (gt_mem_nhds hδ)] with n hn z hz
  rw [dist_comm, dist_eq_norm]
  refine ((hb n z).trans ?_).trans_lt hn
  have hz' : ‖z‖ ≤ |R| := (mem_closedBall_zero_iff.1 (hR hz)).trans (le_abs_self R)
  have := h0 n
  gcongr

theorem exists_taylor_seq (m s : ℕ) (S : Finset ι) (r : ℕ → ι → MvPolynomial (Fin d) ℂ)
    (hr : ∀ n, ∀ j ∈ S, (r n j).totalDegree ≤ m) (hr0 : ∀ n, ∀ j ∈ S, constantCoeff (r n j) = 0)
    (hlim : ∀ j ∈ S, ∀ α, Tendsto (fun n => (r n j).coeff α) atTop (𝓝 0)) :
    ∃ (M : ℕ) (T : ℕ → (ι → MvPolynomial (Fin d) ℂ) →ₗ[ℂ] MvPolynomial (Fin d) ℂ),
      (∀ n P, (∀ j ∈ S, (P j).totalDegree ≤ s) → (T n P).totalDegree ≤ M) ∧
      ∀ θ : ℕ → ℕ, Tendsto θ atTop atTop → ∀ P : ℕ → ι → MvPolynomial (Fin d) ℂ,
        (∀ n, ∀ j ∈ S, (P n j).totalDegree ≤ s) → ∀ Q : MvPolynomial (Fin d) ℂ,
        (∀ α, Tendsto (fun n => (T (θ n) (P n)).coeff α) atTop (𝓝 (Q.coeff α))) →
        TendstoExp m (fun n => expSum S (P n) (r (θ n))) (fun z => eval z Q) := by
  obtain ⟨M, C, hC, h⟩ := exists_taylor (d := d) m s S
  choose T hT using fun n => h (r n) (hr n) (hr0 n)
  obtain ⟨C', hC', hev⟩ := exists_norm_eval_le d M
  refine ⟨M, T, fun n P hP => (hT n P hP).1, fun θ hθ P hP Q hQ => ?_⟩
  set δ : ℕ → ℝ := fun n => ∑ j ∈ S, coeffNorm (r n j) with hδdef
  have hδ0 : ∀ n, 0 ≤ δ n := fun n => Finset.sum_nonneg fun j _ => coeffNorm_nonneg _
  have hδ : Tendsto δ atTop (𝓝 0) := by
    have h1 : ∀ j ∈ S, Tendsto (fun n => coeffNorm (r n j)) atTop (𝓝 0) := fun j hj => by
      have := (coeffNorm_sub_tendsto (T' := 0) (fun n => hr n j hj) (by simpa using hlim j hj)).2
      simpa using this
    simpa using tendsto_finsetSum S h1
  have hTd : ∀ n, (T (θ n) (P n)).totalDegree ≤ M := fun n => (hT (θ n) (P n) (hP n)).1
  obtain ⟨hQd, hTQ⟩ := coeffNorm_sub_tendsto hTd hQ
  have hTn : Tendsto (fun n => coeffNorm (T (θ n) (P n))) atTop (𝓝 (coeffNorm Q)) := by
    rw [← norm_coeffVec hQd]
    simp only [fun n => (norm_coeffVec (hTd n)).symm]
    have h1 : Tendsto (fun n => coeffVec M (T (θ n) (P n))) atTop (𝓝 (coeffVec M Q)) :=
      tendsto_pi_nhds.2 fun α => hQ α.1
    exact h1.norm
  have hδθ := hδ.comp hθ
  refine ⟨M, fun n => C * δ (θ n) * coeffNorm (T (θ n) (P n)) + C' * coeffNorm (T (θ n) (P n) - Q)
    + C * δ (θ n), fun n => ?_, ?_, fun n z => ?_⟩
  · have h1 := hδ0 (θ n)
    have h2 := coeffNorm_nonneg (T (θ n) (P n))
    have h3 := coeffNorm_nonneg (T (θ n) (P n) - Q)
    positivity
  · have := (((hδθ.const_mul C).mul hTn).add (hTQ.const_mul C')).add (hδθ.const_mul C)
    simpa [Function.comp_def] using this
  · have h1 := (hT (θ n) (P n) (hP n)).2 (δ (θ n)) (hδ0 _) (fun j hj =>
      Finset.single_le_sum (f := fun j => coeffNorm (r (θ n) j)) (fun j _ => coeffNorm_nonneg _) hj) z
    have h2 := hev (T (θ n) (P n) - Q) ((totalDegree_sub _ _).trans (max_le (hTd n) hQd)) z
    have h3 := hδ0 (θ n)
    have h4 := coeffNorm_nonneg (T (θ n) (P n))
    have h5 := coeffNorm_nonneg (T (θ n) (P n) - Q)
    set ε := C * δ (θ n) * coeffNorm (T (θ n) (P n)) + C' * coeffNorm (T (θ n) (P n) - Q) + C * δ (θ n)
      with hε
    have hε1 : C * δ (θ n) ≤ ε := by
      have : 0 ≤ C * δ (θ n) * coeffNorm (T (θ n) (P n)) + C' * coeffNorm (T (θ n) (P n) - Q) := by positivity
      linarith
    have hε0 : 0 ≤ ε := le_trans (by positivity) hε1
    have hexp : (1 : ℝ) ≤ Real.exp (ε * (1 + ‖z‖) ^ m) := Real.one_le_exp (by positivity)
    have h6 : expSum S (P n) (r (θ n)) z - eval z Q =
        (expSum S (P n) (r (θ n)) z - eval z (T (θ n) (P n))) + eval z (T (θ n) (P n) - Q) := by
      rw [map_sub]; ring
    rw [h6]
    calc _ ≤ _ := norm_add_le _ _
      _ ≤ C * δ (θ n) * coeffNorm (T (θ n) (P n)) * (1 + ‖z‖) ^ M * Real.exp (C * δ (θ n) * (1 + ‖z‖) ^ m)
          + C' * coeffNorm (T (θ n) (P n) - Q) * (1 + ‖z‖) ^ M := add_le_add h1 h2
      _ ≤ C * δ (θ n) * coeffNorm (T (θ n) (P n)) * (1 + ‖z‖) ^ M * Real.exp (ε * (1 + ‖z‖) ^ m)
          + C' * coeffNorm (T (θ n) (P n) - Q) * (1 + ‖z‖) ^ M * Real.exp (ε * (1 + ‖z‖) ^ m) := by
        refine add_le_add ?_ (le_mul_of_one_le_right (by positivity) hexp)
        gcongr
      _ = (C * δ (θ n) * coeffNorm (T (θ n) (P n)) + C' * coeffNorm (T (θ n) (P n) - Q)) * (1 + ‖z‖) ^ M
          * Real.exp (ε * (1 + ‖z‖) ^ m) := by ring
      _ ≤ ε * (1 + ‖z‖) ^ M * Real.exp (ε * (1 + ‖z‖) ^ m) := by
        gcongr
        have : 0 ≤ C * δ (θ n) := by positivity
        linarith

end GaussianLimits
