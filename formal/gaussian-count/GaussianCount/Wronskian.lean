module

public import GaussianCount.Basic
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Analysis.Analytic.Polynomial
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Complex.CauchyIntegral
public import Mathlib.Analysis.Normed.Module.Connected

@[expose] public section

open Polynomial Filter Topology
open scoped BigOperators

namespace GaussianCount

variable {t : ℕ → Term} {n : ℕ}

private lemma eval_analytic (p : ℂ[X]) {x : ℂ} : AnalyticAt ℂ p.eval x :=
  (AnalyticOnNhd.eval_polynomial p) x (Set.mem_univ x)

private lemma fn_analytic (a : Term) {x : ℂ} : AnalyticAt ℂ a.fn x :=
  (eval_analytic a.coef).mul (eval_analytic a.expo).cexp

private lemma good_open (t : ℕ → Term) (n : ℕ) : IsOpen (good t n) := by
  have he : good t n = ⋂ i ∈ Finset.range (n + 1), {x | (wr t i).eval x ≠ 0} := by
    ext x
    simp [good]
  rw [he]
  exact isOpen_biInter_finset fun i _ =>
    isOpen_ne_fun (wr t i).differentiable.continuous continuous_const

private lemma eq_near {f g : ℂ → ℂ} {s : Set ℂ} (hs : IsOpen s)
    (h : Set.EqOn f g s) {x : ℂ} (hx : x ∈ s) : f =ᶠ[𝓝 x] g :=
  Filter.mem_of_superset (hs.mem_nhds hx) fun _ hy => h hy

private lemma wr_prefix {t t' : ℕ → Term} (h : ∀ i < n, t i = t' i) :
    wr t n = wr t' n := by
  unfold wr
  congr 1
  apply Matrix.ext
  intro i j
  exact congrArg (fun a : Term => a.pre i) (h j j.isLt)

private lemma pre_degree (a : Term) (h : a.expo.natDegree ≤ 2) (k : ℕ) :
    (a.pre k).natDegree ≤ a.coef.natDegree + k := by
  induction k with
  | zero => simp [Term.pre]
  | succ k ih =>
    rw [Term.pre]
    refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
    · have hd := natDegree_derivative_le (a.pre k)
      omega
    · have hd := natDegree_derivative_le a.expo
      have hm : (derivative a.expo * a.pre k).natDegree ≤
          (derivative a.expo).natDegree + (a.pre k).natDegree := natDegree_mul_le
      omega

private lemma rr_analytic {i : ℕ} (h : i < n) : AnalyticOnNhd ℂ (rr t i) (good t n) :=
  fun _ hx => ((eval_analytic _).add ((eval_analytic _).div (eval_analytic _)
    (hx _ (Nat.succ_le_of_lt h)))).sub ((eval_analytic _).div (eval_analytic _) (hx _ h.le))

private lemma op_analytic {s : Set ℂ} {u : ℂ → ℂ} (hs : s ⊆ good t n)
    (hu : AnalyticOnNhd ℂ u s) : AnalyticOnNhd ℂ (op t n u) s := by
  induction n with
  | zero => simpa using hu
  | succ n ih =>
    have hw := ih (hs.trans (good_anti t (Nat.le_succ n)))
    exact hw.deriv.sub (((rr_analytic (Nat.lt_succ_self n)).mono hs).mul hw)

private lemma step_eqOn {s : Set ℂ} (hs : IsOpen s) {r u v : ℂ → ℂ} (h : Set.EqOn u v s) :
    Set.EqOn (step r u) (step r v) s :=
  fun x hx => by simp only [step, (eq_near hs h hx).deriv_eq, h hx]

private lemma step_linear {r u v : ℂ → ℂ} {x : ℂ} (hu : DifferentiableAt ℂ u x)
    (hv : DifferentiableAt ℂ v x) (a b : ℂ) :
    step r (fun y => a * u y + b * v y) x = a * step r u x + b * step r v x := by
  have hd : deriv (fun y => a * u y + b * v y) x = a * deriv u x + b * deriv v x :=
    ((hu.hasDerivAt.const_mul a).add (hv.hasDerivAt.const_mul b)).deriv
  rw [step, hd]
  unfold step
  ring

private lemma op_linear_on {s : Set ℂ} (hs : IsOpen s) (hst : s ⊆ good t n)
    {u v : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u s) (hv : AnalyticOnNhd ℂ v s) (a b : ℂ) :
    Set.EqOn (op t n fun y => a * u y + b * v y)
      (fun y => a * op t n u y + b * op t n v y) s := by
  induction n with
  | zero => exact fun _ _ => rfl
  | succ n ih =>
    have hsub := hst.trans (good_anti t (Nat.le_succ n))
    intro x hx
    rw [op_succ, op_succ, op_succ, step_eqOn hs (ih hsub) hx]
    exact step_linear ((op_analytic hsub hu x hx).differentiableAt)
      ((op_analytic hsub hv x hx).differentiableAt) a b

private lemma iter_analytic {u : ℂ → ℂ} {x : ℂ} (hu : AnalyticAt ℂ u x) (k : ℕ) :
    AnalyticAt ℂ (iteratedDeriv k u) x := by
  induction k with
  | zero => simpa using hu
  | succ k ih => rw [iteratedDeriv_succ]; exact ih.deriv

private lemma iter_fn (a : Term) (k : ℕ) :
    iteratedDeriv k a.fn = fun x => (a.pre k).eval x * Complex.exp (a.expo.eval x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iteratedDeriv_succ, ih]
    funext x
    have hd : deriv (fun x => (a.pre k).eval x * Complex.exp (a.expo.eval x)) x = _ :=
      ((a.pre k).hasDerivAt x |>.mul ((a.expo.hasDerivAt x).cexp)).deriv
    rw [hd]
    simp only [Term.pre, eval_add, eval_mul]
    ring

/-- A monic differential operator written in the basis of iterated derivatives. -/
private lemma op_expansion (t : ℕ → Term) (n : ℕ) :
    ∃ b : ℕ → ℂ → ℂ, (∀ k, AnalyticOnNhd ℂ (b k) (good t n)) ∧
      ∀ {s : Set ℂ}, IsOpen s → s ⊆ good t n → ∀ (u : ℂ → ℂ), AnalyticOnNhd ℂ u s →
        Set.EqOn (op t n u) (fun x => iteratedDeriv n u x +
          ∑ k ∈ Finset.range n, b k x * iteratedDeriv k u x) s := by
  induction n with
  | zero =>
    exact ⟨fun _ _ => 0, fun _ _ _ => analyticAt_const, fun _ _ u _ x _ => by simp⟩
  | succ n ih =>
    obtain ⟨b, hb, h⟩ := ih
    let r := rr t n
    let c : ℕ → ℂ → ℂ := fun k x =>
      (if k < n then deriv (b k) x - r x * b k x else -r x) +
        (if k = 0 then 0 else b (k - 1) x)
    have hsub := good_anti t (Nat.le_succ n)
    have hr := rr_analytic (t := t) (Nat.lt_succ_self n)
    refine ⟨c, fun k => ?_, fun hs hst u hu x hx => ?_⟩
    · have hleft : AnalyticOnNhd ℂ
          (fun x => if k < n then deriv (b k) x - r x * b k x else -r x) (good t (n + 1)) := by
        by_cases hk : k < n
        · simp only [ite_eq_left hk]
          exact ((hb k).mono hsub).deriv.sub (hr.mul ((hb k).mono hsub))
        · simp only [ite_eq_right hk]
          exact hr.neg
      have hright : AnalyticOnNhd ℂ (fun x => if k = 0 then 0 else b (k - 1) x)
          (good t (n + 1)) := by
        by_cases hk : k = 0
        · simp only [ite_eq_left hk]; exact fun _ _ => analyticAt_const
        · simpa only [ite_eq_right hk] using (hb (k - 1)).mono hsub
      exact hleft.add hright
    · have hx' := hsub (hst hx)
      have hu' := hu x hx
      have he := eq_near hs (h hs (hst.trans hsub) u hu) hx
      have hd : deriv (op t n u) x = iteratedDeriv (n + 1) u x +
          ∑ k ∈ Finset.range n, (deriv (b k) x * iteratedDeriv k u x +
            b k x * iteratedDeriv (k + 1) u x) := by
        rw [he.deriv_eq]
        simp only [iteratedDeriv_succ]
        exact (((iter_analytic hu' n).differentiableAt.hasDerivAt).add
          (HasDerivAt.fun_sum fun k _ =>
            ((hb k x hx').differentiableAt.hasDerivAt).mul
              ((iter_analytic hu' k).differentiableAt.hasDerivAt))).deriv
      rw [op_succ, step, hd, h hs (hst.trans hsub) u hu hx]
      simp only [c, add_mul, Finset.sum_add_distrib]
      have hl : (∑ k ∈ Finset.range (n + 1),
          (if k < n then deriv (b k) x - r x * b k x else -r x) * iteratedDeriv k u x) =
          (∑ k ∈ Finset.range n, (deriv (b k) x - r x * b k x) * iteratedDeriv k u x) +
            -r x * iteratedDeriv n u x := by
        rw [Finset.sum_range_succ]
        simp only [lt_irrefl, ite_false]
        congr 1
        exact Finset.sum_congr rfl fun k hk => by simp [Finset.mem_range.mp hk]
      have hs : (∑ k ∈ Finset.range (n + 1),
          (if k = 0 then 0 else b (k - 1) x) * iteratedDeriv k u x) =
          ∑ k ∈ Finset.range n, b k x * iteratedDeriv (k + 1) u x := by
        rw [Finset.sum_range_succ']
        simp
      rw [hl, hs]
      change _ - r x * _ = _
      simp_rw [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum]
      ring


/-- The Wronskian with the exponential factors of the first `n` columns removed. -/
private noncomputable def border (t : ℕ → Term) (n : ℕ) (u : ℂ → ℂ) (x : ℂ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  Matrix.of fun i => Fin.snoc (fun j : Fin n => ((t j).pre i).eval x) (iteratedDeriv i u x)

private lemma eval_wr (t : ℕ → Term) (n : ℕ) (x : ℂ) :
    (wr t n).eval x = (Matrix.of fun i j : Fin n => ((t j).pre i).eval x).det :=
  (evalRingHom x).map_det _

private lemma border_fn (a : Term) (x : ℂ) :
    (border t n a.fn x).det =
      (wr (Function.update t n a) (n + 1)).eval x * Complex.exp (a.expo.eval x) := by
  let v : Fin (n + 1) → ℂ := Fin.snoc (fun _ : Fin n => 1) (Complex.exp (a.expo.eval x))
  let A := Matrix.of fun i j : Fin (n + 1) => ((Function.update t n a j).pre i).eval x
  have he : border t n a.fn x = Matrix.of fun i j => v j * A i j := by
    apply Matrix.ext
    intro i j
    refine Fin.lastCases ?_ (fun k => ?_) j
    · simp [border, iter_fn, v, A, mul_comm]
    · have hk : (k : ℕ) ≠ n := Nat.ne_of_lt k.isLt
      simp [border, v, A, Function.update_of_ne hk]
  rw [he, Matrix.det_mul_row, Fin.prod_univ_castSucc, eval_wr]
  simp [v, A, mul_comm]

/-- Replacing the last row by the monic operator preserves the determinant. When
the operator kills the first columns, the determinant expands along that row. -/
private lemma border_op {u : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u (good t n)) {x : ℂ}
    (hx : x ∈ good t n) (hkill : ∀ j < n, op t n (t j).fn x = 0) :
    (border t n u x).det = (wr t n).eval x * op t n u x := by
  classical
  let g : Fin (n + 1) → ℂ → ℂ := Fin.snoc (fun j : Fin n => (t j).fn) u
  let A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
    Matrix.of fun i j => iteratedDeriv i (g j) x
  let v : Fin n → ℂ := fun j => Complex.exp ((t j).expo.eval x)
  let B := A.updateRow (Fin.last n) (fun j => op t n (g j) x)
  obtain ⟨b, _, hb⟩ := op_expansion t n
  have hg (j : Fin (n + 1)) : AnalyticOnNhd ℂ (g j) (good t n) := by
    refine Fin.lastCases ?_ (fun k => ?_) j
    · simpa [g] using hu
    · simp only [g, Fin.snoc_castSucc]
      exact fun _ _ => fn_analytic (t k)
  let c : Fin (n + 1) → ℂ := Fin.snoc (fun i : Fin n => b i x) 1
  have hrow : (∑ k, (c k) • A k) =
      fun j => op t n (g j) x := by
    funext j
    simp only [c, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_castSucc,
      Fin.snoc_castSucc, Fin.snoc_last, one_mul]
    change (∑ k : Fin n, b k x * iteratedDeriv k (g j) x) + iteratedDeriv n (g j) x = _
    rw [Fin.sum_univ_eq_sum_range (fun k : ℕ => b k x * iteratedDeriv k (g j) x), add_comm]
    exact (hb (good_open t n) (fun _ hy => hy) (g j) (hg j) hx).symm
  have hdet : B.det = A.det := by
    simpa only [hrow, show c (Fin.last n) = 1 by simp [c], one_smul, B] using
      Matrix.det_updateRow_sum A (Fin.last n) c
  let C := Matrix.of fun i j : Fin n => ((t j).pre i).eval x
  have hminor : B.submatrix Fin.castSucc Fin.castSucc =
      Matrix.of (fun i j : Fin n => v j * C i j) := by
    apply Matrix.ext
    intro i j
    simp [B, A, g, v, C, Matrix.submatrix_apply, Fin.castSucc_ne_last, iter_fn, mul_comm]
  have hzero (j : Fin n) : B (Fin.last n) j.castSucc = 0 := by
    simpa [B, g] using hkill j j.isLt
  have hlast : B (Fin.last n) (Fin.last n) = op t n u x := by simp [B, g]
  have hsign : (-1 : ℂ) ^ (n + n) = 1 := by simp [← two_mul, pow_mul]
  have hB : B.det = op t n u x * ((∏ j, v j) * (wr t n).eval x) := by
    rw [Matrix.det_succ_row B (Fin.last n), Fin.sum_univ_castSucc]
    simp only [hzero, mul_zero, zero_mul, Finset.sum_const_zero, zero_add,
      Fin.val_last, hsign, one_mul, Fin.succAbove_last, hminor, hlast]
    rw [Matrix.det_mul_row v C, eval_wr]
  have hA : A.det = (∏ j, v j) * (border t n u x).det := by
    let v' : Fin (n + 1) → ℂ := Fin.snoc v 1
    have he : A = Matrix.of fun i j => v' j * border t n u x i j := by
      apply Matrix.ext
      intro i j
      refine Fin.lastCases ?_ (fun k => ?_) j
      · simp [A, g, border, v']
      · simp [A, g, border, v', v, iter_fn, mul_comm]
    rw [he, Matrix.det_mul_row v' (border t n u x), Fin.prod_univ_castSucc]
    simp [v']
  apply mul_left_cancel₀ (a := ∏ j, v j) (Finset.prod_ne_zero_iff.mpr fun j _ =>
    Complex.exp_ne_zero _)
  rw [← hA, ← hdet, hB]
  ring

private lemma ratio_deriv {x : ℂ} (hx : x ∈ good t (n + 1)) :
    let f := fun y => (wr t (n + 1)).eval y / (wr t n).eval y *
      Complex.exp ((t n).expo.eval y)
    deriv f x = rr t n x * f x := by
  have h₀ := hx n (Nat.le_succ n)
  have h₁ := hx (n + 1) le_rfl
  have hd := (((wr t (n + 1)).hasDerivAt x).fun_div ((wr t n).hasDerivAt x) h₀).mul
    (((t n).expo.hasDerivAt x).cexp)
  dsimp only
  refine hd.deriv.trans ?_
  unfold rr
  field_simp
  ring

private lemma op_kills (t : ℕ → Term) (n : ℕ) :
    ∀ j < n, Set.EqOn (op t n (t j).fn) (fun _ => 0) (good t n) := by
  induction n with
  | zero => exact fun _ hj => (Nat.not_lt_zero _ hj).elim
  | succ n ih =>
    have hs := good_open t (n + 1)
    have hsub := good_anti t (Nat.le_succ n)
    intro j hj
    by_cases hj' : j < n
    · intro x hx
      rw [op_succ, step_eqOn hs ((ih j hj').mono hsub) hx]
      simp [step]
    · have he : j = n := by omega
      subst j
      let f := fun x => (wr t (n + 1)).eval x / (wr t n).eval x *
        Complex.exp ((t n).expo.eval x)
      have hop : Set.EqOn (op t n (t n).fn) f (good t (n + 1)) := by
        intro x hx
        have h := (border_op (fun _ _ => fn_analytic (t n)) (hsub hx)
          (fun j hj => ih j hj (hsub hx))).symm.trans (border_fn (t n) x)
        rw [Function.update_eq_self] at h
        dsimp only [f]
        rw [div_mul_eq_mul_div, eq_div_iff (hx n (Nat.le_succ n)), mul_comm]
        exact h
      intro x hx
      rw [op_succ, step_eqOn hs hop hx, step, ratio_deriv hx, sub_self]


private lemma border_factor (a : Term) {x : ℂ} (hx : x ∈ good t n) :
    (wr t n).eval x * op t n a.fn x =
      (wr (Function.update t n a) (n + 1)).eval x * Complex.exp (a.expo.eval x) :=
  (border_op (fun _ _ => fn_analytic a) hx (fun j hj => op_kills t n j hj hx)).symm.trans
    (border_fn a x)

private lemma good_nonempty (h : ∀ i ≤ n, wr t i ≠ 0) : (good t n).Nonempty := by
  let p := ∏ i ∈ Finset.range (n + 1), wr t i
  have hp : p ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i hi => h i (by simpa using hi)
  have he : ∃ x : ℂ, p.eval x ≠ 0 := by
    by_contra! hz
    exact hp (Polynomial.funext fun x => by simp [hz x])
  obtain ⟨x, hx⟩ := he
  refine ⟨x, fun i hi hzero => hx ?_⟩
  dsimp only [p]
  rw [eval_prod]
  exact Finset.prod_eq_zero (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)) hzero

/-- On a connected open subset of the good set, the terms span the kernel. -/
private lemma op_kernel {s : Set ℂ} (hs : IsOpen s) (hc : IsPreconnected s)
    (hst : s ⊆ good t n) {u : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u s)
    (hz : Set.EqOn (op t n u) (fun _ => 0) s) :
    ∃ c : ℕ → ℂ, Set.EqOn u (fun x => ∑ j ∈ Finset.range n, c j * (t j).fn x) s := by
  induction n generalizing u with
  | zero =>
    exact ⟨fun _ => 0, fun x hx => by simpa using hz hx⟩
  | succ n ih =>
    let w := op t n u
    let v := op t n (t n).fn
    have hsub := hst.trans (good_anti t (Nat.le_succ n))
    have hw := op_analytic hsub hu
    have hv := op_analytic hsub (u := (t n).fn) (fun _ _ => fn_analytic (t n))
    have hvne (x : ℂ) (hx : x ∈ s) : v x ≠ 0 := by
      have he := border_factor (t n) (hsub hx)
      rw [Function.update_eq_self] at he
      intro hvz
      change op t n (t n).fn x = 0 at hvz
      rw [hvz, mul_zero] at he
      exact (mul_ne_zero (hst hx (n + 1) le_rfl) (Complex.exp_ne_zero _)) he.symm
    have hq : AnalyticOnNhd ℂ (fun x => w x / v x) s :=
      fun x hx => (hw x hx).div (hv x hx) (hvne x hx)
    obtain ⟨a, ha⟩ := hs.exists_is_const_of_deriv_eq_zero hc hq.differentiableOn (by
      intro x hx
      have hw' : deriv w x = rr t n x * w x := sub_eq_zero.mp (hz hx)
      have hv' : deriv v x = rr t n x * v x :=
        sub_eq_zero.mp (op_kills t (n + 1) n (Nat.lt_succ_self n) (hst hx))
      change deriv (fun y => w y / v y) x = 0
      rw [((hw x hx).differentiableAt.hasDerivAt.fun_div
        (hv x hx).differentiableAt.hasDerivAt (hvne x hx)).deriv, hw', hv']
      ring)
    let u' := fun x => u x - a * (t n).fn x
    have hu' : AnalyticOnNhd ℂ u' s := fun x hx =>
      (hu x hx).sub (analyticAt_const.mul (fn_analytic (t n)))
    have hz' : Set.EqOn (op t n u') (fun _ => 0) s := by
      intro x hx
      have hlin : op t n u' x = w x - a * v x := by
        simpa only [u', w, v, sub_eq_add_neg, neg_mul, one_mul] using
          op_linear_on hs hsub hu (fun _ _ => fn_analytic (t n)) 1 (-a) hx
      exact hlin.trans (sub_eq_zero.mpr ((div_eq_iff (hvne x hx)).mp (ha x hx)))
    obtain ⟨c, he⟩ := ih hsub hu' hz'
    refine ⟨Function.update c n a, fun x hx => ?_⟩
    change u x = ∑ j ∈ Finset.range (n + 1), Function.update c n a j * (t j).fn x
    rw [Finset.sum_range_succ, Function.update_self]
    have hh : (∑ j ∈ Finset.range n, Function.update c n a j * (t j).fn x) =
        ∑ j ∈ Finset.range n, c j * (t j).fn x := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [Function.update_of_ne (Nat.ne_of_lt (Finset.mem_range.mp hj))]
    rw [hh]
    exact sub_eq_iff_eq_add.mp (he hx)

private lemma border_analytic {u : ℂ → ℂ} (hu : Differentiable ℂ u) (x : ℂ) :
    AnalyticAt ℂ (fun y => (border t n u y).det) x := by
  have hentry (i j : Fin (n + 1)) : AnalyticAt ℂ (fun y => border t n u y i j) x := by
    refine Fin.lastCases ?_ (fun k => ?_) j
    · simpa only [border, Matrix.of_apply, Fin.snoc_last] using iter_analytic (hu.analyticAt x) i
    · simpa only [border, Matrix.of_apply, Fin.snoc_castSucc] using
        (eval_analytic ((t k).pre i) (x := x))
  simp only [Matrix.det_apply']
  exact Finset.analyticAt_fun_sum _ fun σ _ =>
    analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun j _ => hentry (σ j) j)

theorem isOpen_good (t : ℕ → Term) (n : ℕ) : IsOpen (good t n) :=
  good_open t n

theorem wr_congr {t t' : ℕ → Term} (h : ∀ i < n, t i = t' i) : wr t n = wr t' n :=
  wr_prefix h

theorem op_congr {t t' : ℕ → Term} (h : ∀ i < n, t i = t' i) : op t n = op t' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h' : ∀ i < n, t i = t' i := fun i hi => h i (Nat.lt_succ_of_lt hi)
    funext u
    have hr : rr t n = rr t' n := by
      funext x
      unfold rr
      rw [h n (Nat.lt_succ_self n), wr_prefix h, wr_prefix h']
    rw [op_succ, op_succ, ih h', hr]

theorem natDegree_wr_le (h : ∀ i < n, (t i).expo.natDegree ≤ 2) :
    (wr t n).natDegree ≤ n * (n - 1) / 2 + ∑ i ∈ Finset.range n, (t i).coef.natDegree := by
  rw [wr, Matrix.det_apply, ← Finset.sum_range_id, ← Fin.sum_univ_eq_sum_range,
    ← Fin.sum_univ_eq_sum_range]
  refine natDegree_sum_le_of_forall_le _ _ fun σ _ => ?_
  refine (natDegree_smul_le _ _).trans ((natDegree_prod_le _ _).trans ?_)
  calc
    _ ≤ ∑ i : Fin n, ((t i).coef.natDegree + (σ i).val) :=
      Finset.sum_le_sum fun i _ => pre_degree (t i) (h i i.isLt) (σ i)
    _ = _ := by
      rw [Finset.sum_add_distrib, Equiv.sum_comp σ (fun i : Fin n => i.val), add_comm]

theorem analyticOnNhd_rr {i : ℕ} (h : i < n) : AnalyticOnNhd ℂ (rr t i) (good t n) :=
  rr_analytic h

theorem analyticOnNhd_op {u : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u (good t n)) :
    AnalyticOnNhd ℂ (op t n u) (good t n) :=
  op_analytic (fun _ hx => hx) hu

theorem op_linear {u v : ℂ → ℂ} (hu : AnalyticOnNhd ℂ u (good t n)) (hv : AnalyticOnNhd ℂ v (good t n))
    (a b : ℂ) {x : ℂ} (hx : x ∈ good t n) :
    op t n (fun y => a * u y + b * v y) x = a * op t n u x + b * op t n v x :=
  op_linear_on (good_open t n) (fun _ hy => hy) hu hv a b hx

theorem op_eqOn {u v : ℂ → ℂ} (h : Set.EqOn u v (good t n)) : Set.EqOn (op t n u) (op t n v) (good t n) := by
  have aux (k : ℕ) : Set.EqOn (op t k u) (op t k v) (good t n) := by
    induction k with
    | zero => simpa using h
    | succ k hk => exact step_eqOn (good_open t n) hk
  exact aux n

theorem wr_mul_op_fn (a : Term) {x : ℂ} (hx : x ∈ good t n) :
    (wr t n).eval x * op t n a.fn x
      = (wr (Function.update t n a) (n + 1)).eval x * Complex.exp (a.expo.eval x) :=
  border_factor a hx

theorem op_fn_eq_zero {j : ℕ} (hj : j < n) {x : ℂ} (hx : x ∈ good t n) : op t n (t j).fn x = 0 :=
  op_kills t n j hj hx

theorem exists_entire (t : ℕ → Term) (n : ℕ) {u : ℂ → ℂ} (hu : Differentiable ℂ u) :
    ∃ Φ : ℂ → ℂ, Differentiable ℂ Φ ∧ ∀ x ∈ good t n, Φ x = (wr t n).eval x * op t n u x := by
  refine ⟨fun x => (border t n u x).det, fun x => (border_analytic hu x).differentiableAt, ?_⟩
  exact fun x hx => border_op (fun z _ => hu.analyticAt z) hx (fun j hj => op_kills t n j hj hx)

theorem wr_ne_zero
    (h : ∀ c : ℕ → ℂ, (∀ x, ∑ i ∈ Finset.range n, c i * (t i).fn x = 0) → ∀ i < n, c i = 0) :
    ∀ i ≤ n, wr t i ≠ 0 := by
  intro i
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    intro hi
    cases i with
    | zero => simp
    | succ i =>
      intro hz
      obtain ⟨x, hx⟩ := good_nonempty (t := t) (n := i) (fun j hj =>
        ih j (Nat.lt_succ_of_le hj) ((Nat.le_succ_of_le hj).trans hi))
      obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp (good_open t i) x hx
      have hk : Set.EqOn (op t i (t i).fn) (fun _ => 0) (Metric.ball x ε) := by
        intro y hy
        have he := border_factor (t i) (hs hy)
        rw [Function.update_eq_self, hz, eval_zero, zero_mul] at he
        exact (mul_eq_zero.mp he).resolve_left (hs hy i le_rfl)
      obtain ⟨c, he⟩ := op_kernel Metric.isOpen_ball Metric.isPreconnected_ball hs
        (fun _ _ => fn_analytic (t i)) hk
      have he' : (t i).fn = fun y => ∑ j ∈ Finset.range i, c j * (t j).fn y :=
        AnalyticOnNhd.eq_of_eventuallyEq (fun _ _ => fn_analytic (t i))
          (Finset.analyticOnNhd_fun_sum _ fun j _ z _ => analyticAt_const.mul (fn_analytic (t j)))
          (eq_near Metric.isOpen_ball he (Metric.mem_ball_self hε))
      let d (j : ℕ) := if j < i then -c j else if j = i then 1 else 0
      have hd (y : ℂ) : ∑ j ∈ Finset.range (i + 1), d j * (t j).fn y = 0 := by
        rw [Finset.sum_range_succ]
        have hh : (∑ j ∈ Finset.range i, d j * (t j).fn y) =
            -(∑ j ∈ Finset.range i, c j * (t j).fn y) := by
          rw [← Finset.sum_neg_distrib]
          exact Finset.sum_congr rfl fun j hj => by simp [d, Finset.mem_range.mp hj]
        rw [hh, ← congrFun he' y]
        simp [d]
      have hdn (y : ℂ) : ∑ j ∈ Finset.range n, d j * (t j).fn y = 0 := by
        rw [← hd y]
        apply (Finset.sum_subset (Finset.range_mono hi) ?_).symm
        intro j _ hj
        have hj' : i < j := Nat.lt_of_not_ge fun hj' => hj (Finset.mem_range.mpr (Nat.lt_succ_of_le hj'))
        simp [d, not_lt_of_ge hj'.le, ne_of_gt hj']
      simpa [d] using h d hdn i (Nat.lt_of_succ_le hi)

end GaussianCount
