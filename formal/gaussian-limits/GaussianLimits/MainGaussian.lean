module

public import GaussianLimits.Main
public import GaussianLimits.Nondegenerate

/-!
# Weak limits of sums of `k` Gaussians

This file contains the second main theorem.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix
open scoped ContDiff SchwartzMap

namespace GaussianLimits

variable {d : ℕ}

/-- Gaussians with distinct exponents are distinct functions. -/
lemma quad_eq_of_gaussian_eq {A A' : Matrix (Fin d) (Fin d) ℂ} {b b' : Fin d → ℂ}
    (h : gaussian A b = gaussian A' b') : quad A b = quad A' b' := by
  classical
  by_contra hne
  let Q : MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ := fun q => if q = quad A b then 1 else -1
  have h1 := eq_zero_of_expSum_eq_zero (S := {quad A b, quad A' b'}) (Q := Q) (q := id) (Set.injOn_id _)
    (fun q hq => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hq
      rcases hq with rfl | rfl <;> exact constantCoeff_quad _ _) isOpen_univ ⟨0, trivial⟩
    (fun x _ => by
      rw [expSum, Finset.sum_pair hne]
      have h2 := congrFun h x
      rw [gaussian_eq, gaussian_eq] at h2
      simp [Q, Ne.symm hne, h2]) (quad A b) (by simp)
  simp [Q] at h1

lemma exists_strip_bound_expSum {ι : Type*} (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ)
    (hp : ∀ j ∈ S, ∃ (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ), IsGaussianMatrix A ∧ p j = quad A b)
    (k l : ℕ) :
    ∃ B : ℝ, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l → ‖x‖ ^ k * ‖expSum S P p w‖ ≤ B := by
  have h : ∀ j, ∃ B : ℝ, j ∈ S → ∀ (x : Fin d → ℝ) (w : Fin d → ℂ), ‖w - toC x‖ ≤ l →
      ‖x‖ ^ k * ‖eval w (P j) * Complex.exp (eval w (p j))‖ ≤ B := by
    intro j
    by_cases hj : j ∈ S
    · obtain ⟨A, b, hA, h⟩ := hp j hj
      obtain ⟨B, hB⟩ := exists_strip_bound hA b (P j) k l
      exact ⟨B, fun _ => by rw [h]; exact hB⟩
    · exact ⟨0, fun h => absurd h hj⟩
  choose B hB using h
  refine ⟨∑ j ∈ S, B j, fun x w hw => ?_⟩
  calc ‖x‖ ^ k * ‖expSum S P p w‖
      ≤ ‖x‖ ^ k * ∑ j ∈ S, ‖eval w (P j) * Complex.exp (eval w (p j))‖ := by
        gcongr
        exact norm_sum_le _ _
    _ = ∑ j ∈ S, ‖x‖ ^ k * ‖eval w (P j) * Complex.exp (eval w (p j))‖ := Finset.mul_sum _ _ _
    _ ≤ ∑ j ∈ S, B j := Finset.sum_le_sum fun j hj => hB j hj x w hw

/-- **Weak limits of sums of `k` Gaussians.**

Let the sums `F n = ∑ j, c n j * gaussian (A n j) (b n j)` of `k` Gaussians on `ℝ^d` converge weakly in `L²` to `f`.
No bound on the coefficients and the parameters is assumed.

* (a) `f = ∑ i, P i * gaussian (A' i) (b' i)` almost everywhere, with distinct Gaussians, nonzero polynomials `P i`, and
  integers `μ i ≥ 1` such that `∑ i, μ i ≤ k` and `deg (P i) ≤ μ i (μ i + 1) / 2 - 1`.
* (b) There are a subsequence and a set `J` of indices such that the partial sums over `J` converge to `f` in the
  Schwartz space. -/
theorem limit_of_gaussian_sums {d k : ℕ} (c : ℕ → Fin k → ℂ) (A : ℕ → Fin k → Matrix (Fin d) (Fin d) ℂ)
    (b : ℕ → Fin k → Fin d → ℂ) (hA : ∀ n j, IsGaussianMatrix (A n j))
    (f : (Fin d → ℝ) → ℂ) (hf : MemLp f 2 volume)
    (hlim : ∀ h : (Fin d → ℝ) → ℂ, MemLp h 2 volume →
      Tendsto (fun n => ∫ x, (∑ j, c n j * gaussian (A n j) (b n j) x) * h x) atTop (𝓝 (∫ x, f x * h x))) :
    -- (a)
    (∃ (r : ℕ) (A' : Fin r → Matrix (Fin d) (Fin d) ℂ) (b' : Fin r → Fin d → ℂ)
      (P : Fin r → MvPolynomial (Fin d) ℂ) (μ : Fin r → ℕ),
      (∀ i, IsGaussianMatrix (A' i)) ∧ (Function.Injective fun i => gaussian (A' i) (b' i)) ∧
      (∀ i, P i ≠ 0) ∧ (∀ i, 1 ≤ μ i) ∧
      (∀ᵐ x, f x = ∑ i, eval (toC x) (P i) * gaussian (A' i) (b' i) x) ∧
      ∑ i, μ i ≤ k ∧ ∀ i, 2 * ((P i).totalDegree + 1) ≤ μ i * (μ i + 1)) ∧
    -- (b)
    ∃ (θ : ℕ → ℕ) (J : Finset (Fin k)) (F : ℕ → 𝓢(Fin d → ℝ, ℂ)) (F' : 𝓢(Fin d → ℝ, ℂ)), StrictMono θ ∧
      (∀ n x, F n x = ∑ j ∈ J, c (θ n) j * gaussian (A (θ n) j) (b (θ n) j) x) ∧
      (∀ᵐ x, F' x = f x) ∧ Tendsto F atTop (𝓝 F') := by
  classical
  let P : ℕ → Fin k → MvPolynomial (Fin d) ℂ := fun n j => C (c n j)
  let p : ℕ → Fin k → MvPolynomial (Fin d) ℂ := fun n j => quad (A n j) (b n j)
  have hsum : ∀ n (S : Finset (Fin k)) (x : Fin d → ℝ),
      expSum S (P n) (p n) (toC x) = ∑ j ∈ S, c n j * gaussian (A n j) (b n j) x := by
    intro n S x
    simp only [expSum, P, p, eval_C, gaussian_eq]
  have hfl : LocallyIntegrableOn f Set.univ := (hf.locallyIntegrable (by norm_num)).locallyIntegrableOn _
  obtain ⟨θ, E, cl, Q, hθ, -, hcl, hconv, hfQ⟩ := exists_limit (s := 0) (m := 2) isOpen_univ Set.univ_nonempty P p
    (fun n j => (totalDegree_C _).le) (fun n j => totalDegree_quad_le _ _) (fun n j => constantCoeff_quad _ _)
    hfl fun φ => by
      simp only [hsum]
      exact hlim φ.1 (φ.2.1.continuous.memLp_of_hasCompactSupport φ.2.2.1)
  rw [Measure.restrict_univ] at hfQ
  -- the limits of the exponents
  have hquad : ∀ q ∈ Eᶜ.image cl, ∃ (A' : Matrix (Fin d) (Fin d) ℂ) (b' : Fin d → ℂ), A'.IsSymm ∧ q = quad A' b' ∧
      ∀ x : Fin d → ℝ, x ⬝ᵥ A'.map Complex.re *ᵥ x ≤ 0 := by
    intro q hq
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hq
    obtain ⟨A', b', h1, h2, h3, -⟩ := exists_eq_quad_of_tendsto (A := fun n => A (θ n) j) (b := fun n => b (θ n) j)
      (fun n => (hA _ j).symm) (hcl j (Finset.mem_compl.1 hj))
    exact ⟨A', b', h1, h2, dotProduct_mulVec_nonpos_of_tendsto (fun n => hA _ j) h3⟩
  -- the exponents that occur in the limit are those of Gaussians
  let 𝒬 : Finset (MvPolynomial (Fin d) ℂ) := (Eᶜ.image cl).filter fun q => Q q ≠ 0
  have hgauss : ∀ q ∈ 𝒬, ∃ (A' : Matrix (Fin d) (Fin d) ℂ) (b' : Fin d → ℂ), IsGaussianMatrix A' ∧ q = quad A' b' := by
    intro q hq
    obtain ⟨hq1, hq2⟩ := Finset.mem_filter.1 hq
    obtain ⟨A', b', h1, rfl, h3⟩ := hquad q hq1
    refine ⟨A', b', isGaussianMatrix_of_memLp hf (Eᶜ.image cl) Q (fun q hq => ?_) hfQ h1 h3 hq1 hq2, rfl⟩
    obtain ⟨A'', b'', h4, h5, -⟩ := hquad q hq
    exact ⟨A'', b'', h4, h5⟩
  have hfQ' : ∀ᵐ x : Fin d → ℝ, f x = expSum 𝒬 Q id (toC x) := by
    filter_upwards [hfQ] with x hx
    rw [hx, expSum, expSum]
    refine (Finset.sum_filter_of_ne (p := fun q => Q q ≠ 0) fun q _ h0 hQ0 => h0 ?_).symm
    rw [hQ0, map_zero, zero_mul]
  let N : MvPolynomial (Fin d) ℂ → Finset (Fin k) := fun q => Eᶜ.filter fun j => cl j = q
  have hNq : ∀ q ∈ 𝒬, (N q).Nonempty := by
    intro q hq
    obtain ⟨j, hj, hjc⟩ := Finset.mem_image.1 (Finset.mem_filter.1 hq).1
    exact ⟨j, Finset.mem_filter.2 ⟨hj, hjc⟩⟩
  refine ⟨?_, ?_⟩
  · -- (a)
    let e : Fin 𝒬.card ≃ 𝒬 := 𝒬.equivFin.symm
    choose A' b' hA' hq' using fun i : Fin 𝒬.card => hgauss (e i).1 (e i).2
    refine ⟨𝒬.card, A', b', fun i => Q (e i).1, fun i => (N (e i).1).card, hA', fun i i' h => ?_,
      fun i => (Finset.mem_filter.1 (e i).2).2, fun i => Finset.card_pos.2 (hNq _ (e i).2), ?_, ?_, fun i => ?_⟩
    · have h1 := quad_eq_of_gaussian_eq h
      rw [← hq' i, ← hq' i'] at h1
      exact e.injective (Subtype.ext h1)
    · filter_upwards [hfQ'] with x hx
      rw [hx, expSum, ← Finset.sum_coe_sort, ← e.sum_comp]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [gaussian_eq, ← hq' i]
      rfl
    · have h1 : ∑ i, (N (e i).1).card = ∑ q ∈ 𝒬, (N q).card := by
        rw [← Finset.sum_coe_sort 𝒬 fun q => (N q).card]
        exact e.sum_comp fun q => (N q.1).card
      have h2 : ∑ q ∈ 𝒬, (N q).card = (𝒬.biUnion N).card := by
        refine (Finset.card_biUnion fun q _ q' _ hqq' => Finset.disjoint_left.2 fun j hj hj' => hqq' ?_).symm
        exact (Finset.mem_filter.1 hj).2.symm.trans (Finset.mem_filter.1 hj').2
      rw [h1, h2]
      exact (Finset.card_le_univ _).trans (Finset.card_fin k).le
    · obtain ⟨hq1, hq2⟩ := Finset.mem_filter.1 (e i).2
      have hNmem : ∀ j ∈ N (e i).1, j ∉ E ∧ cl j = (e i).1 := fun j hj =>
        ⟨Finset.mem_compl.1 (Finset.mem_filter.1 hj).1, (Finset.mem_filter.1 hj).2⟩
      have h1 := totalDegree_le_of_tendsto (m := 2) (N (e i).1) (fun n j => c (θ n) j)
        (fun n j => p (θ n) j - (e i).1)
        (fun n j _ => (totalDegree_sub _ _).trans (max_le (totalDegree_quad_le _ _) (by
          rw [hq' i]
          exact totalDegree_quad_le _ _)))
        (fun n j _ => by
          rw [map_sub, hq' i, constantCoeff_quad]
          simp only [constantCoeff_quad, sub_zero])
        (fun j hj α => by
          obtain ⟨hjE, hjc⟩ := hNmem j hj
          simpa [hjc] using (hcl j hjE α).sub_const ((e i).1.coeff α)) hq2
        (hconv _ hq1).tendstoLocallyUniformly
      obtain ⟨ν, hν⟩ := Nat.exists_eq_add_of_le' (Finset.card_pos.2 (hNq _ (e i).2))
      change (N (e i).1).card = ν + 1 at hν
      change 2 * ((Q (e i).1).totalDegree + 1) ≤ (N (e i).1).card * ((N (e i).1).card + 1)
      rw [hν] at h1 ⊢
      simp only [Nat.add_sub_cancel] at h1
      nlinarith
  · -- (b)
    let J : Finset (Fin k) := Eᶜ.filter fun j => cl j ∈ 𝒬
    have hJ : ∀ (P p : Fin k → MvPolynomial (Fin d) ℂ) (z : Fin d → ℂ), expSum J P p z =
        ∑ q ∈ 𝒬, Complex.exp (eval z q) * expSum (N q) P (fun j => p j - q) z := by
      intro P p z
      simp only [← expSum_eq_exp_mul]
      rw [expSum, ← Finset.sum_fiberwise_of_maps_to (s := J) (t := 𝒬) (g := cl) fun j hj => (Finset.mem_filter.1 hj).2]
      refine Finset.sum_congr rfl fun q hq => Finset.sum_congr ?_ fun _ _ => rfl
      ext j
      simp only [J, N, Finset.mem_filter]
      constructor
      · exact fun h => ⟨h.1.1, h.2⟩
      · exact fun h => ⟨⟨h.1, h.2 ▸ hq⟩, h.2⟩
    refine ⟨θ, J, fun n => schwartzOfEntire (expSum J (P (θ n)) (p (θ n))) (contDiff_expSum _ _ _)
      (exists_strip_bound_expSum J _ _ fun j _ => ⟨_, _, hA (θ n) j, rfl⟩),
      schwartzOfEntire (expSum 𝒬 Q id) (contDiff_expSum _ _ _) (exists_strip_bound_expSum 𝒬 Q id hgauss),
      hθ, fun n x => ?_, ?_, ?_⟩
    · rw [schwartzOfEntire_apply, hsum]
    · filter_upwards [hfQ'] with x hx
      rw [schwartzOfEntire_apply, hx]
    · refine tendsto_schwartz (G := fun n => expSum J (P (θ n)) (p (θ n))) (G' := expSum 𝒬 Q id)
        (fun n => contDiff_expSum _ _ _) (contDiff_expSum _ _ _) (fun n x => rfl) (fun x => rfl) fun l₁ l₂ => ?_
      have h1 : ∀ q, ∃ ε : ℕ → ℝ, q ∈ 𝒬 → Tendsto ε atTop (𝓝 0) ∧ ∀ᶠ n in atTop, ∀ (x : Fin d → ℝ) (w : Fin d → ℂ),
          ‖w - toC x‖ ≤ l₂ → ‖x‖ ^ l₁ * ‖Complex.exp (eval w q) *
            expSum (N q) (P (θ n)) (fun j => p (θ n) j - q) w - Complex.exp (eval w q) * eval w (Q q)‖ ≤ ε n := by
        intro q
        by_cases hq : q ∈ 𝒬
        · obtain ⟨A', b', hA', rfl⟩ := hgauss q hq
          obtain ⟨ε, h2, h3⟩ := exists_strip_tendsto hA' b' (hconv _ (Finset.mem_filter.1 hq).1) l₁ l₂
          exact ⟨ε, fun _ => ⟨h2, h3⟩⟩
        · exact ⟨0, fun h => absurd h hq⟩
      choose ε hε using h1
      refine ⟨fun n => ∑ q ∈ 𝒬, ε q n, by simpa using tendsto_finsetSum 𝒬 fun q hq => (hε q hq).1, ?_⟩
      filter_upwards [𝒬.eventually_all.2 fun q hq => (hε q hq).2] with n hn x w hw
      have h2 : expSum J (P (θ n)) (p (θ n)) w - expSum 𝒬 Q id w = ∑ q ∈ 𝒬, (Complex.exp (eval w q) *
          expSum (N q) (P (θ n)) (fun j => p (θ n) j - q) w - Complex.exp (eval w q) * eval w (Q q)) := by
        rw [hJ, Finset.sum_sub_distrib]
        congr 1
        exact Finset.sum_congr rfl fun q _ => mul_comm _ _
      rw [h2]
      calc _ ≤ ‖x‖ ^ l₁ * ∑ q ∈ 𝒬, ‖Complex.exp (eval w q) *
            expSum (N q) (P (θ n)) (fun j => p (θ n) j - q) w - Complex.exp (eval w q) * eval w (Q q)‖ := by
              gcongr
              exact norm_sum_le _ _
        _ = ∑ q ∈ 𝒬, ‖x‖ ^ l₁ * ‖Complex.exp (eval w q) *
            expSum (N q) (P (θ n)) (fun j => p (θ n) j - q) w - Complex.exp (eval w q) * eval w (Q q)‖ :=
              Finset.mul_sum _ _ _
        _ ≤ ∑ q ∈ 𝒬, ε q n := Finset.sum_le_sum fun q hq => hn q hq x w hw

end GaussianLimits
