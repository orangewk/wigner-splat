module

public import GaussianCount.Wronskian
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Data.List.GetD
public import Mathlib.Data.List.NodupEquivFin

/-!
# Exponentials of quadratic polynomials and monomials

The terms of the paper are the functions `exp (α x + β x²)` and the monomials `x ^ b`.  They are described by codes:
a pair `(α, β)` or a natural number `b`.  Terms with different codes are linearly independent.
-/

@[expose] public section

open Polynomial

namespace GaussianCount

/-- The polynomial `α x + β x²`. -/
noncomputable def quadPoly (j : ℂ × ℂ) : ℂ[X] := C j.1 * X + C j.2 * X ^ 2

lemma eval_quadPoly (j : ℂ × ℂ) (x : ℂ) : (quadPoly j).eval x = j.1 * x + j.2 * x ^ 2 := by simp [quadPoly]

lemma eval_derivative_quadPoly (j : ℂ × ℂ) (x : ℂ) : (derivative (quadPoly j)).eval x = j.1 + 2 * j.2 * x := by
  simp [quadPoly]
  ring

lemma natDegree_quadPoly_le (j : ℂ × ℂ) : (quadPoly j).natDegree ≤ 2 := by
  rw [quadPoly]
  compute_degree

lemma derivative_quadPoly_ne_zero {j : ℂ × ℂ} (hj : j ≠ 0) : derivative (quadPoly j) ≠ 0 := by
  intro h
  have h0 := congrArg (eval 0) h
  have h1 := congrArg (eval 1) h
  rw [eval_derivative_quadPoly, eval_zero] at h0 h1
  have a1 : j.1 = 0 := by simpa using h0
  have a2 : j.2 = 0 := by rw [a1] at h1; simpa using h1
  exact hj (Prod.ext a1 a2)

lemma quadPoly_sub (i j : ℂ × ℂ) (x : ℂ) : (quadPoly (i - j)).eval x = (quadPoly i).eval x - (quadPoly j).eval x := by
  simp only [eval_quadPoly, Prod.fst_sub, Prod.snd_sub]
  ring

lemma eq_zero_of_derivative_add {l f : ℂ[X]} (hl : l ≠ 0) (h : derivative f + l * f = 0) : f = 0 := by
  by_contra hf
  have h1 : derivative f = -(l * f) := eq_neg_of_add_eq_zero_left h
  have h2 := degree_derivative_lt hf
  rw [h1, degree_neg, degree_mul] at h2
  have h3 : (0 : WithBot ℕ) ≤ l.degree := zero_le_degree_iff.2 hl
  have h4 : f.degree ≤ l.degree + f.degree := le_add_of_nonneg_left h3
  exact absurd h2 (not_lt.2 h4)

/-- Exponentials of different quadratic polynomials without constant term are linearly independent over the
polynomials. -/
lemma eq_zero_of_sum_exp_eq : ∀ (n : ℕ) (T : Finset (ℂ × ℂ)), T.card = n → 0 ∉ T → ∀ (d : ℕ) (P : ℂ[X]), P.degree < d →
    ∀ f : ℂ × ℂ → ℂ[X], (∀ x, ∑ j ∈ T, (f j).eval x * Complex.exp ((quadPoly j).eval x) = P.eval x) → ∀ j ∈ T, f j = 0 := by
  classical
  intro n
  induction n with
  | zero =>
    intro T hT _ _ _ _ _ _ j hj
    rw [Finset.card_eq_zero.1 hT] at hj
    exact absurd hj (Finset.notMem_empty j)
  | succ n ih =>
    intro T hT h0 d
    induction d with
    | zero =>
      intro P hP f h
      have hP0 : P = 0 := by simpa using hP
      obtain ⟨a, ha⟩ := Finset.card_pos.1 (by rw [hT]; exact Nat.succ_pos n)
      -- multiply by `exp (-q_a)`
      have hinj : Set.InjOn (fun j : ℂ × ℂ => j - a) (T.erase a) := fun i _ j _ hij => sub_left_injective hij
      have h1 := ih ((T.erase a).image fun j => j - a) (by rw [Finset.card_image_of_injOn hinj, Finset.card_erase_of_mem ha, hT]; rfl)
        (by
          intro hmem
          obtain ⟨j, hj, hja⟩ := Finset.mem_image.1 hmem
          exact (Finset.ne_of_mem_erase hj) (sub_eq_zero.1 hja))
        ((f a).natDegree + 1) (-f a) (by
          rw [degree_neg]
          exact degree_le_natDegree.trans_lt (WithBot.coe_lt_coe.2 (Nat.lt_succ_self _)))
        (fun j => f (j + a)) (fun x => by
          have h2 := h x
          rw [hP0, eval_zero, ← Finset.add_sum_erase _ _ ha] at h2
          rw [Finset.sum_image hinj, eval_neg]
          have h3 : ∑ j ∈ T.erase a, (f (j - a + a)).eval x * Complex.exp ((quadPoly (j - a)).eval x)
              = (∑ j ∈ T.erase a, (f j).eval x * Complex.exp ((quadPoly j).eval x)) * Complex.exp (-(quadPoly a).eval x) := by
            rw [Finset.sum_mul]
            refine Finset.sum_congr rfl fun j _ => ?_
            rw [sub_add_cancel, quadPoly_sub, sub_eq_add_neg, Complex.exp_add]
            ring
          rw [h3, eq_neg_of_add_eq_zero_right h2, neg_mul, mul_assoc, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero, mul_one])
      have h2 : ∀ j ∈ T.erase a, f j = 0 := fun j hj => by
        have := h1 (j - a) (Finset.mem_image_of_mem _ hj)
        simpa using this
      have h3 : f a = 0 := by
        refine Polynomial.funext fun x => ?_
        have h4 := h x
        rw [hP0, eval_zero, ← Finset.add_sum_erase _ _ ha,
          Finset.sum_eq_zero (fun j hj => by rw [h2 j hj, eval_zero, zero_mul]), add_zero] at h4
        rw [eval_zero]
        exact (mul_eq_zero.1 h4).resolve_right (Complex.exp_ne_zero _)
      intro j hj
      rcases eq_or_ne j a with rfl | hja
      · exact h3
      · exact h2 j (Finset.mem_erase.2 ⟨hja, hj⟩)
    | succ d ihd =>
      intro P hP f h
      have hP' : (derivative P).degree < d := by
        rcases eq_or_ne P 0 with rfl | hP0
        · simp
        · refine (degree_derivative_lt hP0).trans_le ?_
          have h1 : P.degree < ((d + 1 : ℕ) : WithBot ℕ) := hP
          rw [degree_eq_natDegree hP0] at h1 ⊢
          exact WithBot.coe_le_coe.2 (Nat.le_of_lt_succ (WithBot.coe_lt_coe.1 h1))
      have h1 := ihd (derivative P) hP' (fun j => derivative (f j) + derivative (quadPoly j) * f j) (fun x => by
        have h2 : HasDerivAt (fun x => ∑ j ∈ T, (f j).eval x * Complex.exp ((quadPoly j).eval x))
            (∑ j ∈ T, (derivative (f j) + derivative (quadPoly j) * f j).eval x * Complex.exp ((quadPoly j).eval x)) x := by
          refine HasDerivAt.fun_sum fun j _ => ?_
          refine (((f j).hasDerivAt x).mul ((quadPoly j).hasDerivAt x).cexp).congr_deriv ?_
          rw [eval_add, eval_mul]
          ring
        rw [funext h] at h2
        exact h2.unique (P.hasDerivAt x))
      intro j hj
      exact eq_zero_of_derivative_add (derivative_quadPoly_ne_zero (fun h2 => h0 (h2 ▸ hj))) (h1 j hj)

/-- A code: a pair `(α, β)` for `exp (α x + β x²)`, or a number `b` for `x ^ b`. -/
abbrev Code : Type := (ℂ × ℂ) ⊕ ℕ

/-- The term with a given code. -/
noncomputable def Code.term : Code → Term
  | .inl j => ⟨1, quadPoly j⟩
  | .inr b => ⟨X ^ b, 0⟩

/-- The sequence of terms that belongs to a list of codes. -/
noncomputable def seq (l : List Code) (i : ℕ) : Term := (l.getD i (.inr 0)).term

lemma seq_of_lt {l : List Code} {i : ℕ} (hi : i < l.length) : seq l i = (l[i]).term := by
  rw [seq, List.getD_eq_getElem _ _ hi]

lemma seq_append_left {l l' : List Code} {i : ℕ} (hi : i < l.length) : seq (l ++ l') i = seq l i := by
  rw [seq, seq, List.getD_append _ _ _ _ hi]

lemma seq_append_right {l l' : List Code} (i : ℕ) : seq (l ++ l') (l.length + i) = seq l' i := by
  rw [seq, seq, List.getD_append_right _ _ _ _ (Nat.le_add_right _ _), Nat.add_sub_cancel_left]

/-- Terms with different codes are linearly independent. -/
lemma linearIndependent_seq {l : List Code} (hl : l.Nodup) (h0 : (.inl 0 : Code) ∉ l) (c : ℕ → ℂ)
    (h : ∀ x, ∑ i ∈ Finset.range l.length, c i * (seq l i).fn x = 0) : ∀ i < l.length, c i = 0 := by
  classical
  set code : ℕ → Code := fun i => l.getD i (.inr 0) with hcode
  have hmem : ∀ i < l.length, code i ∈ l := fun i hi => by
    rw [hcode]; simp only [List.getD_eq_getElem _ _ hi]; exact List.getElem_mem hi
  have hinj : ∀ i < l.length, ∀ j < l.length, code i = code j → i = j := by
    intro i hi j hj hij
    rw [hcode] at hij
    simp only [List.getD_eq_getElem _ _ hi, List.getD_eq_getElem _ _ hj] at hij
    exact (List.Nodup.getElem_inj_iff hl).1 hij
  -- the coefficient of `exp (quadPoly j)` and the polynomial part
  set f : ℂ × ℂ → ℂ[X] := fun j => ∑ i ∈ Finset.range l.length, if code i = .inl j then C (c i) else 0 with hf
  set P : ℂ[X] := ∑ i ∈ Finset.range l.length, match code i with | .inl _ => 0 | .inr b => C (c i) * X ^ b with hP
  set T : Finset (ℂ × ℂ) := (Finset.range l.length).biUnion fun i => match code i with | .inl j => {j} | .inr _ => ∅ with hT
  have hTmem : ∀ j, j ∈ T ↔ ∃ i < l.length, code i = .inl j := by
    intro j
    rw [hT, Finset.mem_biUnion]
    constructor
    · rintro ⟨i, hi, hj⟩
      refine ⟨i, Finset.mem_range.1 hi, ?_⟩
      revert hj
      cases code i with
      | inl k => intro hj; rw [Finset.mem_singleton.1 hj]
      | inr b => intro hj; exact absurd hj (Finset.notMem_empty _)
    · rintro ⟨i, hi, hj⟩
      exact ⟨i, Finset.mem_range.2 hi, by rw [hj]; exact Finset.mem_singleton_self j⟩
  have hsum : ∀ x, ∑ j ∈ T, (f j).eval x * Complex.exp ((quadPoly j).eval x) = (-P).eval x := by
    intro x
    have h1 : ∑ i ∈ Finset.range l.length, c i * (seq l i).fn x
        = P.eval x + ∑ j ∈ T, (f j).eval x * Complex.exp ((quadPoly j).eval x) := by
      have h2 : ∀ j ∈ T, (f j).eval x * Complex.exp ((quadPoly j).eval x)
          = ∑ i ∈ Finset.range l.length, if code i = .inl j then c i * Complex.exp ((quadPoly j).eval x) else 0 := by
        intro j _
        rw [hf]
        simp only
        rw [eval_finsetSum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ => ?_
        split_ifs <;> simp
      rw [Finset.sum_congr rfl h2, Finset.sum_comm, hP, eval_finsetSum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i hi => ?_
      have hi' := Finset.mem_range.1 hi
      have hs : seq l i = (code i).term := rfl
      rw [hs]
      rcases hci : code i with j | b
      · have hjT : j ∈ T := (hTmem j).2 ⟨i, hi', hci⟩
        rw [Finset.sum_eq_single_of_mem j hjT (fun k _ hkj => ite_eq_right fun h3 => hkj (Sum.inl_injective h3).symm)]
        simp [Code.term, Term.fn]
      · rw [Finset.sum_eq_zero fun k _ => ite_eq_right fun h3 => Sum.inr_ne_inl h3]
        simp [Code.term, Term.fn]
    rw [h x] at h1
    rw [eval_neg]
    exact eq_neg_of_add_eq_zero_right h1.symm
  have h0T : (0 : ℂ × ℂ) ∉ T := fun h2 => by
    obtain ⟨i, hi, hci⟩ := (hTmem 0).1 h2
    exact h0 (hci ▸ hmem i hi)
  have hf0 := eq_zero_of_sum_exp_eq T.card T rfl h0T ((-P).natDegree + 1) (-P)
    (degree_le_natDegree.trans_lt (WithBot.coe_lt_coe.2 (Nat.lt_succ_self _))) f hsum
  have hP0 : P = 0 := by
    refine Polynomial.funext fun x => ?_
    have h1 := hsum x
    rw [Finset.sum_eq_zero fun j hj => by rw [hf0 j hj, eval_zero, zero_mul], eval_neg] at h1
    rw [eval_zero]
    exact neg_eq_zero.1 h1.symm
  intro i hi
  rcases hci : code i with j | b
  · have h1 := hf0 j ((hTmem j).2 ⟨i, hi, hci⟩)
    rw [hf] at h1
    simp only at h1
    rw [Finset.sum_eq_single_of_mem i (Finset.mem_range.2 hi) (fun k hk hki => ite_eq_right fun h2 =>
      hki (hinj k (Finset.mem_range.1 hk) i hi (h2.trans hci.symm))), ite_eq_left hci] at h1
    exact C_eq_zero.1 h1
  · have h1 := congrArg (fun p => coeff p b) hP0
    simp only [hP, finsetSum_coeff, coeff_zero] at h1
    rw [Finset.sum_eq_single_of_mem i (Finset.mem_range.2 hi)] at h1
    · rw [hci] at h1
      simpa using h1
    · intro k hk hki
      have hne : code k ≠ .inr b := fun h2 => hki (hinj k (Finset.mem_range.1 hk) i hi (h2.trans hci.symm))
      rcases hck : code k with j | b'
      · simp
      · have : b' ≠ b := fun h2 => hne (by rw [hck, h2])
        simp only [coeff_C_mul, coeff_X_pow]
        rw [ite_eq_right (Ne.symm this), mul_zero]

end GaussianCount
