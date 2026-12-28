module

public import Mathlib.Analysis.Complex.AbsMax
public import Mathlib.Analysis.Complex.RemovableSingularity
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Interpolation at separated points

Points with large distances in a set of positive measure, a bound for the Lagrange basis at such points, and the
division of an entire function by the linear factors that belong to some of its zeros.
-/

@[expose] public section

open Set MeasureTheory

namespace GaussianCount

lemma exists_separated_finset {E : Set ℝ} {L : ℝ} (hL : 0 < L) (hE : ENNReal.ofReal L ≤ volume E) {N : ℕ} (hN : 0 < N) :
    ∀ k ≤ N, ∃ F : Finset ℝ, F.card = k ∧ (∀ x ∈ F, x ∈ E) ∧ ∀ x ∈ F, ∀ y ∈ F, x ≠ y → L / (2 * N) ≤ |x - y| := by
  classical
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  set d : ℝ := L / (2 * N) with hd
  have hd0 : 0 < d := by positivity
  intro k
  induction k with
  | zero => exact fun _ => ⟨∅, rfl, by simp, by simp⟩
  | succ k ih =>
    intro hk
    obtain ⟨F, hFc, hFE, hF⟩ := ih (Nat.le_of_succ_le hk)
    have hlt : volume (⋃ x ∈ F, Ioo (x - d) (x + d)) < volume E := by
      calc volume (⋃ x ∈ F, Ioo (x - d) (x + d)) ≤ ∑ x ∈ F, volume (Ioo (x - d) (x + d)) := measure_biUnion_finset_le _ _
        _ = ∑ x ∈ F, ENNReal.ofReal (2 * d) := by
            refine Finset.sum_congr rfl fun x _ => ?_
            rw [Real.volume_Ioo]
            congr 1
            ring
        _ = ENNReal.ofReal (k * (2 * d)) := by
            rw [Finset.sum_const, hFc, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg k), ENNReal.ofReal_natCast]
        _ < ENNReal.ofReal L := by
            refine (ENNReal.ofReal_lt_ofReal_iff hL).2 ?_
            have h1 : (k : ℝ) < N := by exact_mod_cast hk
            have h2 : (N : ℝ) * (2 * d) = L := by rw [hd]; field_simp
            nlinarith
        _ ≤ volume E := hE
    obtain ⟨y, hyE, hy⟩ : ∃ y ∈ E, y ∉ ⋃ x ∈ F, Ioo (x - d) (x + d) := by
      by_contra hcon
      push Not at hcon
      exact absurd (measure_mono hcon) (not_le.2 hlt)
    have hyF : ∀ x ∈ F, d ≤ |y - x| := by
      intro x hx
      by_contra hcon
      rw [not_le, abs_lt] at hcon
      exact hy (mem_biUnion hx ⟨by linarith, by linarith⟩)
    have hyn : y ∉ F := fun h => by
      have := hyF y h
      rw [sub_self, abs_zero] at this
      linarith
    refine ⟨insert y F, by rw [Finset.card_insert_of_notMem hyn, hFc], ?_, ?_⟩
    · intro x hx
      rcases Finset.mem_insert.1 hx with rfl | hx
      exacts [hyE, hFE x hx]
    · intro x hx z hz hxz
      rcases Finset.mem_insert.1 hx with hx' | hx' <;> rcases Finset.mem_insert.1 hz with hz' | hz'
      · exact absurd (hx'.trans hz'.symm) hxz
      · rw [hx']; exact hyF z hz'
      · rw [hz', abs_sub_comm]; exact hyF x hx'
      · exact hF x hx' z hz' hxz

/-- `N` points of a set of measure at least `L` whose distances are at least those of equidistant points
with the distance `L / (2N)`. -/
lemma exists_separated {E : Set ℝ} {L : ℝ} (hL : 0 < L) (hE : ENNReal.ofReal L ≤ volume E) {N : ℕ} (hN : 0 < N) :
    ∃ p : ℕ → ℝ, (∀ i < N, p i ∈ E) ∧ ∀ i j, i < j → j < N → ((j : ℝ) - i) * (L / (2 * N)) ≤ p j - p i := by
  obtain ⟨F, hFc, hFE, hF⟩ := exists_separated_finset hL hE hN N le_rfl
  set e := F.orderEmbOfFin hFc with he
  refine ⟨fun i => if h : i < N then e ⟨i, h⟩ else 0, fun i hi => ?_, ?_⟩
  · simp only [hi, dite_true]
    exact hFE _ (F.orderEmbOfFin_mem hFc _)
  · have hstep : ∀ i (h : i + 1 < N), L / (2 * N) ≤ e ⟨i + 1, h⟩ - e ⟨i, Nat.lt_of_succ_lt h⟩ := by
      intro i h
      have hlt : e ⟨i, Nat.lt_of_succ_lt h⟩ < e ⟨i + 1, h⟩ := e.strictMono (by simp)
      have := hF _ (F.orderEmbOfFin_mem hFc ⟨i + 1, h⟩) _ (F.orderEmbOfFin_mem hFc ⟨i, Nat.lt_of_succ_lt h⟩) hlt.ne'
      rwa [abs_of_pos (sub_pos.2 hlt)] at this
    intro i j hij hj
    induction j, hij using Nat.le_induction with
    | base =>
      simp only [hj, Nat.lt_of_succ_lt hj, dite_true]
      have := hstep i hj
      push_cast
      linarith
    | succ j hij ih =>
      have h1 := ih (Nat.lt_of_succ_lt hj)
      have h2 := hstep j hj
      simp only [hj, Nat.lt_of_succ_lt hj, (Nat.lt_of_succ_le hij).trans (Nat.lt_of_succ_lt hj), dite_true] at h1 ⊢
      push_cast
      linarith

lemma prod_abs_sub {i N : ℕ} (hi : i < N) :
    ∏ j ∈ (Finset.range N).erase i, |(i : ℝ) - j| = (i.factorial : ℝ) * (N - 1 - i).factorial := by
  induction N, hi using Nat.le_induction with
  | base =>
    have h1 : (Finset.range (i + 1)).erase i = Finset.range i := by
      rw [Finset.range_add_one, Finset.erase_insert Finset.notMem_range_self]
    rw [Nat.succ_eq_add_one, h1, Nat.add_sub_cancel, Nat.sub_self, Nat.factorial_zero, Nat.cast_one, mul_one]
    clear h1
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Finset.prod_range_succ', Nat.factorial_succ, Nat.cast_mul, ← ih, mul_comm]
      congr 1
      · simp only [Nat.cast_zero, sub_zero]
        exact abs_of_nonneg (by positivity)
      · refine Finset.prod_congr rfl fun j _ => ?_
        push_cast
        congr 1
        ring
  | succ N hN ih =>
    have hiN : i < N := hN
    rw [Finset.range_add_one, Finset.erase_insert_of_ne hiN.ne', Finset.prod_insert (by simp), ih, abs_sub_comm,
      abs_of_pos (sub_pos.2 (by exact_mod_cast hiN)), show N + 1 - 1 - i = (N - 1 - i) + 1 by omega, Nat.factorial_succ]
    have : ((N - 1 - i + 1 : ℕ) : ℝ) = N - i := by
      rw [show N - 1 - i + 1 = N - i by omega, Nat.cast_sub hiN.le]
    rw [Nat.cast_mul, this]
    ring

/-- A bound for the Lagrange basis at separated points. -/
lemma norm_basis_le {N : ℕ} {p : ℕ → ℝ} {L R : ℝ} (hL : 0 < L)
    (hp : ∀ i j, i < j → j < N → ((j : ℝ) - i) * (L / (2 * N)) ≤ p j - p i) {i : ℕ} (hi : i < N) {x : ℂ}
    (hx : ∀ j < N, ‖x - p j‖ ≤ R) :
    ‖(Lagrange.basis (Finset.range N) (fun j => (p j : ℂ)) i).eval x‖ ≤ (4 * R / L) ^ (N - 1) * Real.exp N := by
  have hN : 0 < N := Nat.zero_lt_of_lt hi
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  have hR : 0 ≤ R := (norm_nonneg _).trans (hx i hi)
  set d : ℝ := L / (2 * N) with hd
  have hd0 : 0 < d := by positivity
  have hdist : ∀ j ∈ (Finset.range N).erase i, |(i : ℝ) - j| * d ≤ ‖(p i : ℂ) - p j‖ := by
    intro j hj
    have hjN := Finset.mem_range.1 (Finset.mem_of_mem_erase hj)
    rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
    rcases lt_or_gt_of_ne (Finset.ne_of_mem_erase hj) with h | h
    · have := hp j i h hi
      rw [abs_of_pos (sub_pos.2 (by exact_mod_cast h))]
      exact this.trans (le_abs_self _)
    · have := hp i j h hjN
      rw [abs_sub_comm, abs_of_pos (sub_pos.2 (by exact_mod_cast h)), abs_sub_comm (p i)]
      exact this.trans (le_abs_self _)
  have hcard : ((Finset.range N).erase i).card = N - 1 := by
    rw [Finset.card_erase_of_mem (Finset.mem_range.2 hi), Finset.card_range]
  have hpos : ∀ j ∈ (Finset.range N).erase i, 0 < |(i : ℝ) - j| * d := by
    intro j hj
    refine mul_pos (abs_pos.2 (sub_ne_zero.2 ?_)) hd0
    exact_mod_cast (Finset.ne_of_mem_erase hj).symm
  have h1 : ‖(Lagrange.basis (Finset.range N) (fun j => (p j : ℂ)) i).eval x‖
      ≤ ∏ j ∈ (Finset.range N).erase i, R / (|(i : ℝ) - j| * d) := by
    rw [Lagrange.basis, Polynomial.eval_prod, norm_prod]
    refine Finset.prod_le_prod₀ (fun j _ => norm_nonneg _) fun j hj => ?_
    rw [Lagrange.basisDivisor, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C, norm_mul, norm_inv, inv_mul_eq_div]
    exact div_le_div₀ hR (hx j (Finset.mem_range.1 (Finset.mem_of_mem_erase hj))) (hpos j hj) (hdist j hj)
  refine h1.trans ?_
  rw [Finset.prod_div_distrib, Finset.prod_const, hcard, Finset.prod_mul_distrib, Finset.prod_const, hcard, prod_abs_sub hi]
  -- `i! (N-1-i)! ≥ (N-1)! / 2^(N-1)`
  have hc : ((N - 1).factorial : ℝ) ≤ 2 ^ (N - 1) * ((i.factorial : ℝ) * (N - 1 - i).factorial) := by
    have h2 := Nat.choose_mul_factorial_mul_factorial (show i ≤ N - 1 by omega)
    have h3 := Nat.choose_le_two_pow (N - 1) i
    have h4 : (N - 1).factorial ≤ 2 ^ (N - 1) * (i.factorial * (N - 1 - i).factorial) := by
      rw [← h2, mul_assoc]
      exact Nat.mul_le_mul_right _ h3
    exact_mod_cast h4
  have hf : (0 : ℝ) < (N - 1).factorial := Nat.cast_pos.2 (Nat.factorial_pos _)
  have he : (N : ℝ) ^ (N - 1) / (N - 1).factorial ≤ Real.exp N := Real.pow_div_factorial_le_exp _ hN'.le _
  calc R ^ (N - 1) / ((i.factorial : ℝ) * (N - 1 - i).factorial * d ^ (N - 1))
      ≤ R ^ (N - 1) / ((N - 1).factorial / 2 ^ (N - 1) * d ^ (N - 1)) := by
        refine div_le_div_of_nonneg_left (by positivity) (by positivity) (mul_le_mul_of_nonneg_right ?_ (by positivity))
        rw [div_le_iff₀ (by positivity)]
        linarith
    _ = (4 * R / L) ^ (N - 1) * ((N : ℝ) ^ (N - 1) / (N - 1).factorial) := by
        rw [hd, div_pow, div_pow, mul_pow, mul_pow, show (4 : ℝ) = 2 * 2 by norm_num, mul_pow]
        field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left he (by positivity)

/-- An entire function that vanishes at the points of a finite set is divisible by the linear factors. -/
lemma exists_eq_prod_mul (s : Finset ℂ) {f : ℂ → ℂ} (hf : Differentiable ℂ f) (h : ∀ a ∈ s, f a = 0) :
    ∃ q : ℂ → ℂ, Differentiable ℂ q ∧ ∀ x, f x = (∏ a ∈ s, (x - a)) * q x := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨f, hf, fun x => by simp⟩
  | insert a s ha ih =>
    obtain ⟨q, hq, hfq⟩ := ih fun b hb => h b (Finset.mem_insert_of_mem hb)
    have hqa : q a = 0 := by
      have h1 := h a (Finset.mem_insert_self a s)
      rw [hfq, mul_eq_zero] at h1
      refine h1.resolve_left (Finset.prod_ne_zero_iff.2 fun b hb => sub_ne_zero.2 ?_)
      rintro rfl
      exact ha hb
    refine ⟨dslope q a, ?_, fun x => ?_⟩
    · rw [← differentiableOn_univ] at hq ⊢
      exact (Complex.differentiableOn_dslope Filter.univ_mem).2 hq
    · have h1 := sub_smul_dslope q a x
      rw [hqa, sub_zero, smul_eq_mul] at h1
      rw [hfq, Finset.prod_insert ha, ← h1]
      ring

end GaussianCount
