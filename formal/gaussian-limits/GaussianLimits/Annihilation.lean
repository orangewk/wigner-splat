module

public import GaussianLimits.Basic
public import Mathlib.Algebra.Polynomial.Derivative

/-!
# Annihilation

The operator `∂ - ∂ (p j)` maps `a * exp (p i)` to `(∂ a + (∂ (p i) - ∂ (p j)) * a) * exp (p i)`.
If the operators are applied with sufficient multiplicities, in any order, they annihilate every term.
The statement about the prefactors is purely algebraic.  It is used for polynomials in one variable
over a ring and for partial derivatives of polynomials in `d` variables.
-/

@[expose] public section

namespace GaussianLimits

section abstract

variable {A ι : Type*} [CommRing A]

/-- Effect of the operator with index `j` on the prefactor of the term with index `i`. -/
def step (δ : ι → A → A) (p : ι → A) (i j : ι) (a : A) : A :=
  δ j a + (δ j (p i) - δ j (p j)) * a

/-- Effect of the operators with indices in the list, applied from left to right. -/
def steps (δ : ι → A → A) (p : ι → A) (i : ι) (l : List ι) (a : A) : A :=
  l.foldl (fun a j => step δ p i j a) a

@[simp] lemma steps_nil (δ : ι → A → A) (p : ι → A) (i : ι) (a : A) : steps δ p i [] a = a := rfl

@[simp] lemma steps_cons (δ : ι → A → A) (p : ι → A) (i j : ι) (l : List ι) (a : A) :
    steps δ p i (j :: l) a = steps δ p i l (step δ p i j a) := rfl

lemma steps_append (δ : ι → A → A) (p : ι → A) (i : ι) (l₁ l₂ : List ι) (a : A) :
    steps δ p i (l₁ ++ l₂) a = steps δ p i l₂ (steps δ p i l₁ a) := by
  simp [steps, List.foldl_append]

lemma steps_replicate (δ : ι → A → A) (p : ι → A) (i j : ι) (n : ℕ) (a : A) :
    steps δ p i (List.replicate n j) a = (step δ p i j)^[n] a := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ, steps_cons, ih, Function.iterate_succ_apply]

/-- The indices with multiplicities: the first one `s + 1` times, and so on. -/
def blocks (m : ℕ) : ℕ → List ι → List ι
  | _, [] => []
  | s, j :: js => List.replicate (s + 1) j ++ blocks m (s + m * (s + 1)) js

lemma mem_of_mem_blocks {m : ℕ} {j : ι} {js : List ι} : ∀ {s : ℕ}, j ∈ blocks m s js → j ∈ js := by
  induction js with
  | nil => intro s h; simp [blocks] at h
  | cons i js ih =>
    intro s h
    simp only [blocks, List.mem_append, List.mem_replicate] at h
    rcases h with ⟨_, rfl⟩ | h
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (ih h)

/-- `deg` behaves like the degree of a polynomial and `D` like a derivative. -/
structure IsDeg (deg : A → ℕ) (D : A → A) : Prop where
  map_zero : D 0 = 0
  le : ∀ a, deg (D a) ≤ deg a
  add : ∀ a b, deg (a + b) ≤ max (deg a) (deg b)
  mul : ∀ a b, deg (a * b) ≤ deg a + deg b
  iterate : ∀ a n, deg a ≤ n → D^[n + 1] a = 0

variable {δ : ι → A → A} {p : ι → A} {deg : A → ℕ} {m : ℕ}

lemma step_zero {i j : ι} (h : δ j 0 = 0) : step δ p i j 0 = 0 := by simp [step, h]

lemma steps_zero {i : ι} {l : List ι} (h : ∀ j ∈ l, δ j 0 = 0) : steps δ p i l 0 = 0 := by
  induction l with
  | nil => rfl
  | cons j l ih =>
    rw [steps_cons, step_zero (h j List.mem_cons_self)]
    exact ih fun i hi => h i (List.mem_cons_of_mem _ hi)

lemma step_self (i : ι) : step δ p i i = δ i := by
  ext a; simp [step]

lemma deg_iterate_step_le {i j : ι} (h : IsDeg deg (δ j)) (hm : deg (δ j (p i) - δ j (p j)) ≤ m)
    (n : ℕ) (a : A) : deg ((step δ p i j)^[n] a) ≤ deg a + m * n := by
  induction n generalizing a with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply]
    refine (ih _).trans ?_
    have h1 : deg (step δ p i j a) ≤ deg a + m := by
      refine (h.add _ _).trans (max_le ((h.le a).trans (Nat.le_add_right _ _)) ?_)
      refine (h.mul _ _).trans ?_
      omega
    rw [Nat.mul_succ]
    omega

/-- **Annihilation.**  Every term whose index is in the list is annihilated. -/
theorem steps_blocks {i : ι} {js : List ι} (h : ∀ j ∈ js, IsDeg deg (δ j))
    (hm : ∀ j ∈ js, deg (δ j (p i) - δ j (p j)) ≤ m) (hi : i ∈ js) :
    ∀ {s : ℕ} {a : A}, deg a ≤ s → steps δ p i (blocks m s js) a = 0 := by
  induction js with
  | nil => simp at hi
  | cons j js ih =>
    intro s a ha
    rw [blocks, steps_append, steps_replicate]
    by_cases hij : i = j
    · subst hij
      rw [step_self, (h i List.mem_cons_self).iterate a s ha]
      exact steps_zero fun j hj => (h j (List.mem_cons_of_mem _ (mem_of_mem_blocks hj))).map_zero
    · have hi' : i ∈ js := (List.mem_cons.1 hi).resolve_left hij
      refine ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
        (fun j hj => hm j (List.mem_cons_of_mem _ hj)) hi' ?_
      have := deg_iterate_step_le (h j List.mem_cons_self) (hm j List.mem_cons_self) (s + 1) a
      omega

lemma steps_ne_zero {i : ι} {l : List ι} (h : ∀ j ∈ l, ∀ a, a ≠ 0 → step δ p i j a ≠ 0) {a : A}
    (ha : a ≠ 0) : steps δ p i l a ≠ 0 := by
  induction l generalizing a with
  | nil => exact ha
  | cons j l ih =>
    exact ih (fun i hi => h i (List.mem_cons_of_mem _ hi)) (h j List.mem_cons_self a ha)

end abstract

/-! ### Polynomials in one variable -/

lemma isDeg_derivative (R : Type*) [CommRing R] :
    IsDeg (Polynomial.natDegree : Polynomial R → ℕ) Polynomial.derivative where
  map_zero := Polynomial.derivative_zero
  le p := (Polynomial.natDegree_derivative_le p).trans (Nat.sub_le _ _)
  add := Polynomial.natDegree_add_le
  mul _ _ := Polynomial.natDegree_mul_le
  iterate _ _ h := Polynomial.iterate_derivative_eq_zero (Nat.lt_succ_of_le h)

/-! ### Partial derivatives -/

section pderiv

open MvPolynomial

variable {d : ℕ}

lemma totalDegree_pderiv_le (i : Fin d) (p : MvPolynomial (Fin d) ℂ) :
    (pderiv i p).totalDegree ≤ p.totalDegree - 1 := by
  refine totalDegree_le_of_support_subset fun α hα => ?_
  rw [coeff_pderiv] at hα
  have h1 := degree_le_totalDegree (mem_support_iff.2 (left_ne_zero_of_mul hα))
  rw [map_add, Finsupp.degree_single] at h1
  omega

lemma pderiv_eq_zero_of_totalDegree {i : Fin d} {p : MvPolynomial (Fin d) ℂ} (hp : p.totalDegree = 0) :
    pderiv i p = 0 := by
  rw [totalDegree_eq_zero_iff_eq_C.1 hp, pderiv_C]

lemma isDeg_pderiv (i : Fin d) :
    IsDeg (MvPolynomial.totalDegree : MvPolynomial (Fin d) ℂ → ℕ) (pderiv i) where
  map_zero := map_zero _
  le p := (totalDegree_pderiv_le i p).trans (Nat.sub_le _ _)
  add := totalDegree_add
  mul := totalDegree_mul
  iterate p n h := by
    induction n generalizing p with
    | zero => exact pderiv_eq_zero_of_totalDegree (Nat.le_zero.1 h)
    | succ n ih =>
      rw [Function.iterate_succ_apply]
      exact ih _ ((totalDegree_pderiv_le i p).trans (by omega))

end pderiv

end GaussianLimits
