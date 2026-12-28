module

public import GaussianCount.Radii
public import GaussianCount.Scales

/-!
# The two lists of terms for an interval of radii, and the exceptional points (Sections 2.2 and 2.3)
-/

@[expose] public section

open Polynomial

namespace GaussianCount

/-! ### Lists of codes -/

lemma wr_seq_ne_zero {l : List Code} (hl : l.Nodup) (h0 : (.inl 0 : Code) ∉ l) {i : ℕ} (hi : i ≤ l.length) :
    wr (seq l) i ≠ 0 :=
  wr_ne_zero (n := l.length) (fun c h => linearIndependent_seq hl h0 c h) i hi

lemma expo_seq_natDegree_le (l : List Code) (i : ℕ) : (seq l i).expo.natDegree ≤ 2 := by
  rw [seq]
  cases l.getD i (.inr 0) with
  | inl j => exact natDegree_quadPoly_le j
  | inr b => simp [Code.term]

lemma coef_seq_natDegree_le {l : List Code} {s : ℕ} (hs : ∀ b, (.inr b : Code) ∈ l → b ≤ s) (i : ℕ) :
    (seq l i).coef.natDegree ≤ s := by
  rcases lt_or_ge i l.length with hi | hi
  · rw [seq_of_lt hi]
    have hmem := List.getElem_mem hi
    cases h : l[i] with
    | inl j => simp [Code.term]
    | inr b => simpa [Code.term] using hs b (h ▸ hmem)
  · rw [seq, List.getD_eq_default _ _ hi]
    simp [Code.term]

lemma natDegree_wr_seq_le {l : List Code} {s κ : ℕ} (hs : ∀ b, (.inr b : Code) ∈ l → b ≤ s) (hsκ : s ≤ κ) {i : ℕ} (hi : i ≤ κ) :
    (wr (seq l) i).natDegree ≤ 2 * κ ^ 2 := by
  refine (natDegree_wr_le fun j _ => expo_seq_natDegree_le l j).trans ?_
  have h1 : ∑ j ∈ Finset.range i, (seq l j).coef.natDegree ≤ i * s := by
    calc _ ≤ ∑ _j ∈ Finset.range i, s := Finset.sum_le_sum fun j _ => coef_seq_natDegree_le hs j
      _ = _ := by rw [Finset.sum_const, Finset.card_range, smul_eq_mul]
  have h2 : i * (i - 1) / 2 ≤ κ ^ 2 := by
    calc i * (i - 1) / 2 ≤ i * (i - 1) := Nat.div_le_self _ _
      _ ≤ κ * κ := Nat.mul_le_mul hi ((Nat.sub_le _ _).trans hi)
      _ = _ := (sq κ).symm
  have h3 : i * s ≤ κ ^ 2 := by rw [sq]; exact Nat.mul_le_mul hi hsκ
  omega

/-! ### The data of an interval of radii -/

/-- A finite set `S` of exponents, the order `s` of the jump, a bound `κ` for the number of terms, and two radii
`lo = T₀ / A` and `hi = 5 T₁`. -/
structure Win where
  /-- the exponents -/
  S : Finset (ℂ × ℂ)
  /-- the order of the jump -/
  s : ℕ
  /-- a bound for the number of all terms -/
  κ : ℕ
  /-- the lower radius -/
  lo : ℝ
  /-- the upper radius -/
  hi : ℝ
  zero_notMem : 0 ∉ S
  card_le : S.card + s + 1 ≤ κ
  two_le : 2 ≤ κ
  lo_pos : 0 < lo
  lo_le : lo ≤ hi

namespace Win

variable (W : Win)

/-- The active exponents. -/
noncomputable def act : Finset (ℂ × ℂ) := active W.S W.lo W.hi

/-- The fast exponents. -/
noncomputable def fast : Finset (ℂ × ℂ) := open Classical in W.S.filter fun j => 1 < lam j W.lo

/-- The slow exponents. -/
noncomputable def slow : Finset (ℂ × ℂ) := open Classical in W.S.filter fun j => lam j W.hi < 1

/-- The number of active exponents. -/
noncomputable def n : ℕ := W.act.card

/-- The number of fast exponents. -/
noncomputable def m : ℕ := W.fast.card

lemma mem_act {j : ℂ × ℂ} : j ∈ W.act ↔ j ∈ W.S ∧ lam j W.lo ≤ 1 ∧ 1 ≤ lam j W.hi := by
  classical
  simp [act, active]

lemma mem_fast {j : ℂ × ℂ} : j ∈ W.fast ↔ j ∈ W.S ∧ 1 < lam j W.lo := by
  classical
  simp [fast]

lemma mem_slow {j : ℂ × ℂ} : j ∈ W.slow ↔ j ∈ W.S ∧ lam j W.hi < 1 := by
  classical
  simp [slow]

lemma lam_lo_le (j : ℂ × ℂ) : lam j W.lo ≤ lam j W.hi := lam_mono j W.lo_pos.le W.lo_le

lemma disjoint_act_fast : Disjoint W.act W.fast := Finset.disjoint_left.2 fun _ h1 h2 =>
  absurd (W.mem_act.1 h1).2.1 (not_le.2 (W.mem_fast.1 h2).2)

lemma disjoint_act_slow : Disjoint W.act W.slow := Finset.disjoint_left.2 fun _ h1 h2 =>
  absurd (W.mem_act.1 h1).2.2 (not_le.2 (W.mem_slow.1 h2).2)

lemma disjoint_fast_slow : Disjoint W.fast W.slow := Finset.disjoint_left.2 fun j h1 h2 => by
  linarith [(W.mem_fast.1 h1).2, (W.mem_slow.1 h2).2, W.lam_lo_le j]

lemma union_eq : W.act ∪ (W.fast ∪ W.slow) = W.S := by
  classical
  ext j
  rw [Finset.mem_union, Finset.mem_union, W.mem_act, W.mem_fast, W.mem_slow]
  constructor
  · rintro (h | h | h) <;> exact h.1
  · intro h
    rcases le_or_gt (lam j W.lo) 1 with h1 | h1
    · rcases le_or_gt 1 (lam j W.hi) with h2 | h2
      · exact Or.inl ⟨h, h1, h2⟩
      · exact Or.inr (Or.inr ⟨h, h2⟩)
    · exact Or.inr (Or.inl ⟨h, h1⟩)

lemma card_add : W.n + (W.m + W.slow.card) = W.S.card := by
  classical
  rw [n, m, ← Finset.card_union_of_disjoint W.disjoint_fast_slow, ← Finset.card_union_of_disjoint, W.union_eq]
  exact Finset.disjoint_union_right.2 ⟨W.disjoint_act_fast, W.disjoint_act_slow⟩

/-- The codes of the active terms. -/
noncomputable def cA : List Code := W.act.toList.map .inl

/-- The codes of list (I): active terms, monomials, slow terms. -/
noncomputable def cI : List Code := W.cA ++ ((List.range (W.s + 1)).map .inr ++ W.slow.toList.map .inl)

/-- The codes of list (II): active terms, fast terms. -/
noncomputable def cII : List Code := W.cA ++ W.fast.toList.map .inl

/-- The codes of the active terms, followed by the monomial `x ^ s`. -/
noncomputable def cQ : List Code := W.cA ++ [.inr W.s]

/-- The number of terms in list (I) after the active terms. -/
noncomputable def N : ℕ := W.s + 1 + W.slow.card

@[simp] lemma length_cA : W.cA.length = W.n := by simp [cA, n]
@[simp] lemma length_cI : W.cI.length = W.n + W.N := by simp [cI, N]
@[simp] lemma length_cII : W.cII.length = W.n + W.m := by simp [cII, m]
@[simp] lemma length_cQ : W.cQ.length = W.n + 1 := by simp [cQ]

lemma length_cI_le : W.n + W.N ≤ W.κ := by have := W.card_add; have := W.card_le; unfold N; omega
lemma length_cII_le : W.n + W.m + 1 ≤ W.κ := by have := W.card_add; have := W.card_le; omega
lemma N_pos : 0 < W.N := by unfold N; omega
lemma s_le : W.s ≤ W.κ := by have := W.card_le; omega
lemma n_lt : W.n + 1 ≤ W.κ := by have := W.length_cII_le; omega

lemma mem_cA {a : Code} : a ∈ W.cA ↔ ∃ j ∈ W.act, a = .inl j := by
  simp only [cA, List.mem_map, Finset.mem_toList]
  exact ⟨fun ⟨j, hj, h⟩ => ⟨j, hj, h.symm⟩, fun ⟨j, hj, h⟩ => ⟨j, hj, h.symm⟩⟩

lemma nodup_cA : W.cA.Nodup := (Finset.nodup_toList _).map Sum.inl_injective

lemma nodup_cI : W.cI.Nodup := by
  refine List.Nodup.append W.nodup_cA (List.Nodup.append (List.nodup_range.map Sum.inr_injective)
    ((Finset.nodup_toList _).map Sum.inl_injective) ?_) ?_
  · intro a h1 h2
    obtain ⟨b, -, rfl⟩ := List.mem_map.1 h1
    obtain ⟨j, -, h⟩ := List.mem_map.1 h2
    exact Sum.inl_ne_inr h
  · intro a h1 h2
    obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h1
    rcases List.mem_append.1 h2 with h | h
    · obtain ⟨b, -, h⟩ := List.mem_map.1 h
      exact Sum.inr_ne_inl h
    · obtain ⟨i, hi, h⟩ := List.mem_map.1 h
      have := Sum.inl_injective h
      subst this
      exact Finset.disjoint_left.1 W.disjoint_act_slow hj (Finset.mem_toList.1 hi)

lemma nodup_cII : W.cII.Nodup := by
  refine List.Nodup.append W.nodup_cA ((Finset.nodup_toList _).map Sum.inl_injective) ?_
  intro a h1 h2
  obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h1
  obtain ⟨i, hi, h⟩ := List.mem_map.1 h2
  have := Sum.inl_injective h
  subst this
  exact Finset.disjoint_left.1 W.disjoint_act_fast hj (Finset.mem_toList.1 hi)

lemma nodup_cQ : W.cQ.Nodup := by
  refine List.Nodup.append W.nodup_cA (List.nodup_singleton _) ?_
  intro a h1 h2
  obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h1
  exact Sum.inl_ne_inr (List.mem_singleton.1 h2)

lemma mem_cI {a : Code} (h : a ∈ W.cI) : (∃ j ∈ W.S, a = .inl j) ∨ ∃ b ≤ W.s, a = .inr b := by
  rcases List.mem_append.1 h with h | h
  · obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h
    exact Or.inl ⟨j, (W.mem_act.1 hj).1, rfl⟩
  · rcases List.mem_append.1 h with h | h
    · obtain ⟨b, hb, rfl⟩ := List.mem_map.1 h
      exact Or.inr ⟨b, Nat.le_of_lt_succ (List.mem_range.1 hb), rfl⟩
    · obtain ⟨j, hj, rfl⟩ := List.mem_map.1 h
      exact Or.inl ⟨j, (W.mem_slow.1 (Finset.mem_toList.1 hj)).1, rfl⟩

lemma mem_cII {a : Code} (h : a ∈ W.cII) : ∃ j ∈ W.S, a = .inl j := by
  rcases List.mem_append.1 h with h | h
  · obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h
    exact ⟨j, (W.mem_act.1 hj).1, rfl⟩
  · obtain ⟨j, hj, rfl⟩ := List.mem_map.1 h
    exact ⟨j, (W.mem_fast.1 (Finset.mem_toList.1 hj)).1, rfl⟩

lemma mem_cQ {a : Code} (h : a ∈ W.cQ) : (∃ j ∈ W.S, a = .inl j) ∨ a = .inr W.s := by
  rcases List.mem_append.1 h with h | h
  · obtain ⟨j, hj, rfl⟩ := W.mem_cA.1 h
    exact Or.inl ⟨j, (W.mem_act.1 hj).1, rfl⟩
  · exact Or.inr (List.mem_singleton.1 h)

lemma zero_notMem_cI : (.inl 0 : Code) ∉ W.cI := fun h => by
  rcases W.mem_cI h with ⟨j, hj, h⟩ | ⟨b, -, h⟩
  · exact W.zero_notMem (Sum.inl_injective h ▸ hj)
  · exact Sum.inl_ne_inr h

lemma zero_notMem_cII : (.inl 0 : Code) ∉ W.cII := fun h => by
  obtain ⟨j, hj, h⟩ := W.mem_cII h
  exact W.zero_notMem (Sum.inl_injective h ▸ hj)

lemma zero_notMem_cQ : (.inl 0 : Code) ∉ W.cQ := fun h => by
  rcases W.mem_cQ h with ⟨j, hj, h⟩ | h
  · exact W.zero_notMem (Sum.inl_injective h ▸ hj)
  · exact Sum.inl_ne_inr h

/-- The polynomial `P` of the paper. -/
noncomputable def P : ℂ[X] := wr (seq W.cII) W.n

/-- The polynomial `Q` of the paper. -/
noncomputable def Q : ℂ[X] := wr (seq W.cQ) (W.n + 1)

lemma seq_cI_eq {i : ℕ} (hi : i < W.n) : seq W.cI i = seq W.cA i := seq_append_left (by simpa using hi)
lemma seq_cII_eq {i : ℕ} (hi : i < W.n) : seq W.cII i = seq W.cA i := seq_append_left (by simpa using hi)
lemma seq_cQ_eq {i : ℕ} (hi : i < W.n) : seq W.cQ i = seq W.cA i := seq_append_left (by simpa using hi)

lemma wr_cI_n : wr (seq W.cI) W.n = W.P := wr_congr fun _ hi => (W.seq_cI_eq hi).trans (W.seq_cII_eq hi).symm
lemma op_cI_n : op (seq W.cI) W.n = op (seq W.cII) W.n := op_congr fun _ hi => (W.seq_cI_eq hi).trans (W.seq_cII_eq hi).symm

/-- An active term of one of the lists. -/
lemma seq_cII_act {i : ℕ} (hi : i < W.n) : ∃ j ∈ W.act, seq W.cII i = Code.term (.inl j) := by
  rw [W.seq_cII_eq hi, seq_of_lt (by simpa using hi)]
  obtain ⟨j, hj, h⟩ := W.mem_cA.1 (List.getElem_mem (by simpa using hi : i < W.cA.length))
  exact ⟨j, hj, by rw [h]⟩

/-- A fast term of list (II). -/
lemma seq_cII_fast {i : ℕ} (hi : i < W.m) : ∃ j ∈ W.fast, seq W.cII (W.n + i) = Code.term (.inl j) := by
  have hi' : i < (W.fast.toList.map Sum.inl : List Code).length := by simpa [m] using hi
  have h1 := seq_append_right (l := W.cA) (l' := W.fast.toList.map .inl) i
  rw [length_cA] at h1
  rw [show seq W.cII (W.n + i) = _ from h1, seq_of_lt hi']
  obtain ⟨j, hj, h⟩ := List.mem_map.1 (List.getElem_mem hi')
  exact ⟨j, Finset.mem_toList.1 hj, by rw [h]⟩

/-- A monomial or a slow term of list (I). -/
lemma seq_cI_slow {i : ℕ} (hi : i < W.N) :
    (∃ b, seq W.cI (W.n + i) = Code.term (.inr b)) ∨ ∃ j ∈ W.slow, seq W.cI (W.n + i) = Code.term (.inl j) := by
  set l' : List Code := (List.range (W.s + 1)).map .inr ++ W.slow.toList.map .inl with hl'
  have hi' : i < l'.length := by simpa [hl', N] using hi
  have h1 := seq_append_right (l := W.cA) (l' := l') i
  rw [length_cA] at h1
  rw [show seq W.cI (W.n + i) = _ from h1, seq_of_lt hi']
  rcases List.mem_append.1 (List.getElem_mem hi') with h | h
  · obtain ⟨b, -, h⟩ := List.mem_map.1 h
    exact Or.inl ⟨b, by rw [h]⟩
  · obtain ⟨j, hj, h⟩ := List.mem_map.1 h
    exact Or.inr ⟨j, Finset.mem_toList.1 hj, by rw [h]⟩

/-- Every fast or active exponential occurs in list (II). -/
lemma exists_seq_cII {j : ℂ × ℂ} (hj : j ∈ W.act ∨ j ∈ W.fast) : ∃ i < W.n + W.m, seq W.cII i = Code.term (.inl j) := by
  have hmem : (.inl j : Code) ∈ W.cII := by
    rcases hj with hj | hj
    · exact List.mem_append.2 (Or.inl (W.mem_cA.2 ⟨j, hj, rfl⟩))
    · exact List.mem_append.2 (Or.inr (List.mem_map.2 ⟨j, Finset.mem_toList.2 hj, rfl⟩))
  obtain ⟨i, hi, h⟩ := List.getElem_of_mem hmem
  exact ⟨i, by simpa using hi, by rw [seq_of_lt hi, h]⟩

/-- Every monomial of degree at most `s` and every slow exponential occurs in list (I). -/
lemma exists_seq_cI {a : Code} (ha : (∃ b ≤ W.s, a = .inr b) ∨ ∃ j ∈ W.slow, a = .inl j) :
    ∃ i < W.n + W.N, seq W.cI i = a.term := by
  have hmem : a ∈ W.cI := by
    refine List.mem_append.2 (Or.inr (List.mem_append.2 ?_))
    rcases ha with ⟨b, hb, rfl⟩ | ⟨j, hj, rfl⟩
    · exact Or.inl (List.mem_map.2 ⟨b, List.mem_range.2 (Nat.lt_succ_of_le hb), rfl⟩)
    · exact Or.inr (List.mem_map.2 ⟨j, Finset.mem_toList.2 hj, rfl⟩)
  obtain ⟨i, hi, h⟩ := List.getElem_of_mem hmem
  exact ⟨i, by simpa using hi, by rw [seq_of_lt hi, h]⟩

/-! ### Degrees -/

lemma inr_mem_cI {b : ℕ} (h : (.inr b : Code) ∈ W.cI) : b ≤ W.s := by
  rcases W.mem_cI h with ⟨j, -, h⟩ | ⟨b', hb', h⟩
  · exact absurd h.symm Sum.inl_ne_inr
  · exact (Sum.inr_injective h).trans_le hb'

lemma inr_mem_cII {b : ℕ} (h : (.inr b : Code) ∈ W.cII) : b ≤ W.s := by
  obtain ⟨j, -, h⟩ := W.mem_cII h
  exact absurd h.symm Sum.inl_ne_inr

lemma natDegree_cI_le {i : ℕ} (hi : i ≤ W.n + W.N) : (wr (seq W.cI) i).natDegree ≤ 2 * W.κ ^ 2 :=
  natDegree_wr_seq_le (fun _ => W.inr_mem_cI) W.s_le (hi.trans W.length_cI_le)

lemma natDegree_cII_le {i : ℕ} (hi : i ≤ W.n + W.m) : (wr (seq W.cII) i).natDegree ≤ 2 * W.κ ^ 2 :=
  natDegree_wr_seq_le (fun _ => W.inr_mem_cII) W.s_le (hi.trans (by have := W.length_cII_le; omega))

lemma natDegree_P_le : W.P.natDegree ≤ W.n ^ 2 := by
  refine (natDegree_wr_le fun j _ => expo_seq_natDegree_le _ j).trans ?_
  rw [Finset.sum_eq_zero, add_zero]
  · calc W.n * (W.n - 1) / 2 ≤ W.n * (W.n - 1) := Nat.div_le_self _ _
      _ ≤ W.n * W.n := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      _ = _ := (sq _).symm
  · intro i hi
    obtain ⟨j, -, h⟩ := W.seq_cII_act (Finset.mem_range.1 hi)
    rw [h]
    simp [Code.term]

lemma natDegree_Q_le : W.Q.natDegree ≤ W.n ^ 2 + W.s := by
  refine (natDegree_wr_le fun j _ => expo_seq_natDegree_le _ j).trans ?_
  rw [Finset.sum_range_succ, Finset.sum_eq_zero, zero_add]
  · have h1 : (seq W.cQ W.n).coef.natDegree ≤ W.s := by
      refine coef_seq_natDegree_le (s := W.s) (fun b hb => ?_) _
      rcases W.mem_cQ hb with ⟨j, -, h⟩ | h
      · exact absurd h.symm Sum.inl_ne_inr
      · exact (Sum.inr_injective h).le
    have h2 : (W.n + 1) * (W.n + 1 - 1) / 2 ≤ W.n ^ 2 := by
      rw [Nat.add_sub_cancel]
      refine Nat.div_le_of_le_mul ?_
      nlinarith [Nat.zero_le W.n, Nat.le_mul_self W.n]
    exact add_le_add h2 h1
  · intro i hi
    have hi' := Finset.mem_range.1 hi
    obtain ⟨j, -, h⟩ := W.seq_cII_act hi'
    rw [W.seq_cQ_eq hi', ← W.seq_cII_eq hi', h]
    simp [Code.term]

lemma P_ne_zero : W.P ≠ 0 := wr_seq_ne_zero W.nodup_cII W.zero_notMem_cII (by simp)
lemma Q_ne_zero : W.Q ≠ 0 := wr_seq_ne_zero W.nodup_cQ W.zero_notMem_cQ (by simp)

/-! ### The exceptional points -/

/-- The set `Z` of the paper: the zeros of all Wronskians, of `Q` and of the derivatives of the exponents. -/
noncomputable def Z : Finset ℂ :=
  open Classical in
  ((Finset.range (W.n + W.N + 1)).biUnion fun i => (wr (seq W.cI) i).roots.toFinset) ∪
    ((Finset.range (W.n + W.m + 1)).biUnion fun i => (wr (seq W.cII) i).roots.toFinset) ∪
    W.Q.roots.toFinset ∪ W.S.image fun j => -j.1 / (2 * j.2)

lemma mem_Z_of_root_cI {i : ℕ} (hi : i ≤ W.n + W.N) {z : ℂ} (hz : z ∈ (wr (seq W.cI) i).roots) : z ∈ W.Z := by
  classical
  simp only [Z, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range, Multiset.mem_toFinset]
  exact Or.inl (Or.inl (Or.inl ⟨i, by omega, hz⟩))

lemma mem_Z_of_root_cII {i : ℕ} (hi : i ≤ W.n + W.m) {z : ℂ} (hz : z ∈ (wr (seq W.cII) i).roots) : z ∈ W.Z := by
  classical
  simp only [Z, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range, Multiset.mem_toFinset]
  exact Or.inl (Or.inl (Or.inr ⟨i, by omega, hz⟩))

lemma mem_Z_of_root_Q {z : ℂ} (hz : z ∈ W.Q.roots) : z ∈ W.Z := by
  classical
  simp only [Z, Finset.mem_union, Multiset.mem_toFinset]
  exact Or.inl (Or.inr hz)

lemma mem_Z_of_mem_S {j : ℂ × ℂ} (hj : j ∈ W.S) : -j.1 / (2 * j.2) ∈ W.Z := by
  classical
  simp only [Z, Finset.mem_union, Finset.mem_image]
  exact Or.inr ⟨j, hj, rfl⟩

lemma card_Z_le : W.Z.card ≤ 8 * W.κ ^ 3 := by
  classical
  have h2 := W.two_le
  have hr : ∀ p : ℂ[X], p.roots.toFinset.card ≤ p.natDegree := fun p => (Multiset.toFinset_card_le _).trans (card_roots' p)
  have b1 : ((Finset.range (W.n + W.N + 1)).biUnion fun i => (wr (seq W.cI) i).roots.toFinset).card
      ≤ (W.κ + 1) * (2 * W.κ ^ 2) := by
    refine (Finset.card_biUnion_le_card_mul _ _ (2 * W.κ ^ 2) fun i hi => (hr _).trans (W.natDegree_cI_le ?_)).trans ?_
    · exact Nat.le_of_lt_succ (Finset.mem_range.1 hi)
    · rw [Finset.card_range]
      exact Nat.mul_le_mul_right _ (by have := W.length_cI_le; omega)
  have b2 : ((Finset.range (W.n + W.m + 1)).biUnion fun i => (wr (seq W.cII) i).roots.toFinset).card
      ≤ (W.κ + 1) * (2 * W.κ ^ 2) := by
    refine (Finset.card_biUnion_le_card_mul _ _ (2 * W.κ ^ 2) fun i hi => (hr _).trans (W.natDegree_cII_le ?_)).trans ?_
    · exact Nat.le_of_lt_succ (Finset.mem_range.1 hi)
    · rw [Finset.card_range]
      exact Nat.mul_le_mul_right _ (by have := W.length_cII_le; omega)
  have b3 : W.Q.roots.toFinset.card ≤ 2 * W.κ ^ 2 := by
    refine (hr _).trans (W.natDegree_Q_le.trans ?_)
    have h3 : W.n ^ 2 ≤ W.κ ^ 2 := Nat.pow_le_pow_left (by have := W.n_lt; omega) 2
    have h4 : W.s ≤ W.κ ^ 2 := W.s_le.trans (Nat.le_self_pow two_ne_zero _)
    omega
  have b4 : (W.S.image fun j : ℂ × ℂ => -j.1 / (2 * j.2)).card ≤ W.κ := Finset.card_image_le.trans (by have := W.card_le; omega)
  have h3 : W.Z.card ≤ (W.κ + 1) * (2 * W.κ ^ 2) + (W.κ + 1) * (2 * W.κ ^ 2) + 2 * W.κ ^ 2 + W.κ := by
    unfold Z
    refine (Finset.card_union_le _ _).trans (add_le_add ((Finset.card_union_le _ _).trans
      (add_le_add ((Finset.card_union_le _ _).trans (add_le_add b1 b2)) b3)) b4)
  refine h3.trans ?_
  have h4 : 2 * W.κ ^ 2 ≤ W.κ ^ 3 := by rw [pow_succ W.κ 2, mul_comm]; exact Nat.mul_le_mul_left _ h2
  have h5 : 4 * W.κ ≤ W.κ ^ 3 := by
    calc 4 * W.κ ≤ W.κ * W.κ * W.κ := Nat.mul_le_mul_right _ (Nat.mul_le_mul h2 h2)
      _ = _ := by ring
  nlinarith

/-- Outside of `Z` no Wronskian of the two lists vanishes. -/
lemma good_cI {x : ℂ} (hx : x ∉ W.Z) : x ∈ good (seq W.cI) (W.n + W.N) := fun i hi h =>
  hx (W.mem_Z_of_root_cI hi ((mem_roots (wr_seq_ne_zero W.nodup_cI W.zero_notMem_cI (by simpa using hi))).2 h))

lemma good_cII {x : ℂ} (hx : x ∉ W.Z) : x ∈ good (seq W.cII) (W.n + W.m) := fun i hi h =>
  hx (W.mem_Z_of_root_cII hi ((mem_roots (wr_seq_ne_zero W.nodup_cII W.zero_notMem_cII (by simpa using hi))).2 h))

/-- Formula (2.6): the coefficients `r_i` differ from the derivatives of the exponents by a small number of poles. -/
lemma norm_rr_cI_sub_le {i : ℕ} (hi : i < W.n + W.N) {x : ℂ} {d : ℝ} (hd : 0 < d) (h : ∀ z ∈ W.Z, d ≤ ‖x - z‖) :
    ‖rr (seq W.cI) i x - (derivative (seq W.cI i).expo).eval x‖ ≤ 4 * W.κ ^ 2 / d := by
  have h1 := norm_logDeriv_le (U := wr (seq W.cI) (i + 1)) hd fun z hz => h z (W.mem_Z_of_root_cI hi hz)
  have h2 := norm_logDeriv_le (U := wr (seq W.cI) i) hd fun z hz => h z (W.mem_Z_of_root_cI hi.le hz)
  have d1 : ((wr (seq W.cI) (i + 1)).natDegree : ℝ) ≤ 2 * W.κ ^ 2 := by exact_mod_cast W.natDegree_cI_le hi
  have d2 : ((wr (seq W.cI) i).natDegree : ℝ) ≤ 2 * W.κ ^ 2 := by exact_mod_cast W.natDegree_cI_le hi.le
  calc _ = ‖(derivative (wr (seq W.cI) (i + 1))).eval x / (wr (seq W.cI) (i + 1)).eval x
        - (derivative (wr (seq W.cI) i)).eval x / (wr (seq W.cI) i).eval x‖ := by rw [rr]; congr 1; ring
    _ ≤ 2 * W.κ ^ 2 / d + 2 * W.κ ^ 2 / d := (norm_sub_le _ _).trans
        (add_le_add (h1.trans (div_le_div_of_nonneg_right d1 hd.le)) (h2.trans (div_le_div_of_nonneg_right d2 hd.le)))
    _ = _ := by ring

lemma norm_rr_cII_sub_le {i : ℕ} (hi : i < W.n + W.m) {x : ℂ} {d : ℝ} (hd : 0 < d) (h : ∀ z ∈ W.Z, d ≤ ‖x - z‖) :
    ‖rr (seq W.cII) i x - (derivative (seq W.cII i).expo).eval x‖ ≤ 4 * W.κ ^ 2 / d := by
  have h1 := norm_logDeriv_le (U := wr (seq W.cII) (i + 1)) hd fun z hz => h z (W.mem_Z_of_root_cII hi hz)
  have h2 := norm_logDeriv_le (U := wr (seq W.cII) i) hd fun z hz => h z (W.mem_Z_of_root_cII hi.le hz)
  have d1 : ((wr (seq W.cII) (i + 1)).natDegree : ℝ) ≤ 2 * W.κ ^ 2 := by exact_mod_cast W.natDegree_cII_le hi
  have d2 : ((wr (seq W.cII) i).natDegree : ℝ) ≤ 2 * W.κ ^ 2 := by exact_mod_cast W.natDegree_cII_le hi.le
  calc _ = ‖(derivative (wr (seq W.cII) (i + 1))).eval x / (wr (seq W.cII) (i + 1)).eval x
        - (derivative (wr (seq W.cII) i)).eval x / (wr (seq W.cII) i).eval x‖ := by rw [rr]; congr 1; ring
    _ ≤ 2 * W.κ ^ 2 / d + 2 * W.κ ^ 2 / d := (norm_sub_le _ _).trans
        (add_le_add (h1.trans (div_le_div_of_nonneg_right d1 hd.le)) (h2.trans (div_le_div_of_nonneg_right d2 hd.le)))
    _ = _ := by ring

end Win

end GaussianCount
