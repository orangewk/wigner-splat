module

public import GaussianLimits.Calculus
public import Mathlib.Analysis.Calculus.ContDiff.Bounds
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Complex.Liouville
public import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
public import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

/-!
# Derivatives of entire functions of several variables

Cauchy's estimate bounds all derivatives by the values.  Hence locally uniform convergence implies locally
uniform convergence of all derivatives, and rapid decrease in strips around `ℝ^d` implies that the
restriction to `ℝ^d` is a Schwartz function.
-/

@[expose] public section

open Filter Topology Metric
open scoped ContDiff SchwartzMap

namespace GaussianLimits

section general

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F] [NormedSpace ℂ F]

/-- **Cauchy's estimate** on the ball of radius one. -/
lemma norm_fderiv_le_of_forall_ball {G : E → F} (hG : Differentiable ℂ G) {z : E} {B : ℝ}
    (h : ∀ w, ‖w - z‖ ≤ 1 → ‖G w‖ ≤ B) : ‖fderiv ℂ G z‖ ≤ B := by
  have hB : 0 ≤ B := (norm_nonneg _).trans (h z (by simp))
  refine ContinuousLinearMap.opNorm_le_bound _ hB fun v => ?_
  by_cases hv : v = 0
  · simp [hv]
  have hv' : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 hv
  set u : E := ((‖v‖⁻¹ : ℝ) : ℂ) • v with hu
  have hu1 : ‖u‖ = 1 := by
    rw [hu, norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ hv']
  have hg : ∀ t : ℂ, HasDerivAt (fun t : ℂ => G (z + t • u)) (fderiv ℂ G (z + t • u) u) t := by
    intro t
    have h1 : HasDerivAt (fun t : ℂ => z + t • u) u t := by
      simpa using ((hasDerivAt_id t).smul_const u).const_add z
    exact (hG _).hasFDerivAt.comp_hasDerivAt t h1
  have hsph : ∀ t ∈ sphere (0 : ℂ) 1, ‖G (z + t • u)‖ ≤ B := by
    intro t ht
    refine h _ ?_
    rw [add_sub_cancel_left, norm_smul, hu1, mul_one]
    exact (mem_sphere_zero_iff_norm.1 ht).le
  have hdiff : Differentiable ℂ fun t : ℂ => G (z + t • u) := fun t => (hg t).differentiableAt
  have h2 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le one_pos hdiff.diffContOnCl hsph
  rw [(hg 0).deriv, zero_smul, add_zero, div_one] at h2
  have h3 : v = ((‖v‖ : ℝ) : ℂ) • u := by
    rw [hu, smul_smul, ← Complex.ofReal_mul, mul_inv_cancel₀ hv', Complex.ofReal_one, one_smul]
  calc ‖fderiv ℂ G z v‖ = ‖fderiv ℂ G z (((‖v‖ : ℝ) : ℂ) • u)‖ := by rw [← h3]
    _ = ‖v‖ * ‖fderiv ℂ G z u‖ := by rw [map_smul, norm_smul, Complex.norm_real, norm_norm]
    _ ≤ ‖v‖ * B := by gcongr
    _ = B * ‖v‖ := mul_comm _ _

lemma norm_iteratedFDeriv_le_of_forall_ball (l : ℕ) {G : E → F} (hG : ContDiff ℂ ∞ G) {z : E} {B : ℝ}
    (h : ∀ w, ‖w - z‖ ≤ l → ‖G w‖ ≤ B) : ‖iteratedFDeriv ℂ l G z‖ ≤ B := by
  induction l generalizing z with
  | zero =>
    rw [norm_iteratedFDeriv_zero]
    exact h z (by simp)
  | succ l ih =>
    rw [← norm_fderiv_iteratedFDeriv]
    refine norm_fderiv_le_of_forall_ball
      (hG.differentiable_iteratedFDeriv (by exact_mod_cast ENat.natCast_lt_top l)) fun w hw =>
        ih fun w' hw' => h w' ?_
    push_cast
    exact (norm_sub_le_norm_sub_add_norm_sub w' w z).trans (add_le_add hw' hw)

/-- Locally uniform convergence of entire functions implies locally uniform convergence of all
derivatives. -/
theorem tendstoLocallyUniformly_iteratedFDeriv [ProperSpace E] {G : ℕ → E → F} {G' : E → F}
    (hG : ∀ n, ContDiff ℂ ∞ (G n)) (hG' : ContDiff ℂ ∞ G') (h : TendstoLocallyUniformly G G' atTop)
    (l : ℕ) :
    TendstoLocallyUniformly (fun n => iteratedFDeriv ℂ l (G n)) (iteratedFDeriv ℂ l G') atTop := by
  rw [tendstoLocallyUniformly_iff_forall_isCompact] at h ⊢
  intro K hK
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  have h1 := h (closedBall 0 (R + l)) (isCompact_closedBall _ _)
  rw [Metric.tendstoUniformlyOn_iff] at h1 ⊢
  intro ε hε
  have hl : ((l : ℕ) : WithTop ℕ∞) ≤ ∞ := by exact_mod_cast le_top
  filter_upwards [h1 (ε / 2) (half_pos hε)] with n hn z hz
  rw [dist_eq_norm, ← iteratedFDeriv_sub_apply (hG'.of_le hl).contDiffAt ((hG n).of_le hl).contDiffAt]
  refine (norm_iteratedFDeriv_le_of_forall_ball l (hG'.sub (hG n)) (B := ε / 2) fun w hw => ?_).trans_lt
    (half_lt_self hε)
  have hw' : w ∈ closedBall (0 : E) (R + l) := by
    rw [mem_closedBall_zero_iff]
    have h2 := mem_closedBall_zero_iff.1 (hR hz)
    calc ‖w‖ = ‖z + (w - z)‖ := by congr 1; abel
      _ ≤ R + l := (norm_add_le _ _).trans (add_le_add h2 hw)
  have h3 := hn w hw'
  rw [dist_eq_norm] at h3
  exact h3.le

end general

/-! ### Restriction to real points -/

variable {d : ℕ}

lemma contDiff_comp_toC {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {G : (Fin d → ℂ) → F}
    (hG : ContDiff ℂ ∞ G) : ContDiff ℝ ∞ fun x : Fin d → ℝ => G (toC x) :=
  (hG.restrict_scalars ℝ).comp (toCL d).contDiff

/-- Restriction of a complex linear map to `ℝ^d`. -/
noncomputable def restrictReal (d : ℕ) (F : Type*) [NormedAddCommGroup F] [NormedSpace ℂ F] :
    ((Fin d → ℂ) →L[ℂ] F) →L[ℝ] ((Fin d → ℝ) →L[ℝ] F) :=
  LinearMap.mkContinuous
    { toFun := fun L => (L.restrictScalars ℝ).comp (toCL d)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } 1 fun L => by
    rw [one_mul]
    refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun x => ?_
    calc ‖L (toC x)‖ ≤ ‖L‖ * ‖toC x‖ := L.le_opNorm _
      _ = ‖L‖ * ‖x‖ := by rw [norm_toC]

lemma norm_restrictReal_le (d : ℕ) (F : Type*) [NormedAddCommGroup F] [NormedSpace ℂ F] :
    ‖restrictReal d F‖ ≤ 1 := LinearMap.mkContinuous_norm_le _ zero_le_one _

lemma fderiv_comp_toC {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {G : (Fin d → ℂ) → F}
    (hG : ContDiff ℂ ∞ G) :
    fderiv ℝ (fun x : Fin d → ℝ => G (toC x)) = restrictReal d F ∘ fun x => fderiv ℂ G (toC x) := by
  ext1 x
  exact ((((hG.differentiable (by simp)) (toC x)).hasFDerivAt.restrictScalars ℝ).comp x
    (toCL d).hasFDerivAt).fderiv

/-- The derivatives on `ℝ^d` are bounded by the values in a complex neighbourhood. -/
lemma norm_iteratedFDeriv_comp_toC_le (l : ℕ) :
    ∀ {F : Type} [NormedAddCommGroup F] [NormedSpace ℂ F] {G : (Fin d → ℂ) → F}, ContDiff ℂ ∞ G →
      ∀ {x : Fin d → ℝ} {B : ℝ}, (∀ w, ‖w - toC x‖ ≤ l → ‖G w‖ ≤ B) →
      ‖iteratedFDeriv ℝ l (fun x : Fin d → ℝ => G (toC x)) x‖ ≤ B := by
  induction l with
  | zero =>
    intro F _ _ G hG x B h
    rw [norm_iteratedFDeriv_zero]
    exact h (toC x) (by simp)
  | succ l ih =>
    intro F _ _ G hG x B h
    have hG1 : ContDiff ℂ ∞ (fderiv ℂ G) := hG.fderiv_right (m := ∞) (by simp)
    rw [← norm_iteratedFDeriv_fderiv, fderiv_comp_toC hG]
    have hl : ((l : ℕ) : WithTop ℕ∞) ≤ ∞ := by exact_mod_cast le_top
    refine ((restrictReal d F).norm_iteratedFDeriv_comp_left (contDiff_comp_toC hG1).contDiffAt hl).trans ?_
    have h1 : ‖iteratedFDeriv ℝ l (fun x : Fin d → ℝ => fderiv ℂ G (toC x)) x‖ ≤ B := by
      refine ih hG1 fun w hw => norm_fderiv_le_of_forall_ball (hG.differentiable (by simp)) fun w' hw' =>
        h w' ?_
      push_cast
      rw [add_comm]
      exact (norm_sub_le_norm_sub_add_norm_sub w' w (toC x)).trans (add_le_add hw' hw)
    calc _ ≤ 1 * ‖iteratedFDeriv ℝ l (fun x : Fin d → ℝ => fderiv ℂ G (toC x)) x‖ := by
          gcongr; exact norm_restrictReal_le d F
      _ ≤ B := by rw [one_mul]; exact h1

lemma pow_mul_norm_iteratedFDeriv_le (k l : ℕ) {G : (Fin d → ℂ) → ℂ} (hG : ContDiff ℂ ∞ G) {x : Fin d → ℝ}
    {B : ℝ} (h : ∀ w, ‖w - toC x‖ ≤ l → ‖x‖ ^ k * ‖G w‖ ≤ B) :
    ‖x‖ ^ k * ‖iteratedFDeriv ℝ l (fun x : Fin d → ℝ => G (toC x)) x‖ ≤ B := by
  rcases (pow_nonneg (norm_nonneg x) k).eq_or_lt with h0 | h0
  · have := h (toC x) (by simp)
    rw [← h0, zero_mul] at this ⊢
    exact this
  · rw [mul_comm, ← le_div_iff₀ h0]
    refine norm_iteratedFDeriv_comp_toC_le l hG fun w hw => ?_
    rw [le_div_iff₀ h0, mul_comm]
    exact h w hw

/-- An entire function that decreases rapidly in strips restricts to a Schwartz function. -/
noncomputable def schwartzOfEntire (G : (Fin d → ℂ) → ℂ) (hG : ContDiff ℂ ∞ G)
    (h : ∀ k l : ℕ, ∃ B : ℝ, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l → ‖x‖ ^ k * ‖G w‖ ≤ B) :
    𝓢(Fin d → ℝ, ℂ) where
  toFun x := G (toC x)
  smooth' := contDiff_comp_toC hG
  decay' k l := by
    obtain ⟨B, hB⟩ := h k l
    exact ⟨B, fun x => pow_mul_norm_iteratedFDeriv_le k l hG (hB x)⟩

@[simp] lemma schwartzOfEntire_apply (G : (Fin d → ℂ) → ℂ) (hG : ContDiff ℂ ∞ G) (h) (x : Fin d → ℝ) :
    schwartzOfEntire G hG h x = G (toC x) := rfl

/-- Convergence in the Schwartz space from weighted uniform convergence in strips. -/
theorem tendsto_schwartz {f : ℕ → 𝓢(Fin d → ℝ, ℂ)} {f' : 𝓢(Fin d → ℝ, ℂ)} {G : ℕ → (Fin d → ℂ) → ℂ}
    {G' : (Fin d → ℂ) → ℂ} (hG : ∀ n, ContDiff ℂ ∞ (G n)) (hG' : ContDiff ℂ ∞ G')
    (hf : ∀ n x, f n x = G n (toC x)) (hf' : ∀ x, f' x = G' (toC x))
    (h : ∀ k l : ℕ, ∃ ε : ℕ → ℝ, Tendsto ε atTop (𝓝 0) ∧ ∀ᶠ n in atTop, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ),
      ‖w - toC x‖ ≤ l → ‖x‖ ^ k * ‖G n w - G' w‖ ≤ ε n) :
    Tendsto f atTop (𝓝 f') := by
  rw [(schwartz_withSeminorms ℝ (Fin d → ℝ) ℂ).tendsto_nhds]
  rintro ⟨k, l⟩ δ hδ
  obtain ⟨ε, hε, hb⟩ := h k l
  filter_upwards [hb, hε.eventually (gt_mem_nhds hδ)] with n hn hn'
  have h0 : 0 ≤ ε n := le_trans (by positivity) (hn 0 (toC 0) (by simp))
  refine lt_of_le_of_lt ?_ hn'
  refine SchwartzMap.seminorm_le_bound ℝ k l (f n - f') h0 fun x => ?_
  have e : (⇑(f n - f') : (Fin d → ℝ) → ℂ) = fun x => (G n - G') (toC x) := by
    ext1 y
    rw [sub_apply, hf, hf', Pi.sub_apply]
  rw [e]
  exact pow_mul_norm_iteratedFDeriv_le k l ((hG n).sub hG') (hn x)

end GaussianLimits
