module

public import GaussianLimits.Annihilation
public import GaussianLimits.Calculus

/-!
# Exponentials of distinct polynomials are linearly independent over the polynomials
-/

@[expose] public section

open Filter Topology MvPolynomial

namespace GaussianLimits

variable {d : ℕ} {ι : Type*}

/-- The operator with index `j` applied to a sum of exponentials of polynomials. -/
lemma expSum_step (S : Finset ι) (P p : ι → MvPolynomial (Fin d) ℂ) (dir : ι → Fin d) (j : ι) (z : Fin d → ℂ) :
    expSum S (fun i => step (fun j => pderiv (dir j)) p i j (P i)) p z =
      expSum S (dPre (dir j) P p) p z - eval z (pderiv (dir j) (p j)) * expSum S P p z := by
  simp only [expSum, step, dPre, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [map_add, map_mul, map_sub]
  ring

/-- A polynomial that vanishes on a nonempty open subset of `ℝ^d` is zero. -/
lemma eq_zero_of_eval_toC_eq_zero {Q : MvPolynomial (Fin d) ℂ} {Ω : Set (Fin d → ℝ)} (hΩ : IsOpen Ω)
    (hne : Ω.Nonempty) (h : ∀ x ∈ Ω, eval (toC x) Q = 0) : Q = 0 := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hΩ x hx
  refine funext_set (fun i => (fun t : ℝ => (t : ℂ)) '' Set.Ioo (x i - ε) (x i + ε)) (fun i => ?_) fun z hz => ?_
  · exact (Set.Ioo_infinite (by linarith)).image Complex.ofReal_injective.injOn
  · choose y hy hyz using fun i => hz i (Set.mem_univ i)
    have e : z = toC y := funext fun i => (hyz i).symm
    rw [e, map_zero]
    refine h y (hb ?_)
    rw [Metric.mem_ball, dist_pi_lt_iff hε]
    intro i
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [(hy i).1, (hy i).2]

lemma expSum_steps_eq_zero {S : Finset ι} {p : ι → MvPolynomial (Fin d) ℂ} (dir : ι → Fin d)
    {Ω : Set (Fin d → ℝ)} (hΩ : IsOpen Ω) (l : List ι) :
    ∀ P : ι → MvPolynomial (Fin d) ℂ, (∀ x ∈ Ω, expSum S P p (toC x) = 0) →
      ∀ x ∈ Ω, expSum S (fun i => steps (fun j => pderiv (dir j)) p i l (P i)) p (toC x) = 0 := by
  induction l with
  | nil => exact fun P h => h
  | cons j l ih =>
    intro P h
    refine ih (fun i => step (fun j => pderiv (dir j)) p i j (P i)) fun x hx => ?_
    rw [expSum_step, h x hx, mul_zero, sub_zero, ← fderiv_expSum_toC]
    have : (fun x => expSum S P p (toC x)) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [hΩ.mem_nhds hx] with y hy using h y hy
    rw [this.fderiv_eq]
    simp

/-- A nonzero polynomial without constant term has a nonzero partial derivative. -/
lemma exists_pderiv_ne_zero {p : MvPolynomial (Fin d) ℂ} (h0 : constantCoeff p = 0) (hp : p ≠ 0) :
    ∃ i, pderiv i p ≠ 0 := by
  by_contra hcon
  push Not at hcon
  refine hp ?_
  ext α
  change p.coeff α = (0 : ℂ)
  by_cases hα : α = 0
  · rw [hα, ← constantCoeff_eq, h0]
  · obtain ⟨i, hi⟩ : ∃ i, α i ≠ 0 := by
      by_contra h
      push Not at h
      exact hα (Finsupp.ext h)
    have h1 := congrArg (fun r : MvPolynomial (Fin d) ℂ => r.coeff (α - Finsupp.single i 1)) (hcon i)
    simp only [coeff_pderiv] at h1
    change _ = (0 : ℂ) at h1
    have h2 : α - Finsupp.single i 1 + Finsupp.single i 1 = α :=
      tsub_add_cancel_of_le (Finsupp.single_le_iff.2 (Nat.one_le_iff_ne_zero.2 hi))
    rw [h2] at h1
    have h3 : (((α - Finsupp.single i 1 : Fin d →₀ ℕ) i : ℕ) : ℂ) + 1 ≠ 0 := Nat.cast_add_one_ne_zero _
    exact (mul_eq_zero.1 h1).resolve_right h3

/-- **Independence.**  If the polynomials `q j` are distinct and have no constant term, a vanishing sum
`∑ Q j * exp (q j)` has vanishing coefficients `Q j`. -/
theorem eq_zero_of_expSum_eq_zero {S : Finset ι} {Q q : ι → MvPolynomial (Fin d) ℂ}
    (hq : Set.InjOn q S) (hq0 : ∀ j ∈ S, constantCoeff (q j) = 0) {Ω : Set (Fin d → ℝ)}
    (hΩ : IsOpen Ω) (hne : Ω.Nonempty) (h : ∀ x ∈ Ω, expSum S Q q (toC x) = 0) :
    ∀ j ∈ S, Q j = 0 := by
  classical
  intro c hc
  by_contra hQ
  -- a coordinate in which `q c - q j` is not constant
  have hdir : ∀ j ∈ S.erase c, ∃ i, pderiv i (q c) - pderiv i (q j) ≠ 0 := by
    intro j hj
    obtain ⟨hjc, hjS⟩ := Finset.mem_erase.1 hj
    obtain ⟨i, hi⟩ := exists_pderiv_ne_zero (p := q c - q j) (by rw [map_sub, hq0 c hc, hq0 j hjS, sub_zero])
      (sub_ne_zero.2 fun h => hjc (hq hjS hc h.symm))
    exact ⟨i, by rwa [map_sub] at hi⟩
  have hd : Nonempty (Fin d) ∨ S.erase c = ∅ := by
    rcases (S.erase c).eq_empty_or_nonempty with h0 | ⟨j, hj⟩
    · exact Or.inr h0
    · exact Or.inl ⟨(hdir j hj).choose⟩
  -- the case of one term
  rcases hd with ⟨⟨i0⟩⟩ | h1
  swap
  · have hS : S = {c} := by
      ext j
      constructor
      · intro hj
        by_contra hjc
        have : j ∈ S.erase c := Finset.mem_erase.2 ⟨by simpa using hjc, hj⟩
        simp [h1] at this
      · intro hj
        rw [Finset.mem_singleton.1 hj]; exact hc
    refine hQ (eq_zero_of_eval_toC_eq_zero hΩ hne fun x hx => ?_)
    have := h x hx
    rw [hS, expSum, Finset.sum_singleton] at this
    exact (mul_eq_zero.1 this).resolve_right (Complex.exp_ne_zero _)
  -- the general case
  let dir : ι → Fin d := fun j => if hj : j ∈ S.erase c then (hdir j hj).choose else i0
  have hdir' : ∀ j ∈ S.erase c, pderiv (dir j) (q c) - pderiv (dir j) (q j) ≠ 0 := by
    intro j hj
    have := (hdir j hj).choose_spec
    simpa only [dir, hj, dite_true] using this
  set δ : ι → MvPolynomial (Fin d) ℂ → MvPolynomial (Fin d) ℂ := fun j => pderiv (dir j) with hδ
  set m := S.sup fun j => (q j).totalDegree with hm
  set s := S.sup fun j => (Q j).totalDegree with hs
  set l := blocks m s (S.erase c).toList with hl
  have hmem : ∀ j ∈ l, j ∈ S.erase c := fun j hj => Finset.mem_toList.1 (mem_of_mem_blocks hj)
  -- all terms except the one with index `c` are annihilated
  have hkill : ∀ i ∈ S, i ≠ c → steps δ q i l (Q i) = 0 := by
    intro i hi hic
    refine steps_blocks (deg := MvPolynomial.totalDegree) (fun j _ => isDeg_pderiv (dir j)) (fun j hj => ?_)
      (Finset.mem_toList.2 (Finset.mem_erase.2 ⟨hic, hi⟩)) (Finset.le_sup (f := fun j => (Q j).totalDegree) hi)
    have hjS : j ∈ S := Finset.mem_of_mem_erase (Finset.mem_toList.1 hj)
    refine (totalDegree_sub _ _).trans (max_le ?_ ?_)
    · exact ((totalDegree_pderiv_le _ _).trans (Nat.sub_le _ _)).trans
        (Finset.le_sup (f := fun j => (q j).totalDegree) hi)
    · exact ((totalDegree_pderiv_le _ _).trans (Nat.sub_le _ _)).trans
        (Finset.le_sup (f := fun j => (q j).totalDegree) hjS)
  have hne' : steps δ q c l (Q c) ≠ 0 := by
    refine steps_ne_zero (fun j hj a ha h0 => ?_) hQ
    have h1 := hdir' j (hmem j hj)
    have h2 : (δ j (q c) - δ j (q j)) * a = -δ j a := by
      rw [step] at h0
      exact (neg_eq_of_add_eq_zero_right h0).symm
    have h3 := congrArg MvPolynomial.totalDegree h2
    rw [totalDegree_mul_of_isDomain h1 ha, totalDegree_neg] at h3
    have h4 := totalDegree_pderiv_le (dir j) a
    by_cases ha0 : a.totalDegree = 0
    · rw [hδ] at h2
      simp only [pderiv_eq_zero_of_totalDegree ha0, neg_zero] at h2
      exact (mul_ne_zero h1 ha) h2
    · change _ = (pderiv (dir j) a).totalDegree at h3
      omega
  refine hne' (eq_zero_of_eval_toC_eq_zero hΩ hne fun x hx => ?_)
  have h1 := expSum_steps_eq_zero dir hΩ l Q h x hx
  rw [expSum, Finset.sum_eq_single c (fun i hi hic => by
    have := hkill i hi hic
    simp only [hδ] at this
    rw [this]; simp) (fun h => absurd hc h)] at h1
  exact (mul_eq_zero.1 h1).resolve_right (Complex.exp_ne_zero _)

end GaussianLimits
