module

public import GaussianLimits.Independence
public import GaussianLimits.Taylor
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Analysis.Complex.LocallyUniformLimit
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Vandermonde
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Algebra.BigOperators.Intervals

/-!
# The degree of the limit

Let `S.card` exponentials `exp (r n j)` be given whose exponents tend to zero, and let linear combinations of
them converge to a polynomial `T`.  The restriction to a line through the origin on which `T` keeps its degree
reduces the bound for `deg T` to one variable.  There the spans of the exponentials have orthonormal bases with
respect to the coefficients of the polynomials in `exists_taylor`, and along a subsequence these bases converge to
a basis of a space `V` of polynomials that contains `T`.  A determinant of the derivatives `(t d/dt)^a` of the
exponentials shows that the degrees of the elements of a basis of `V` with increasing degrees have a sum of at most
`m (0 + 1 + ⋯ + (ν - 1))`, where `ν` is the dimension of `V`.  This bounds the largest degree.
-/

@[expose] public section

open Filter Topology MvPolynomial
open scoped BigOperators

namespace GaussianLimits

noncomputable section

private abbrev CP := Polynomial ℂ

/-- A polynomial in one variable of `MvPolynomial (Fin 1) ℂ` as an element of `Polynomial ℂ`. -/
private def uni : MvPolynomial (Fin 1) ℂ ≃ₐ[ℂ] CP := uniqueAlgEquiv ℂ (Fin 1)

private lemma uni_eval (p : MvPolynomial (Fin 1) ℂ) (t : ℂ) :
    (uni p).eval t = eval (fun _ => t) p := by
  simpa [uni] using (MvPolynomial.eval₂_uniqueAlgEquiv (a := fun _ : Fin 1 => t)
    (φ := RingHom.id ℂ) (f := p))

private lemma uni_degree (p : MvPolynomial (Fin 1) ℂ) : (uni p).natDegree = p.totalDegree := by
  apply le_antisymm
  · apply Polynomial.natDegree_le_iff_coeff_eq_zero.2
    intro n hn
    rw [uni, coeff_uniqueAlgEquiv]
    exact coeff_eq_zero_of_totalDegree_le le_rfl (by simpa using hn)
  · refine totalDegree_le_of_support_subset fun α h => ?_
    rw [Finsupp.unique_single α, Finsupp.degree_single]
    have he : (uni p).coeff (α default) ≠ 0 := by
      rw [uni, coeff_uniqueAlgEquiv, ← Finsupp.unique_single α]
      exact h
    exact Polynomial.le_natDegree_of_ne_zero he

/-- The polynomial `t ↦ p (t z)`. -/
private def restrictLine {d : ℕ} (z : Fin d → ℂ) (p : MvPolynomial (Fin d) ℂ) : CP :=
  ∑ α ∈ p.support, Polynomial.monomial α.degree (p.coeff α * ∏ i, z i ^ α i)

private lemma line_eval {d : ℕ} (z : Fin d → ℂ) (p : MvPolynomial (Fin d) ℂ) (t : ℂ) :
    (restrictLine z p).eval t = eval (t • z) p := by
  rw [restrictLine, Polynomial.eval_finsetSum, MvPolynomial.eval_eq']
  apply Finset.sum_congr rfl
  intro α _
  simp only [Polynomial.eval_monomial, Pi.smul_apply, smul_eq_mul, mul_pow, Finset.prod_mul_distrib,
    Finset.prod_pow_eq_pow_sum, Finsupp.degree_eq_sum]
  ring

private lemma line_coeff {d N : ℕ} (z : Fin d → ℂ) (p : MvPolynomial (Fin d) ℂ)
    (hp : p.totalDegree ≤ N) (k : ℕ) :
    (restrictLine z p).coeff k =
      ∑ α ∈ monos d N, if α.degree = k then p.coeff α * ∏ i, z i ^ α i else 0 := by
  simp only [restrictLine, Polynomial.finsetSum_coeff, Polynomial.coeff_monomial]
  rw [Finset.sum_subset (support_subset_monos hp)]
  intro α _ ha
  simp [notMem_support_iff.1 ha]

private lemma line_degree_le {d : ℕ} (z : Fin d → ℂ) (p : MvPolynomial (Fin d) ℂ) :
    (restrictLine z p).natDegree ≤ p.totalDegree := by
  apply Polynomial.natDegree_le_iff_coeff_eq_zero.2
  intro k hk
  rw [line_coeff z p le_rfl]
  apply Finset.sum_eq_zero
  intro α ha
  have hlt := lt_of_le_of_lt (mem_monos.1 ha) hk
  simp [ne_of_lt hlt]

private lemma exists_line_degree {d : ℕ} {p : MvPolynomial (Fin d) ℂ} (hp : p ≠ 0) :
    ∃ z, (restrictLine z p).natDegree = p.totalDegree := by
  classical
  let q := homogeneousComponent p.totalDegree p
  have hq : q ≠ 0 := by
    have hs : p.support.Nonempty := by simpa using hp
    obtain ⟨α, ha, he⟩ := Finset.exists_mem_eq_sup _ hs
      (f := fun α : Fin d →₀ ℕ => α.degree)
    have hd : p.totalDegree = α.degree := by
      have hsum (β : Fin d →₀ ℕ) : β.degree = β.sum (fun _ n => n) := by
        rw [Finsupp.degree_eq_sum, Finsupp.sum_fintype _ _ (fun _ => rfl)]
      simpa only [totalDegree, hsum] using he
    intro hz
    have hh := congrArg (fun Q : MvPolynomial (Fin d) ℂ => Q.coeff α) hz
    simp [q, coeff_homogeneousComponent, hd, Finsupp.degree_eq_sum] at hh
    exact (mem_support_iff.1 ha) hh
  obtain ⟨z, hz⟩ : ∃ z, eval z q ≠ 0 := by
    by_contra! h
    exact hq (MvPolynomial.funext fun z => by simpa using h z)
  refine ⟨z, le_antisymm (line_degree_le z p) (Polynomial.le_natDegree_of_ne_zero ?_)⟩
  have hqs : q.support ⊆ monos d p.totalDegree := by
    intro α ha
    apply mem_monos.2
    have hh := mem_support_iff.1 ha
    simp only [q, coeff_homogeneousComponent, Finsupp.degree_eq_sum] at hh ⊢
    split at hh <;> simp_all
  rw [line_coeff z p le_rfl]
  rw [eval_eq', Finset.sum_subset hqs (fun α _ h => by rw [notMem_support_iff.1 h, zero_mul])] at hz
  simpa only [q, coeff_homogeneousComponent, Finsupp.degree_eq_sum, ite_mul, zero_mul] using hz

-- Powers of the Euler operator multiply the coefficient of degree k by k^a.
/-- The operator `z d/dz` on functions. -/
private def euler (f : ℂ → ℂ) (z : ℂ) : ℂ := z * deriv f z

/-- The operator `z d/dz` on polynomials. -/
private def eulerPoly (p : CP) : CP := Polynomial.X * p.derivative

private lemma eulerPoly_coeff (p : CP) (k : ℕ) :
    (eulerPoly p).coeff k = p.coeff k * (k : ℂ) := by
  cases k with
  | zero => simp [eulerPoly]
  | succ k => simp [eulerPoly, Polynomial.coeff_X_mul, Polynomial.coeff_derivative]

private lemma eulerPoly_iter_coeff (p : CP) (a k : ℕ) :
    ((eulerPoly^[a]) p).coeff k = p.coeff k * (k : ℂ) ^ a := by
  induction a with
  | zero => simp
  | succ a ih => rw [Function.iterate_succ_apply', eulerPoly_coeff, ih, pow_succ, mul_assoc]

private lemma eulerPoly_degree (p : CP) : (eulerPoly p).natDegree ≤ p.natDegree :=
  Polynomial.natDegree_le_iff_coeff_eq_zero.2 fun k hk => by
    rw [eulerPoly_coeff, Polynomial.coeff_eq_zero_of_natDegree_lt hk, zero_mul]

private lemma eulerPoly_iter_degree (p : CP) (a : ℕ) :
    ((eulerPoly^[a]) p).natDegree ≤ p.natDegree := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Function.iterate_succ_apply']
    exact (eulerPoly_degree _).trans ih

private lemma euler_iter_eval (p : CP) (a : ℕ) :
    (euler^[a]) p.eval = ((eulerPoly^[a]) p).eval := by
  induction a with
  | zero => rfl
  | succ a ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    ext z
    simp [euler, eulerPoly, Polynomial.deriv]

/-- The polynomial `exp (-p) (z d/dz)^a exp p`. -/
private def expEuler (p : CP) : ℕ → CP
  | 0 => 1
  | a + 1 => eulerPoly (expEuler p a) + eulerPoly p * expEuler p a

private lemma expEuler_degree {p : CP} {m : ℕ} (hp : p.natDegree ≤ m) (a : ℕ) :
    (expEuler p a).natDegree ≤ a * m := by
  induction a with
  | zero => simp [expEuler]
  | succ a ih =>
    rw [expEuler, Nat.succ_mul]
    refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_)
    · exact (eulerPoly_degree _).trans (ih.trans (Nat.le_add_right _ _))
    · exact Polynomial.natDegree_mul_le.trans
        (add_comm m (a * m) ▸ Nat.add_le_add ((eulerPoly_degree _).trans hp) ih)

/-- The function `z ↦ ∑ i, c i * exp (p i (z))`. -/
private def expPolySum {ν : ℕ} (c : Fin ν → ℂ) (p : Fin ν → CP) (z : ℂ) : ℂ :=
  ∑ i, c i * Complex.exp ((p i).eval z)

private lemma euler_expPolySum {ν : ℕ} (c : Fin ν → ℂ) (p : Fin ν → CP) (a : ℕ) :
    (euler^[a]) (expPolySum c p) =
      fun z => ∑ j, c j * (expEuler (p j) a).eval z * Complex.exp ((p j).eval z) := by
  induction a with
  | zero => ext z; simp [expPolySum, expEuler]
  | succ a ih =>
    rw [Function.iterate_succ_apply', ih]
    ext z
    have h := HasDerivAt.fun_sum (u := Finset.univ) fun j (_ : j ∈ Finset.univ) =>
      (((expEuler (p j) a).hasDerivAt z).const_mul (c j)).mul ((p j).hasDerivAt z).cexp
    have hd := h.deriv
    simp only [Pi.mul_apply] at hd
    rw [euler, hd, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    simp only [expEuler, eulerPoly, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X]
    ring

private lemma tendstoLocallyUniformly_euler {F : ℕ → ℂ → ℂ} {f : ℂ → ℂ}
    (h : TendstoLocallyUniformly F f atTop) (hF : ∀ n, Differentiable ℂ (F n))
    (hf : Differentiable ℂ (deriv f)) :
    TendstoLocallyUniformly (fun n => euler (F n)) (euler f) atTop := by
  have hd := h.tendstoLocallyUniformlyOn (s := Set.univ)
  have hder := hd.deriv (.of_forall fun n => (hF n).differentiableOn) isOpen_univ
  rw [tendstoLocallyUniformlyOn_univ] at hder
  have hid : TendstoLocallyUniformly (fun _ : ℕ => (id : ℂ → ℂ)) id atTop := by
    rw [Metric.tendstoLocallyUniformly_iff]
    intro ε hε x
    exact ⟨Set.univ, Filter.univ_mem, .of_forall fun _ _ _ => by simpa using hε⟩
  exact hid.fun_mul₀ hder continuous_id hf.continuous

private lemma coeff_prod_at_sum {ι : Type*} (s : Finset ι) (p : ι → CP) (b : ι → ℕ)
    (hp : ∀ i ∈ s, (p i).natDegree ≤ b i) :
    (∏ i ∈ s, p i).coeff (∑ i ∈ s, b i) = ∏ i ∈ s, (p i).coeff (b i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi, Finset.prod_insert hi,
      Polynomial.coeff_mul, Finset.sum_eq_single (b i, ∑ j ∈ s, b j)]
    · rw [ih fun j hj => hp j (Finset.mem_insert_of_mem hj)]
    · intro x hx hne
      have hsum := Finset.mem_antidiagonal.1 hx
      by_cases h : b i < x.1
      · rw [Polynomial.coeff_eq_zero_of_natDegree_lt ((hp i (Finset.mem_insert_self _ _)).trans_lt h), zero_mul]
      · have hx2 : (∑ j ∈ s, b j) < x.2 := by
          apply lt_of_not_ge
          intro hge
          exact hne (Prod.ext (by omega) (by omega))
        have hprod := ((Polynomial.natDegree_prod_le s p).trans
          (Finset.sum_le_sum fun j hj => hp j (Finset.mem_insert_of_mem hj))).trans_lt hx2
        rw [Polynomial.coeff_eq_zero_of_natDegree_lt hprod, mul_zero]
    · simp

private lemma det_degree_le {ν : ℕ} (A : Matrix (Fin ν) (Fin ν) CP) (b : Fin ν → ℕ)
    (h : ∀ i j, (A i j).natDegree ≤ b j) :
    A.det.natDegree ≤ ∑ j, b j := by
  rw [Matrix.det_apply]
  refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun σ _ => ?_
  refine (Polynomial.natDegree_smul_le _ _).trans ?_
  exact (Polynomial.natDegree_prod_le _ _).trans (Finset.sum_le_sum fun i _ => h _ i)

/-- The determinant of the derivatives `(z d/dz)^a (B i)` for `a < ν`. -/
private def polyWronskian {ν : ℕ} (B : Fin ν → CP) : CP :=
  (Matrix.of fun i (a : Fin ν) => (eulerPoly^[a.val]) (B i)).det

/-- The degree of the determinant is the sum of the degrees, if these are distinct. -/
private lemma polyWronskian_degree {ν : ℕ} (B : Fin ν → CP)
    (hB : ∀ i, B i ≠ 0) (hd : Function.Injective fun i => (B i).natDegree) :
    (polyWronskian B).natDegree = ∑ i, (B i).natDegree := by
  let A : Matrix (Fin ν) (Fin ν) CP := Matrix.of fun i a => (eulerPoly^[a.val]) (B i)
  let deg := fun i => (B i).natDegree
  change A.det.natDegree = ∑ i, deg i
  apply Polynomial.natDegree_eq_of_le_of_coeff_ne_zero
  · rw [← Matrix.det_transpose]
    exact det_degree_le _ deg fun i j => eulerPoly_iter_degree _ _
  · let V := Matrix.vandermonde (fun i => (deg i : ℂ))
    have hv : V.det ≠ 0 :=
      Matrix.det_vandermonde_ne_zero_iff.2 fun i j h => hd (Nat.cast_injective h)
    have htop : A.det.coeff (∑ i, deg i) =
        (Matrix.of fun i a => (B i).leadingCoeff * V i a).det := by
      rw [← Matrix.det_transpose A, ← Matrix.det_transpose (Matrix.of _)]
      simp only [Matrix.det_apply, Polynomial.finsetSum_coeff, Polynomial.coeff_smul]
      apply Finset.sum_congr rfl
      intro σ _
      congr 1
      simp only [A, Matrix.transpose_apply, Matrix.of_apply]
      rw [coeff_prod_at_sum _ _ deg (fun i _ => eulerPoly_iter_degree (B i) _)]
      apply Finset.prod_congr rfl
      intro i _
      simp only [eulerPoly_iter_coeff, V, Matrix.vandermonde, Matrix.of_apply, deg,
        Polynomial.coeff_natDegree]
    rw [htop, Matrix.det_mul_column]
    exact mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => Polynomial.leadingCoeff_ne_zero.2 (hB i)) hv

private lemma polynomial_limit_degree {N : ℕ} {p : ℕ → CP} {q : CP}
    (hp : ∀ n, (p n).natDegree ≤ N)
    (h : ∀ z, Tendsto (fun n => (p n).eval z) atTop (𝓝 (q.eval z))) :
    q.natDegree ≤ N := by
  let s := Finset.range (N + 1)
  let nodes : ℕ → ℂ := fun i => i
  have hn : Set.InjOn nodes s := (Nat.cast_injective (R := ℂ)).injOn
  let I := fun f : ℂ → ℂ => Lagrange.interpolate s nodes (f ∘ nodes)
  have hi : ∀ n, p n = I (p n).eval := fun n => Lagrange.eq_interpolate hn (by
    refine lt_of_le_of_lt (Polynomial.degree_le_natDegree) ?_
    simp only [s, Finset.card_range, Nat.cast_withBot, WithBot.coe_lt_coe]
    exact Nat.lt_succ_of_le (hp n))
  have hI : ∀ z, Tendsto (fun n => (I (p n).eval).eval z) atTop (𝓝 ((I q.eval).eval z)) := by
    intro z

    simp only [I, Lagrange.interpolate_apply, Function.comp_apply, Polynomial.eval_finsetSum,
      Polynomial.eval_mul, Polynomial.eval_C]
    exact tendsto_finsetSum _ fun i _ => (h (nodes i)).mul_const _
  have heq : q = I q.eval := by
    apply Polynomial.funext
    intro z
    exact tendsto_nhds_unique (h z) ((hI z).congr fun n => congrArg (Polynomial.eval z) (hi n).symm)
  rw [heq]
  apply (Polynomial.natDegree_le_iff_degree_le).2
  simpa [I, s] using (Lagrange.degree_interpolate_le (q.eval ∘ nodes) hn)

/-- The determinant for the limits of linear combinations of exponentials with small exponents. -/
private lemma limit_wronskian_degree {ν m : ℕ} (p : ℕ → Fin ν → CP)
    (hp : ∀ n j, (p n j).natDegree ≤ m)
    (hsmall : ∀ j z, Tendsto (fun n => (p n j).eval z) atTop (𝓝 0))
    (K : ℕ → Matrix (Fin ν) (Fin ν) ℂ) (B : Fin ν → CP)
    (h : ∀ i, TendstoLocallyUniformly (fun n => expPolySum (K n i) (p n)) (B i).eval atTop) :
    (polyWronskian B).natDegree ≤ m * ∑ i : Fin ν, i.val := by
  let H : ℕ → Matrix (Fin ν) (Fin ν) CP :=
    fun n => Matrix.of fun j a => expEuler (p n j) a.val
  let W : ℕ → CP := fun n => Polynomial.C (K n).det * (H n).det
  refine polynomial_limit_degree (p := W) (fun n => ?_) (fun z => ?_)
  · have hH := det_degree_le (H n) (fun a => a.val * m) (fun j a => expEuler_degree (hp n j) _)
    change (Polynomial.C (K n).det * (H n).det).natDegree ≤ _
    rw [← Finset.sum_mul, mul_comm _ m] at hH
    exact Polynomial.natDegree_mul_le.trans (by simpa using hH)
  · have he (i : Fin ν) (a : ℕ) : TendstoLocallyUniformly
        (fun n => (euler^[a]) (expPolySum (K n i) (p n))) (((eulerPoly^[a]) (B i)).eval) atTop := by
      induction a with
      | zero => exact h i
      | succ a ih =>
        simp only [Function.iterate_succ_apply']
        have h1 := euler_iter_eval ((eulerPoly^[a]) (B i)) 1
        simp only [Function.iterate_one] at h1
        rw [← h1]
        refine tendstoLocallyUniformly_euler ih (fun n => ?_) ?_
        · rw [euler_expPolySum]
          exact Differentiable.fun_sum fun j _ =>
            ((differentiable_const (c := K n i j)).mul (expEuler (p n j) a).differentiable).mul
              ((p n j).differentiable.cexp)
        · rw [show deriv ((eulerPoly^[a] (B i)).eval) = (eulerPoly^[a] (B i)).derivative.eval from
            funext fun z => Polynomial.deriv _]
          exact Polynomial.differentiable _
    let Z : ℕ → Matrix (Fin ν) (Fin ν) ℂ := fun n =>
      Matrix.of fun i a => (euler^[a.val]) (expPolySum (K n i) (p n)) z
    have hZ : Tendsto (fun n => (Z n).det) atTop (𝓝 ((polyWronskian B).eval z)) := by
      change Tendsto _ _ (𝓝 ((Polynomial.evalRingHom z) _))
      rw [polyWronskian, RingHom.map_det]
      apply (continuous_id.matrix_det.tendsto _).comp
      exact tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun a =>
        (he i a.val).tendstoLocallyUniformlyOn.tendsto_at (Set.mem_univ z)
    let e : ℕ → ℂ := fun n => Complex.exp (∑ j, (p n j).eval z)
    have he0 : Tendsto e atTop (𝓝 1) := by
      have hs := tendsto_finsetSum Finset.univ (fun j _ => hsmall j z)
      simpa [e, Function.comp_def] using (Complex.continuous_exp.tendsto 0).comp (by simpa using hs)
    have hfactor (n : ℕ) : (Z n).det = (W n).eval z * e n := by
      let A := (H n).map (Polynomial.evalRingHom z)
      have hmat : Z n = K n * Matrix.of (fun j a => Complex.exp ((p n j).eval z) * A j a) := by
        ext i a
        simp only [Z, Matrix.of_apply, euler_expPolySum, Matrix.mul_apply, A, H,
          Matrix.map_apply, Polynomial.coe_evalRingHom]
        exact Finset.sum_congr rfl fun j _ => by ring
      rw [hmat, Matrix.det_mul, Matrix.det_mul_column, ← Complex.exp_sum]
      have hA : A.det = ((H n).det).eval z := (RingHom.map_det (Polynomial.evalRingHom z) (H n)).symm
      rw [hA]
      change _ = (Polynomial.C (K n).det * (H n).det).eval z * e n
      rw [Polynomial.eval_mul, Polynomial.eval_C]
      simp only [e]
      ring
    simpa only [div_one] using (hZ.div he0 one_ne_zero).congr fun n => by
      change (Z n).det / e n = _
      rw [hfactor n, mul_div_cancel_right₀ _ (Complex.exp_ne_zero _)]

-- Split off a polynomial of top degree using the kernel of its leading coefficient map.
/-- A space of polynomials of bounded degree has a basis whose elements have increasing degrees. -/
private lemma polynomial_basis_by_degree (N : ℕ) (V : Submodule ℂ CP)
    (hV : ∀ p ∈ V, p ≠ 0 → p.natDegree < N) :
    ∃ (k : ℕ) (B : Fin k → CP), StrictMono (fun i => (B i).natDegree) ∧
      LinearIndependent ℂ B ∧ Submodule.span ℂ (Set.range B) = V := by
  classical
  induction N generalizing V with
  | zero =>
    refine ⟨0, Fin.elim0, fun i => i.elim0, linearIndependent_empty_type, ?_⟩
    · simp only [Set.range_eq_empty, Submodule.span_empty]
      exact le_antisymm bot_le fun p hp => by
        by_contra pne
        exact (Nat.not_lt_zero _) (hV p hp (by simpa using pne))
  | succ N ih =>
    let L := Polynomial.lcoeff ℂ N
    let U := V ⊓ LinearMap.ker L
    have hU : ∀ p ∈ U, p ≠ 0 → p.natDegree < N := by
      intro p hp hne
      have hd := hV p hp.1 hne
      have hz : p.coeff N = 0 := hp.2
      by_contra hn
      have he : p.natDegree = N := by omega
      exact hne (Polynomial.leadingCoeff_eq_zero.1 (by simpa [Polynomial.leadingCoeff, he] using hz))
    by_cases h : ∃ p ∈ V, L p ≠ 0
    · obtain ⟨p, hp, hp0⟩ := h
      obtain ⟨k, B, hB, hind, hspan⟩ := ih U hU
      have hpne : p ≠ 0 := fun hz => hp0 (by simp [hz])
      have hpd : p.natDegree = N :=
        le_antisymm (Nat.le_of_lt_succ (hV p hp hpne)) (Polynomial.le_natDegree_of_ne_zero hp0)
      have hb i : B i ∈ U := hspan ▸ Submodule.subset_span (Set.mem_range_self i)
      have hnmem : p ∉ Submodule.span ℂ (Set.range B) := fun hp' => hp0 ((hspan ▸ hp').2)
      refine ⟨k + 1, Fin.snoc B p, ?_, hind.finSnoc hnmem, ?_⟩
      · intro i j
        refine Fin.lastCases ?_ (fun j' => ?_) j
        · refine Fin.lastCases ?_ (fun i' => ?_) i
          · exact fun hlt => (lt_irrefl _ hlt).elim
          · intro _
            simpa [hpd] using hU (B i') (hb i') (hind.ne_zero i')
        · refine Fin.lastCases ?_ (fun i' => ?_) i
          · intro hw
            exact (not_lt_of_ge (Fin.le_last _ ) hw).elim
          · intro hlt
            simpa using hB (show i' < j' by simpa using hlt)
      · rw [Fin.range_snoc, Submodule.span_insert, hspan]
        apply le_antisymm
        · exact sup_le ((Submodule.span_singleton_le_iff_mem p V).2 hp) inf_le_left
        · intro q hq
          let c := L q / L p
          have hq' : q - c • p ∈ U := by
            constructor
            · exact V.sub_mem hq (V.smul_mem c hp)
            · change L (q - c • p) = 0
              rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hp0, sub_self]
          have h1 : c • p ∈ Submodule.span ℂ ({p} : Set CP) :=
            Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton p))
          rw [← sub_add_cancel q (c • p)]
          exact Submodule.add_mem _ ((le_sup_right : U ≤ _ ) hq') ((le_sup_left : Submodule.span ℂ {p} ≤ _) h1)
    · have hu : U = V := le_antisymm inf_le_left fun p hp =>
        ⟨hp, LinearMap.mem_ker.2 (by by_contra hp'; exact h ⟨p, hp, hp'⟩)⟩
      rw [← hu]
      exact ih U hU

private lemma degree_of_span_le {ν : ℕ} (B : Fin ν → CP) (q : CP)
    (hq : q ∈ Submodule.span ℂ (Set.range B)) :
    q.natDegree ≤ Finset.univ.sup fun i => (B i).natDegree := by
  refine Submodule.span_induction (fun p hp => ?_) ?_ (fun p q _ _ hp hq => ?_)
    (fun c p _ hp => ?_) hq
  · obtain ⟨i, rfl⟩ := hp
    exact Finset.le_sup (f := fun j => (B j).natDegree) (Finset.mem_univ i)
  · simp
  · exact (Polynomial.natDegree_add_le _ _).trans (max_le hp hq)
  · exact (Polynomial.natDegree_smul_le _ _).trans hp

private lemma degree_from_wronskian {ν m : ℕ} (B : Fin ν → CP) (q : CP)
    (hB : StrictMono fun i => (B i).natDegree)
    (hBn : ∀ i, B i ≠ 0) (hq : q ∈ Submodule.span ℂ (Set.range B))
    (hw : (polyWronskian B).natDegree ≤ m * ∑ i : Fin ν, i.val) (hm : 1 ≤ m) :
    2 * q.natDegree ≤ (ν - 1) * ((m - 1) * ν + 2) := by
  cases ν with
  | zero => simpa using degree_of_span_le B q hq
  | succ k =>
    let D := fun i => (B i).natDegree
    have hD : q.natDegree ≤ D (Fin.last k) := (degree_of_span_le B q hq).trans
      (Finset.sup_le fun i _ => hB.monotone (Fin.le_last i))
    have hsum : (∑ i : Fin k, i.val) + q.natDegree ≤ ∑ i : Fin (k + 1), D i := by
      rw [Fin.sum_univ_castSucc]
      refine Nat.add_le_add (Finset.sum_le_sum fun i _ => ?_) hD
      have hl (j : Fin (k + 1)) : j.val ≤ D j := by
        induction j using Fin.induction with
        | zero => exact Nat.zero_le _
        | succ j ih =>
          have hj : j.castSucc < j.succ := by simp [Fin.lt_def]
          have ht : D j.castSucc < D j.succ := hB hj
          change j.val.succ ≤ D j.succ
          change j.val ≤ D j.castSucc at ih
          omega
      exact hl i.castSucc
    have hh := hsum.trans ((polyWronskian_degree B hBn hB.injective) ▸ hw)
    have htri : (∑ i : Fin (k + 1), i.val) * 2 = (k + 1) * k := by
      rw [Fin.sum_univ_eq_sum_range (fun i => i), Finset.sum_range_id_mul_two]
      simp
    have hsplit : (∑ i : Fin (k + 1), i.val) = (∑ i : Fin k, i.val) + k := by
      rw [Fin.sum_univ_castSucc]
      rfl
    change 2 * q.natDegree ≤ k * ((m - 1) * (k + 1) + 2)
    calc
      2 * q.natDegree ≤ 2 * ((m - 1) * (∑ i : Fin (k + 1), i.val) + k) := by
        apply Nat.mul_le_mul_left
        have hsplitm : m * (∑ i : Fin (k + 1), i.val) =
            (m - 1) * (∑ i : Fin (k + 1), i.val) + (∑ i : Fin (k + 1), i.val) := by
          calc
            _ = ((m - 1) + 1) * _ := congrArg (· * _) (Nat.sub_add_cancel hm).symm
            _ = _ := by ring
        omega
      _ = _ := by
        calc
          2 * ((m - 1) * (∑ i : Fin (k + 1), i.val) + k) =
              (m - 1) * ((∑ i : Fin (k + 1), i.val) * 2) + 2 * k := by ring
          _ = _ := by rw [htri]; ring

private lemma local_of_error {f : ℕ → ℂ → ℂ} {g : ℂ → ℂ}
    (h : ∀ R : ℝ, 0 ≤ R → ∃ b : ℕ → ℝ, Tendsto b atTop (𝓝 0) ∧
      ∀ n z, ‖z‖ ≤ R → ‖f n z - g z‖ ≤ b n) :
    TendstoLocallyUniformly f g atTop := by
  refine tendstoLocallyUniformly_of_forall_exists_nhds fun x => ?_
  let R := ‖x‖ + 1
  have hx : x ∈ Metric.ball 0 R := by simp [R, dist_zero_right]
  obtain ⟨b, hb, hbound⟩ := h R (by positivity)
  refine ⟨_, Metric.isOpen_ball.mem_nhds hx, Metric.tendstoUniformlyOn_iff.2 fun ε hε => ?_⟩
  filter_upwards [hb.eventually_lt_const hε] with n hn z hz
  rw [dist_eq_norm, norm_sub_rev]
  have hz' : ‖z‖ < R := by simpa [Metric.mem_ball, dist_zero_right] using hz
  exact (hbound n z hz'.le).trans_lt hn

private abbrev OnePoly := MvPolynomial (Fin 1) ℂ

private abbrev CoeffSpace (M : ℕ) := EuclideanSpace ℂ (monos 1 M)

private def pack (M : ℕ) : OnePoly →ₗ[ℂ] CoeffSpace M where
  toFun p := WithLp.toLp 2 (coeffVec M p)
  map_add' p q := by
    apply WithLp.ofLp_injective
    ext α
    simp [coeffVec]
  map_smul' c p := by
    apply WithLp.ofLp_injective
    ext α
    simp [coeffVec]

private lemma pack_ofVec {M : ℕ} (x : CoeffSpace M) : pack M (ofVec (WithLp.ofLp x)) = x := by
  apply WithLp.ofLp_injective
  funext α
  exact coeff_ofVec _ α

private lemma pack_norm {M : ℕ} {p : OnePoly} (hp : p.totalDegree ≤ M) :
    coeffNorm p ≤ ‖pack M p‖ := by
  apply coeffNorm_le (norm_nonneg _)
  intro α
  by_cases ha : α ∈ monos 1 M
  · exact PiLp.norm_apply_le (pack M p) ⟨α, ha⟩
  · rw [coeff_eq_zero_of_totalDegree_le hp (not_le.1 fun h => ha (mem_monos.2 h)), norm_zero]
    exact norm_nonneg _

/-- Orthonormal bases of the spans of the exponentials converge along a subsequence. -/
private lemma exists_limit_frame {ν m : ℕ} (r : ℕ → Fin ν → OnePoly)
    (hr : ∀ n j, (r n j).totalDegree ≤ m) (hr0 : ∀ n j, constantCoeff (r n j) = 0)
    (hinj : ∀ n, Function.Injective (r n))
    (hsmall : ∀ j α, Tendsto (fun n => (r n j).coeff α) atTop (𝓝 0)) :
    ∃ (M : ℕ) (φ : ℕ → ℕ) (K : ℕ → Module.Basis (Fin ν) ℂ (Fin ν → ℂ))
      (Q : Fin ν → CP), StrictMono φ ∧ LinearIndependent ℂ Q ∧
      (∀ i, (Q i).natDegree ≤ M) ∧
      ∀ i, TendstoLocallyUniformly
        (fun n => expPolySum (K n i) (fun j => uni (r (φ n) j))) (Q i).eval atTop := by
  classical
  obtain ⟨M, A, hA, hex⟩ := exists_taylor 1 m 0 (Finset.univ : Finset (Fin ν))
  choose t ht using fun n => hex (r n) (fun j _ => hr n j) (fun j _ => hr0 n j)
  let Cmap : (Fin ν → ℂ) →ₗ[ℂ] (Fin ν → OnePoly) :=
    LinearMap.pi fun j => (Algebra.linearMap ℂ OnePoly).comp (LinearMap.proj j)
  have hC (x : Fin ν → ℂ) (j : Fin ν) : Cmap x j = C (x j) := rfl
  have hb (n : ℕ) (x : Fin ν → ℂ) := ht n (Cmap x) (by simp [hC])
  let L : ℕ → (Fin ν → ℂ) →ₗ[ℂ] CoeffSpace M := fun n => (pack M).comp ((t n).comp Cmap)
  have hL (n : ℕ) : Function.Injective (L n) := by
    apply (LinearMap.ker_eq_bot).1
    apply LinearMap.ker_eq_bot'.2
    intro x hx
    have hzero : t n (Cmap x) = 0 := by
      have hn := pack_norm (hb n x).1
      change L n x = 0 at hx
      change coeffNorm (t n (Cmap x)) ≤ ‖L n x‖ at hn
      rw [hx, norm_zero] at hn
      exact coeffNorm_eq_zero.1 (le_antisymm hn (coeffNorm_nonneg _))
    have he : ∀ z, expSum Finset.univ (Cmap x) (r n) z = 0 := fun z => by
      have hp := (hb n x).2 (∑ j, coeffNorm (r n j)) (Finset.sum_nonneg fun _ _ => coeffNorm_nonneg _)
        (fun j _ => Finset.single_le_sum (fun _ _ => coeffNorm_nonneg _) (Finset.mem_univ j)) z
      simpa [hzero, coeffNorm] using hp
    have hc := eq_zero_of_expSum_eq_zero (hinj n).injOn (fun j _ => hr0 n j)
      (Ω := Set.univ) isOpen_univ Set.univ_nonempty fun z _ => he (toC z)
    funext j
    change x j = 0
    exact MvPolynomial.C_injective (Fin 1) ℂ (by simpa only [hC, map_zero] using hc j (Finset.mem_univ j))
  let E := fun n => LinearEquiv.ofInjective (L n) (hL n)
  have hdim (n : ℕ) : Module.finrank ℂ (LinearMap.range (L n)) = ν := by
    rw [← (E n).finrank_eq, Module.finrank_pi]
    simp
  let O := fun n => (stdOrthonormalBasis ℂ (LinearMap.range (L n))).reindex (finCongr (hdim n))
  let K := fun n => (O n).toBasis.map (E n).symm
  let Y : ℕ → Fin ν → CoeffSpace M := fun n i => L n (K n i)
  have hY (n : ℕ) (i : Fin ν) : Y n i = ((O n i : LinearMap.range (L n)) : CoeffSpace M) :=
    congrArg Subtype.val ((E n).apply_symm_apply (O n i))
  have horth (n : ℕ) : Orthonormal ℂ (Y n) := by
    rw [show Y n = fun i => ((O n i : LinearMap.range (L n)) : CoeffSpace M) from funext (hY n)]
    exact (O n).orthonormal
  let compact := Set.pi Set.univ (fun _ : Fin ν => Metric.closedBall (0 : CoeffSpace M) 1)
  have hk : IsCompact compact := isCompact_univ_pi fun _ => isCompact_closedBall _ _
  obtain ⟨y, _, φ, hφ, hy⟩ := hk.isSeqCompact (x := Y) (fun n i _ => by
    simpa [Metric.mem_closedBall, dist_zero_right] using ((horth n).norm_eq_one i).le)
  have hyi (i : Fin ν) : Tendsto (fun n => Y (φ n) i) atTop (𝓝 (y i)) :=
    (continuous_apply i).tendsto _ |>.comp hy
  have hoy : Orthonormal ℂ y := by
    apply orthonormal_iff_ite.2
    intro i j
    exact tendsto_nhds_unique ((hyi i).inner (hyi j))
      (tendsto_const_nhds.congr fun n => (orthonormal_iff_ite.1 (horth (φ n)) i j).symm)
  let q : Fin ν → OnePoly := fun i => ofVec (WithLp.ofLp (y i))
  let Q : Fin ν → CP := fun i => uni (q i)
  have hq (i : Fin ν) : (q i).totalDegree ≤ M := totalDegree_ofVec_le _
  have hliq : LinearIndependent ℂ q := LinearIndependent.of_comp (pack M) (by
    simpa [Function.comp_def, q, pack_ofVec] using hoy.linearIndependent)
  refine ⟨M, φ, fun n => K (φ n), Q, hφ, hliq.map' uni.toLinearMap (LinearMap.ker_eq_bot.2 uni.injective),
    fun i => (uni_degree _).trans_le (hq i), fun i => ?_⟩
  let δ : ℕ → ℝ := fun n => ∑ j, coeffNorm (r (φ n) j)
  have hδ : Tendsto δ atTop (𝓝 0) := by
    have hh (j : Fin ν) : Tendsto (fun n => coeffNorm (r (φ n) j)) atTop (𝓝 0) := by
      simpa [Function.comp_def] using (coeffNorm_sub_tendsto (T' := (0 : OnePoly)) (fun n => hr n j)
        (fun α => by simpa using hsmall j α)).2.comp hφ.tendsto_atTop
    simpa [δ] using tendsto_finsetSum Finset.univ (fun j _ => hh j)
  let P : ℕ → OnePoly := fun n => t (φ n) (Cmap (K (φ n) i))
  have hP (n : ℕ) : (P n).totalDegree ≤ M := (hb _ _).1
  have hcoeff (α : Fin 1 →₀ ℕ) : Tendsto (fun n => (P n).coeff α) atTop (𝓝 ((q i).coeff α)) := by
    by_cases ha : α ∈ monos 1 M
    · let u : monos 1 M := ⟨α, ha⟩
      have hx := ((PiLp.continuous_apply 2 (fun _ : monos 1 M => ℂ) u).tendsto (y i)).comp (hyi i)
      rw [show (q i).coeff α = WithLp.ofLp (y i) u from coeff_ofVec _ u]
      exact hx
    · have hd : M < α.degree := not_le.1 fun h => ha (mem_monos.2 h)
      simp [coeff_eq_zero_of_totalDegree_le (hP _) hd, coeff_eq_zero_of_totalDegree_le (hq i) hd]
  have hdif := (coeffNorm_sub_tendsto hP hcoeff).2
  obtain ⟨D, hD, hDineq⟩ := exists_norm_eval_le 1 M
  apply local_of_error
  intro R hR
  let b : ℕ → ℝ := fun n => A * δ n * (1 + R) ^ M * Real.exp (A * δ n * (1 + R) ^ m) +
    D * coeffNorm (P n - q i) * (1 + R) ^ M
  refine ⟨b, ?_, fun n z hz => ?_⟩
  · have harg : Tendsto (fun n => A * δ n * (1 + R) ^ m) atTop (𝓝 0) := by
      simpa using ((tendsto_const_nhds (x := A)).mul hδ).mul_const ((1 + R) ^ m)
    have hexp := (Real.continuous_exp.tendsto 0).comp harg
    simpa [b, Function.comp_def] using
      ((((tendsto_const_nhds (x := A)).mul hδ).mul_const ((1 + R) ^ M)).mul hexp).add
        (((tendsto_const_nhds (x := D)).mul hdif).mul_const ((1 + R) ^ M))
  · let x : Fin 1 → ℂ := fun _ => z
    have hx : ‖x‖ ≤ R := (pi_norm_le_iff_of_nonneg hR).2 fun _ => hz
    have hδn : 0 ≤ δ n := Finset.sum_nonneg fun _ _ => coeffNorm_nonneg _
    have hest := (hb (φ n) (K (φ n) i)).2 (δ n) hδn
      (fun j _ => Finset.single_le_sum (fun _ _ => coeffNorm_nonneg _) (Finset.mem_univ j)) x
    have hnorm : coeffNorm (P n) ≤ 1 := (pack_norm (hP n)).trans ((horth (φ n)).norm_eq_one i).le
    have hpow (a : ℕ) : (1 + ‖x‖) ^ a ≤ (1 + R) ^ a :=
      pow_le_pow_left₀ (by positivity) (by linarith) _
    have h1 : ‖expPolySum (K (φ n) i) (fun j => uni (r (φ n) j)) z - eval x (P n)‖ ≤
        A * δ n * (1 + R) ^ M * Real.exp (A * δ n * (1 + R) ^ m) := by
      have ht' : expSum Finset.univ (Cmap (K (φ n) i)) (r (φ n)) x =
          expPolySum (K (φ n) i) (fun j => uni (r (φ n) j)) z := by
        simp [expSum, expPolySum, hC, uni_eval, x]
      rw [← ht']
      refine hest.trans (mul_le_mul ?_ ?_ (Real.exp_nonneg _) (by positivity))
      · calc
          _ ≤ A * δ n * 1 * (1 + R) ^ M :=
            mul_le_mul (mul_le_mul_of_nonneg_left hnorm (by positivity)) (hpow M)
              (by positivity) (by positivity)
          _ = _ := by ring
      · exact Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left (hpow m) (by positivity))
    have h2 := hDineq (P n - q i) ((totalDegree_sub _ _).trans (max_le (hP n) (hq i))) x
    rw [map_sub] at h2
    dsimp only [Q]
    rw [uni_eval, ← sub_add_sub_cancel _ (eval x (P n)) (eval x (q i))]
    exact (norm_add_le _ _).trans
      (add_le_add h1 (h2.trans (mul_le_mul_of_nonneg_left (hpow M)
        (mul_nonneg hD (coeffNorm_nonneg _)))))

/-- A limit of linear combinations belongs to the span of the limits of the bases. -/
private lemma limit_mem_span {ν : ℕ} (p : ℕ → Fin ν → CP) (c : ℕ → Fin ν → ℂ)
    (K : ℕ → Module.Basis (Fin ν) ℂ (Fin ν → ℂ)) (Q : Fin ν → CP) (q : CP)
    (hQ : LinearIndependent ℂ Q)
    (h : ∀ i z, Tendsto (fun n => expPolySum (K n i) (p n) z) atTop (𝓝 ((Q i).eval z)))
    (hq : ∀ z, Tendsto (fun n => expPolySum (c n) (p n) z) atTop (𝓝 (q.eval z))) :
    q ∈ Submodule.span ℂ (Set.range Q) := by
  let x : ℕ → Fin ν → ℂ := fun n i => (K n).repr (c n) i
  let a : ℕ → ℝ := fun n => (1 + ‖x n‖)⁻¹
  let v : ℕ → Fin ν → ℂ := fun n => (a n : ℂ) • x n
  have ha (n : ℕ) : 0 ≤ a n := by dsimp [a]; positivity
  have hv (n : ℕ) : a n + ‖v n‖ = 1 := by
    rw [show v n = (a n : ℂ) • x n by rfl, norm_smul, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (ha n)]
    change (1 + ‖x n‖)⁻¹ + (1 + ‖x n‖)⁻¹ * ‖x n‖ = 1
    rw [← mul_one_add, inv_mul_cancel₀ (by positivity)]
  obtain ⟨lim, _, ψ, hψ, hl⟩ :=
    ((isCompact_Icc : IsCompact (Set.Icc (0 : ℝ) 1)).prod
      (isCompact_closedBall (0 : Fin ν → ℂ) 1)).isSeqCompact
      (x := fun n => (a n, v n)) fun n => by
        simp only [Set.mem_prod, Set.mem_Icc, Metric.mem_closedBall, dist_zero_right]
        exact ⟨⟨ha n, by linarith [hv n, norm_nonneg (v n)]⟩, by linarith [hv n, ha n]⟩
  have hal : Tendsto (fun n => a (ψ n)) atTop (𝓝 lim.1) := (continuous_fst.tendsto lim).comp hl
  have hvl : Tendsto (fun n => v (ψ n)) atTop (𝓝 lim.2) := (continuous_snd.tendsto lim).comp hl
  have hvlim : lim.1 + ‖lim.2‖ = 1 :=
    tendsto_nhds_unique (hal.add hvl.norm) (tendsto_const_nhds.congr fun n => (hv (ψ n)).symm)
  have hx (n : ℕ) : ∑ i, x n i • K n i = c n := (K n).sum_repr (c n)
  have hEq (n : ℕ) (z : ℂ) :
      (a n : ℂ) * expPolySum (c n) (p n) z =
        ∑ i, v n i * expPolySum (K n i) (p n) z := by
    simp only [expPolySum, v, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    have hxj := congrFun (hx n) j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hxj
    rw [← hxj, Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  have hcomb : (lim.1 : ℂ) • q = ∑ i, lim.2 i • Q i := by
    apply Polynomial.funext
    intro z
    simp only [Polynomial.eval_smul, Polynomial.eval_finsetSum, smul_eq_mul]
    have hlhs := ((Complex.continuous_ofReal.tendsto _).comp hal).mul ((hq z).comp hψ.tendsto_atTop)
    have hrhs := tendsto_finsetSum Finset.univ fun i _ =>
      (((continuous_apply i).tendsto _).comp hvl).mul ((h i z).comp hψ.tendsto_atTop)
    exact tendsto_nhds_unique (hlhs.congr fun n => hEq (ψ n) z) hrhs
  have hne : lim.1 ≠ 0 := by
    intro hz
    have hzero : ∑ i, lim.2 i • Q i = 0 := by simp [← hcomb, hz]
    have hvec : lim.2 = 0 :=
      funext fun i => linearIndependent_iff'.1 hQ Finset.univ lim.2 hzero i (Finset.mem_univ i)
    simp [hz, hvec] at hvlim
  apply (Submodule.smul_mem_iff _ (Complex.ofReal_ne_zero.2 hne)).1
  rw [hcomb]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_range_self i))

private lemma local_finsetSum {ι : Type*} (S : Finset ι) (F : ι → ℕ → ℂ → ℂ) (f : ι → ℂ → ℂ)
    (h : ∀ i ∈ S, TendstoLocallyUniformly (F i) (f i) atTop) :
    TendstoLocallyUniformly (fun n z => ∑ i ∈ S, F i n z) (fun z => ∑ i ∈ S, f i z) atTop := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    apply local_of_error
    exact fun _ _ => ⟨_, tendsto_const_nhds, fun _ _ _ => by simp⟩
  | insert i S hi ih =>
    simp only [Finset.sum_insert hi]
    exact (h i (Finset.mem_insert_self _ _)).fun_add (ih fun j hj => h j (Finset.mem_insert_of_mem hj))

/-- The bound for one variable and distinct exponents. -/
private lemma univariate_bound {ν m : ℕ} (r : ℕ → Fin ν → OnePoly)
    (c : ℕ → Fin ν → ℂ) (hr : ∀ n j, (r n j).totalDegree ≤ m)
    (hr0 : ∀ n j, constantCoeff (r n j) = 0) (hinj : ∀ n, Function.Injective (r n))
    (hsmall : ∀ j α, Tendsto (fun n => (r n j).coeff α) atTop (𝓝 0))
    (q : CP) (hlim : ∀ z, Tendsto (fun n => expPolySum (c n) (fun j => uni (r n j)) z)
      atTop (𝓝 (q.eval z))) (hm : 1 ≤ m) :
    2 * q.natDegree ≤ (ν - 1) * ((m - 1) * ν + 2) := by
  obtain ⟨M, φ, K, Q, hφ, hQ, hdeg, hframe⟩ := exists_limit_frame r hr hr0 hinj hsmall
  let p : ℕ → Fin ν → CP := fun n j => uni (r (φ n) j)
  have hpoint (i : Fin ν) (z : ℂ) := (hframe i).tendstoLocallyUniformlyOn.tendsto_at (Set.mem_univ z)
  have hspan := limit_mem_span p (c ∘ φ) K Q q hQ hpoint (fun z => (hlim z).comp hφ.tendsto_atTop)
  let V := Submodule.span ℂ (Set.range Q)
  obtain ⟨k, B, hBd, hBi, hBspan⟩ := polynomial_basis_by_degree (M + 1) V (fun w hw _ => by
    exact Nat.lt_succ_of_le ((degree_of_span_le Q w hw).trans (Finset.sup_le fun i _ => hdeg i)))
  have hcard : k = ν := by
    have hk := finrank_span_eq_card hBi
    rw [hBspan] at hk
    have hn := finrank_span_eq_card hQ
    exact by simpa [V] using hk.symm.trans hn
  subst k
  have hBl (i : Fin ν) : B i ∈ V := hBspan ▸ Submodule.subset_span (Set.mem_range_self i)
  have hrepr (i : Fin ν) : ∃ g : Fin ν → ℂ, B i = ∑ j, g j • Q j := by
    have hi := hBl i
    change B i ∈ Submodule.span ℂ (Set.range Q) at hi
    rw [← Fintype.range_linearCombination] at hi
    obtain ⟨v, hv⟩ := hi
    exact ⟨v, hv.symm⟩
  choose g hg using hrepr
  let J : ℕ → Matrix (Fin ν) (Fin ν) ℂ := fun n => Matrix.of fun i j => ∑ l, g i l * K n l j

  have hlocal (i : Fin ν) : TendstoLocallyUniformly (fun n => expPolySum (J n i) (p n)) (B i).eval atTop := by
    have hsum := local_finsetSum Finset.univ
      (fun j n z => g i j * expPolySum (K n j) (p n) z)
      (fun j z => g i j * (Q j).eval z) (fun j _ => ?_)
    · refine (hsum.congr fun n z => ?_).congr_right (fun z => ?_)
      · simp only [expPolySum, J, Matrix.of_apply, Finset.mul_sum, Finset.sum_mul, mul_assoc]
        rw [Finset.sum_comm]
      · rw [hg i, Polynomial.eval_finsetSum]
        simp only [Polynomial.eval_smul, smul_eq_mul]
    · have hc : TendstoLocallyUniformly (fun (_ : ℕ) (_ : ℂ) => g i j) (fun _ => g i j) atTop := by
        apply local_of_error
        exact fun _ _ => ⟨_, tendsto_const_nhds, fun _ _ _ => by simp⟩
      exact hc.fun_mul₀ (hframe j) continuous_const (Q j).differentiable.continuous
  have hpd (n : ℕ) (j : Fin ν) : (p n j).natDegree ≤ m := (uni_degree _).trans_le (hr _ _)
  have hpe (j : Fin ν) (z : ℂ) : Tendsto (fun n => (p n j).eval z) atTop (𝓝 0) := by
    have ht (k : ℕ) : Tendsto (fun n => (p n j).coeff k * z ^ k) atTop (𝓝 0) := by
      simpa only [p, uni, coeff_uniqueAlgEquiv, Function.comp_def, zero_mul] using
        ((hsmall j (Finsupp.single default k)).comp hφ.tendsto_atTop).mul_const (z ^ k)
    have hs := tendsto_finsetSum (Finset.range (m + 1)) (fun k _ => ht k)
    simp only [Finset.sum_const_zero] at hs
    exact hs.congr fun n => (Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le (hpd n j)) z).symm
  refine degree_from_wronskian B q hBd (fun i => hBi.ne_zero i) (hBspan.symm ▸ hspan)
    (limit_wronskian_degree p hpd hpe J B hlocal) hm

/-- **The degree of the limit.**  If the exponents tend to zero and the linear combinations converge to a nonzero
polynomial `T`, then `deg T ≤ (μ - 1) ((m - 1) μ + 2) / 2`, where `μ = S.card`. -/
theorem totalDegree_le_of_tendsto {d m : ℕ} {ι : Type*} (S : Finset ι)
    (c : ℕ → ι → ℂ) (r : ℕ → ι → MvPolynomial (Fin d) ℂ)
    (hr : ∀ n, ∀ j ∈ S, (r n j).totalDegree ≤ m) (hr0 : ∀ n, ∀ j ∈ S, constantCoeff (r n j) = 0)
    (hlim : ∀ j ∈ S, ∀ α, Tendsto (fun n => (r n j).coeff α) atTop (𝓝 0))
    {T : MvPolynomial (Fin d) ℂ} (h0 : T ≠ 0)
    (hT : TendstoLocallyUniformly (fun n => expSum S (fun j => C (c n j)) (r n)) (fun z => eval z T) atTop) :
    2 * T.totalDegree ≤ (S.card - 1) * ((m - 1) * S.card + 2) := by
  classical
  obtain ⟨z, hz⟩ := exists_line_degree h0
  let q := restrictLine z T
  let R := fun n j => restrictLine z (r n j)
  have hR (n : ℕ) (j : ι) (hj : j ∈ S) : (R n j).natDegree ≤ m :=
    (line_degree_le _ _).trans (hr n j hj)
  have hR0 (n : ℕ) (j : ι) (hj : j ∈ S) : (R n j).coeff 0 = 0 := by
    change (restrictLine z (r n j)).coeff 0 = 0
    rw [Polynomial.coeff_zero_eq_eval_zero, line_eval, zero_smul, MvPolynomial.eval_zero]
    exact hr0 n j hj
  have hp (t : ℂ) : Tendsto (fun n => ∑ j ∈ S, c n j * Complex.exp ((R n j).eval t))
      atTop (𝓝 (q.eval t)) := by
    have hh := hT.tendstoLocallyUniformlyOn.tendsto_at (a := t • z) (Set.mem_univ _)
    simpa [expSum, R, q, line_eval] using hh
  change q.natDegree = T.totalDegree at hz
  rw [← hz]
  by_cases hm : 1 ≤ m
  swap
  · have hzero (n : ℕ) (j : ι) (hj : j ∈ S) : R n j = 0 := by
      ext k
      by_cases hk : k = 0
      · simpa [hk] using hR0 n j hj
      · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (show (R n j).natDegree < k by
          have := hR n j hj
          omega), Polynomial.coeff_zero]
    have heq (t : ℂ) : q.eval t = q.eval 0 :=
      tendsto_nhds_unique (hp t) ((hp 0).congr fun n => Finset.sum_congr rfl fun j hj => by
        rw [hzero n j hj]
        simp)
    have hC : q = Polynomial.C (q.eval 0) := Polynomial.funext fun t => by simpa using heq t
    have hd := congrArg Polynomial.natDegree hC
    rw [Polynomial.natDegree_C] at hd
    simp [hd]
  have hRlim (j : ι) (hj : j ∈ S) (k : ℕ) : Tendsto (fun n => (R n j).coeff k) atTop (𝓝 0) := by
    simp_rw [R, fun n => line_coeff z (r n j) (hr n j hj) k]
    have he (α : Fin d →₀ ℕ) : Tendsto
        (fun n => if α.degree = k then (r n j).coeff α * ∏ i, z i ^ α i else 0) atTop (𝓝 0) := by
      split_ifs
      · simpa using (hlim j hj α).mul_const (∏ i, z i ^ α i)
      · exact tendsto_const_nhds
    simpa using tendsto_finsetSum (monos d m) (fun α _ => he α)
  let U : ℕ → Finset CP := fun n => S.image (R n)
  obtain ⟨ν, hν, hfreq⟩ := (Finset.range (S.card + 1)).frequently_exists.1
    (Eventually.of_forall (f := atTop) (p := fun n : ℕ => ∃ k ∈ Finset.range (S.card + 1), (U n).card = k)
      (fun n => ⟨(U n).card, Finset.mem_range.2 (Nat.lt_succ_of_le Finset.card_image_le), rfl⟩)).frequently
  obtain ⟨ψ, hψ, hcard⟩ := extraction_of_frequently_atTop hfreq
  let e (n : ℕ) : Fin ν ≃ U (ψ n) :=
    (Fintype.equivFinOfCardEq (by simpa using hcard n)).symm
  let P : ℕ → Fin ν → OnePoly := fun n i => uni.symm (e n i).val
  let a : ℕ → Fin ν → ℂ := fun n i => ∑ j ∈ S.filter (fun j => R (ψ n) j = (e n i).val), c (ψ n) j
  have hpre (n : ℕ) (i : Fin ν) : ∃ j ∈ S, R (ψ n) j = (e n i).val :=
    Finset.mem_image.1 (e n i).property
  have hP (n : ℕ) (i : Fin ν) : (P n i).totalDegree ≤ m := by
    obtain ⟨j, hj, he⟩ := hpre n i
    rw [← uni_degree]
    dsimp only [P]
    rw [AlgEquiv.apply_symm_apply, ← he]
    exact hR (ψ n) j hj
  have hP0 (n : ℕ) (i : Fin ν) : constantCoeff (P n i) = 0 := by
    obtain ⟨j, hj, he⟩ := hpre n i
    dsimp only [P]
    rw [constantCoeff_eq, uni, coeff_uniqueAlgEquiv_symm, Finsupp.zero_apply, ← he]
    exact hR0 (ψ n) j hj
  have hPi (n : ℕ) : Function.Injective (P n) := fun i j he =>
    (e n).injective (Subtype.ext (uni.symm.injective he))
  have hPl (i : Fin ν) (α : Fin 1 →₀ ℕ) :
      Tendsto (fun n => (P n i).coeff α) atTop (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    have hh := (S.eventually_all.2 fun j hj =>
      (Metric.tendsto_nhds.1 (hRlim j hj (α default))) ε hε)
    filter_upwards [hψ.tendsto_atTop.eventually hh] with n hn
    obtain ⟨j, hj, he⟩ := hpre n i
    dsimp only [P]
    rw [uni, coeff_uniqueAlgEquiv_symm, ← he]
    exact hn j hj
  have hmrg (n : ℕ) (t : ℂ) :
      expPolySum (a n) (fun i => uni (P n i)) t =
        ∑ j ∈ S, c (ψ n) j * Complex.exp ((R (ψ n) j).eval t) := by
    let g (v : CP) := (∑ j ∈ S.filter (fun j => R (ψ n) j = v), c (ψ n) j) *
      Complex.exp (v.eval t)
    simp only [expPolySum, P, AlgEquiv.apply_symm_apply]
    change ∑ i, g (e n i).val = _
    calc
      _ = ∑ v : U (ψ n), g v.val := Fintype.sum_equiv (e n) _ _ fun _ => rfl
      _ = ∑ v ∈ U (ψ n), g v := Finset.sum_attach _ _
      _ = _ := by
        rw [← Finset.sum_fiberwise_of_maps_to (t := U (ψ n))
          (g := R (ψ n)) (fun j hj => Finset.mem_image_of_mem _ hj) (fun j =>
            c (ψ n) j * Complex.exp ((R (ψ n) j).eval t))]
        apply Finset.sum_congr rfl
        intro v _
        dsimp only [g]
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j hj
        rw [(Finset.mem_filter.1 hj).2]
  have hbound := univariate_bound P a hP hP0 hPi hPl q
    (fun t => ((hp t).comp hψ.tendsto_atTop).congr fun n => (hmrg n t).symm) hm
  have hle : ν ≤ S.card := Nat.le_of_lt_succ (Finset.mem_range.1 hν)
  exact hbound.trans (Nat.mul_le_mul (Nat.sub_le_sub_right hle 1)
    (Nat.add_le_add_right (Nat.mul_le_mul_left (m - 1) hle) 2))

end

end GaussianLimits
