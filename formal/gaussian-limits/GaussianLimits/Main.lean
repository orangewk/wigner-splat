module

public import GaussianLimits.Degree
public import GaussianLimits.Entire
public import GaussianLimits.Limit

/-!
# Limits of sums of `k` exponentials of polynomials

This file contains the first main theorem.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial
open scoped ContDiff

namespace GaussianLimits

variable {d : ℕ} {ι : Type*} {Ω : Set (Fin d → ℝ)}

lemma contDiff_expSum (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) : ContDiff ℂ ∞ (expSum S P p) := by
  unfold expSum
  exact ContDiff.sum fun j _ => (contDiff_eval (P j)).mul (contDiff_eval (p j)).cexp

lemma tendstoLocallyUniformly_const_mul {G : ℕ → (Fin d → ℂ) → ℂ} {G' K : (Fin d → ℂ) → ℂ} (hK : Continuous K)
    (h : TendstoLocallyUniformly G G' atTop) :
    TendstoLocallyUniformly (fun n z => K z * G n z) (fun z => K z * G' z) atTop := by
  rw [tendstoLocallyUniformly_iff_forall_isCompact] at h ⊢
  intro S hS
  obtain ⟨B, hB⟩ := hS.exists_bound_of_continuousOn hK.continuousOn
  have h1 := h S hS
  rw [Metric.tendstoUniformlyOn_iff] at h1 ⊢
  intro ε hε
  have hB' : 0 < |B| + 1 := by positivity
  filter_upwards [h1 (ε / (|B| + 1)) (div_pos hε hB')] with n hn z hz
  have h2 := hn z hz
  rw [dist_eq_norm] at h2 ⊢
  rw [← mul_sub, norm_mul]
  calc ‖K z‖ * ‖G' z - G n z‖ ≤ (|B| + 1) * ‖G' z - G n z‖ := by
        gcongr
        exact (hB z hz).trans ((le_abs_self B).trans (le_add_of_nonneg_right zero_le_one))
    _ < (|B| + 1) * (ε / (|B| + 1)) := by gcongr
    _ = ε := by field_simp

/-- **Limits of sums of `k` exponentials of polynomials.**

Let `P n j` and `p n j` be polynomials in `d` variables with `deg (P n j) ≤ s`, `deg (p n j) ≤ m` and
`p n j (0) = 0`.  Suppose that the sums `∑ j, P n j * exp (p n j)` converge to a locally integrable function
`f` in the sense of distributions on a nonempty open set `Ω ⊆ ℝ^d`.  No bound on the coefficients is assumed.
Then, along a subsequence, the indices are divided into disjoint sets `E, N 0, …, N (r - 1)` such that

* (a) the exponents with indices in `E` diverge, and those with indices in `N c` converge to `q c`, where the
  polynomials `q c` are distinct;
* (b) the partial sums over `N c` converge to `Q c * exp (q c)`, locally uniformly on `ℂ^d` with all derivatives;
* (c) `f = ∑ c, Q c * exp (q c)` almost everywhere on `Ω`;
* (d) if `s = 0` and `Q c ≠ 0`, then `deg (Q c) ≤ (μ - 1) ((m - 1) μ + 2) / 2`, where `μ` is the number of
  elements of `N c`. -/
theorem limit_of_exponential_sums {d k m s : ℕ} {Ω : Set (Fin d → ℝ)} (hΩ : IsOpen Ω) (hne : Ω.Nonempty)
    (P p : ℕ → Fin k → MvPolynomial (Fin d) ℂ)
    (hP : ∀ n j, (P n j).totalDegree ≤ s) (hp : ∀ n j, (p n j).totalDegree ≤ m)
    (hp0 : ∀ n j, eval 0 (p n j) = 0)
    (f : (Fin d → ℝ) → ℂ) (hf : LocallyIntegrableOn f Ω)
    (hlim : ∀ φ : (Fin d → ℝ) → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ Ω →
      Tendsto (fun n => ∫ x, (∑ j, eval (toC x) (P n j) * Complex.exp (eval (toC x) (p n j))) * φ x) atTop
        (𝓝 (∫ x, f x * φ x))) :
    ∃ (θ : ℕ → ℕ) (r : ℕ) (E : Finset (Fin k)) (N : Fin r → Finset (Fin k))
      (q Q : Fin r → MvPolynomial (Fin d) ℂ),
      StrictMono θ ∧
      ((∀ c, (N c).Nonempty) ∧ (∀ c, Disjoint E (N c)) ∧ (∀ c c', c ≠ c' → Disjoint (N c) (N c')) ∧
        ∀ j, j ∈ E ∨ ∃ c, j ∈ N c) ∧
      -- (a)
      ((∀ j ∈ E, Tendsto (fun n => coeffNorm (p (θ n) j)) atTop atTop) ∧ Function.Injective q ∧
        ∀ c, ∀ j ∈ N c, ∀ α, Tendsto (fun n => (p (θ n) j).coeff α) atTop (𝓝 ((q c).coeff α))) ∧
      -- (b)
      (∀ c l, TendstoLocallyUniformly
        (fun n => iteratedFDeriv ℂ l fun z : Fin d → ℂ =>
          ∑ j ∈ N c, eval z (P (θ n) j) * Complex.exp (eval z (p (θ n) j)))
        (iteratedFDeriv ℂ l fun z : Fin d → ℂ => eval z (Q c) * Complex.exp (eval z (q c))) atTop) ∧
      -- (c)
      (∀ᵐ x ∂volume.restrict Ω, f x = ∑ c, eval (toC x) (Q c) * Complex.exp (eval (toC x) (q c))) ∧
      -- (d)
      (s = 0 → ∀ c, Q c ≠ 0 → 2 * (Q c).totalDegree ≤ ((N c).card - 1) * ((m - 1) * (N c).card + 2)) := by
  classical
  have hp0' : ∀ n j, constantCoeff (p n j) = 0 := fun n j => by rw [← hp0 n j, eval_zero]
  obtain ⟨θ, E, cl, Q, hθ, hE, hcl, hconv, hfQ⟩ := exists_limit hΩ hne P p hP hp hp0' hf
    fun φ => hlim φ.1 φ.2.1 φ.2.2.1 φ.2.2.2
  set 𝒬 := Eᶜ.image cl with h𝒬
  let e : Fin 𝒬.card ≃ 𝒬 := 𝒬.equivFin.symm
  let q : Fin 𝒬.card → MvPolynomial (Fin d) ℂ := fun c => (e c).1
  let N : Fin 𝒬.card → Finset (Fin k) := fun c => Eᶜ.filter fun j => cl j = q c
  have hq𝒬 : ∀ c, q c ∈ 𝒬 := fun c => (e c).2
  have hqi : Function.Injective q := fun c c' h => e.injective (Subtype.ext h)
  have hN : ∀ c, ∀ j ∈ N c, j ∉ E ∧ cl j = q c := fun c j hj =>
    ⟨Finset.mem_compl.1 (Finset.mem_filter.1 hj).1, (Finset.mem_filter.1 hj).2⟩
  have hqc : ∀ c, ∀ j ∈ N c, ∀ α, Tendsto (fun n => (p (θ n) j).coeff α) atTop (𝓝 ((q c).coeff α)) := by
    intro c j hj α
    obtain ⟨h1, h2⟩ := hN c j hj
    rw [← h2]
    exact hcl j h1 α
  have hNne : ∀ c, (N c).Nonempty := by
    intro c
    obtain ⟨j, hj, hjc⟩ := Finset.mem_image.1 (hq𝒬 c)
    exact ⟨j, Finset.mem_filter.2 ⟨hj, hjc⟩⟩
  refine ⟨θ, 𝒬.card, E, N, q, fun c => Q (q c), hθ, ⟨hNne, fun c => ?_, fun c c' hcc' => ?_, fun j => ?_⟩,
    ⟨hE, hqi, hqc⟩, fun c l => ?_, ?_, fun hs c hQ => ?_⟩
  · exact Finset.disjoint_left.2 fun j hj hj' => (hN c j hj').1 hj
  · exact Finset.disjoint_left.2 fun j hj hj' => hcc' (hqi ((hN c j hj).2.symm.trans (hN c' j hj').2))
  · by_cases hj : j ∈ E
    · exact Or.inl hj
    · right
      have h1 : cl j ∈ 𝒬 := Finset.mem_image_of_mem cl (Finset.mem_compl.2 hj)
      refine ⟨e.symm ⟨cl j, h1⟩, Finset.mem_filter.2 ⟨Finset.mem_compl.2 hj, ?_⟩⟩
      simp only [q, Equiv.apply_symm_apply]
  · -- (b)
    refine tendstoLocallyUniformly_iteratedFDeriv (fun n => contDiff_expSum (N c) (P (θ n)) (p (θ n)))
      ((contDiff_eval (Q (q c))).mul (contDiff_eval (q c)).cexp) ?_ l
    have h1 := tendstoLocallyUniformly_const_mul (K := fun z => Complex.exp (eval z (q c)))
      (contDiff_eval (q c)).cexp.continuous (hconv (q c) (hq𝒬 c)).tendstoLocallyUniformly
    simp only [← expSum_eq_exp_mul] at h1
    simpa only [mul_comm] using h1
  · -- (c)
    filter_upwards [hfQ] with x hx
    rw [hx, expSum, ← Finset.sum_coe_sort]
    exact (Fintype.sum_equiv e _ _ fun c => rfl).symm
  · -- (d)
    subst hs
    have hqd : ∀ j ∈ N c, (q c).totalDegree ≤ m ∧ constantCoeff (q c) = 0 := by
      intro j hj
      refine ⟨(coeffNorm_sub_tendsto (fun n => hp (θ n) j) (hqc c j hj)).1, ?_⟩
      rw [constantCoeff_eq]
      refine tendsto_nhds_unique (hqc c j hj 0) (tendsto_const_nhds.congr fun n => ?_)
      rw [← constantCoeff_eq, hp0']
    refine totalDegree_le_of_tendsto (N c) (fun n j => (P (θ n) j).coeff 0) (fun n j => p (θ n) j - q c)
      (fun n j hj => (totalDegree_sub _ _).trans (max_le (hp _ _) (hqd j hj).1))
      (fun n j hj => by rw [map_sub, hp0', (hqd j hj).2, sub_zero])
      (fun j hj α => by simpa using (hqc c j hj α).sub_const ((q c).coeff α)) hQ ?_
    have h1 := (hconv (q c) (hq𝒬 c)).tendstoLocallyUniformly
    have h2 : ∀ n, (fun j => C ((P (θ n) j).coeff 0)) = P (θ n) := fun n =>
      funext fun j => (totalDegree_eq_zero_iff_eq_C.1 (Nat.le_zero.1 (hP (θ n) j))).symm
    simpa only [h2] using h1

end GaussianLimits
