module

public import GaussianCount.Propagate
public import GaussianCount.Statement
public import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# From the approximation of the function to the slow terms
-/

@[expose] public section

open Polynomial Set Metric MeasureTheory

namespace GaussianCount

/-- The approximant is close to a function wherever the approximated function is close to it. -/
lemma integral_norm_sub_le {f : ℝ → ℂ} {G g : ℂ → ℂ} (hG : Continuous G) (hg : Continuous g) {δ ε B α β : ℝ}
    (hf : IntegrableOn f (Ioo (-δ) δ)) (hε : ∫ x in Ioo (-δ) δ, ‖f x - G x‖ ≤ ε) (hαβ : α ≤ β) (hα : -δ < α) (hβ : β < δ)
    (hB : ∀ᵐ x : ℝ, x ∈ Ioc α β → ‖f x - g x‖ ≤ B) : ∫ x in α..β, ‖G x - g x‖ ≤ ε + (β - α) * B := by
  have hsub : Ioc α β ⊆ Ioo (-δ) δ := fun x hx => ⟨hα.trans hx.1, hx.2.trans_lt hβ⟩
  have hGc : Continuous fun x : ℝ => G x := hG.comp Complex.continuous_ofReal
  have hgc : Continuous fun x : ℝ => g x := hg.comp Complex.continuous_ofReal
  have hi : IntegrableOn (fun x : ℝ => ‖f x - G x‖) (Ioo (-δ) δ) :=
    (hf.sub (hGc.integrableOn_Icc.mono_set Ioo_subset_Icc_self)).norm
  have hconst : IntegrableOn (fun _ : ℝ => B) (Ioc α β) := integrableOn_const (by simp)
  rw [intervalIntegral.integral_of_le hαβ]
  calc ∫ x in Ioc α β, ‖G x - g x‖ ≤ ∫ x in Ioc α β, (‖f x - G x‖ + B) := by
        refine integral_mono_ae (hGc.sub hgc).norm.integrableOn_Ioc ((hi.mono_set hsub).add hconst) ?_
        filter_upwards [(ae_restrict_iff' measurableSet_Ioc).2 hB] with x hx
        calc ‖G x - g x‖ = ‖(f x - g x) - (f x - G x)‖ := by congr 1; ring
          _ ≤ ‖f x - g x‖ + ‖f x - G x‖ := norm_sub_le _ _
          _ ≤ _ := by linarith
    _ = (∫ x in Ioc α β, ‖f x - G x‖) + (β - α) * B := by
        rw [integral_add (hi.mono_set hsub) hconst, setIntegral_const, Real.volume_real_Ioc_of_le hαβ, smul_eq_mul]
    _ ≤ _ := add_le_add ((setIntegral_mono_set hi (Filter.Eventually.of_forall fun _ => norm_nonneg _)
        hsub.eventuallyLE).trans hε) le_rfl

namespace Win

variable {W : Win}

lemma isSlow_of (q : ℂ[X]) (hq : q.natDegree ≤ W.s) (e : ℂ × ℂ → ℂ) :
    W.IsSlow fun x => q.eval x + ∑ j ∈ W.slow, e j * Complex.exp ((quadPoly j).eval x) := by
  have hd1 : Differentiable ℂ fun x => ∑ b ∈ Finset.range (W.s + 1), q.coeff b * (Code.term (.inr b)).fn x :=
    Differentiable.fun_sum fun b _ => ((Polynomial.differentiable _).mul
      (Complex.differentiable_exp.comp (Polynomial.differentiable _))).const_mul _
  have hd2 : Differentiable ℂ fun x => ∑ j ∈ W.slow, e j * (Code.term (.inl j)).fn x :=
    Differentiable.fun_sum fun b _ => ((Polynomial.differentiable _).mul
      (Complex.differentiable_exp.comp (Polynomial.differentiable _))).const_mul _
  have heq : (fun x => q.eval x + ∑ j ∈ W.slow, e j * Complex.exp ((quadPoly j).eval x))
      = fun x => 1 * (∑ b ∈ Finset.range (W.s + 1), q.coeff b * (Code.term (.inr b)).fn x)
        + 1 * ∑ j ∈ W.slow, e j * (Code.term (.inl j)).fn x := by
    ext x
    rw [one_mul, one_mul, eval_eq_sum_range' (Nat.lt_succ_of_le hq)]
    simp [Code.term, Term.fn]
  rw [heq]
  refine ⟨(hd1.const_mul 1).add (hd2.const_mul 1), fun x hx => ?_⟩
  rw [op_linear (fun y _ => hd1.analyticAt y) (fun y _ => hd2.analyticAt y) 1 1 hx,
    op_sum_fn_eq_zero _ _ (fun b => Code.term (.inr b)) (fun b hb => W.exists_seq_cI
      (Or.inl ⟨b, Nat.le_of_lt_succ (Finset.mem_range.1 hb), rfl⟩)) hx,
    op_sum_fn_eq_zero _ _ (fun j => Code.term (.inl j)) (fun j hj => W.exists_seq_cI (Or.inr ⟨j, hj, rfl⟩)) hx]
  simp

/-- The slow terms and the monomials in the difference between the approximant and `p + a x ^ s`. -/
noncomputable def slowPart (W : Win) (p : ℂ[X]) (a c₀ : ℂ) (c : ℂ × ℂ → ℂ) (x : ℂ) : ℂ :=
  (C c₀ - p - C a * X ^ W.s).eval x + ∑ j ∈ W.slow, c j * Complex.exp ((quadPoly j).eval x)

lemma isSlow_slowPart {p : ℂ[X]} (hp : p.degree < W.s) (a c₀ : ℂ) (c : ℂ × ℂ → ℂ) : W.IsSlow (slowPart W p a c₀ c) := by
  refine isSlow_of _ ?_ c
  have h1 : (C c₀ : ℂ[X]).natDegree ≤ W.s := by simp
  have h2 : p.natDegree ≤ W.s := natDegree_le_of_degree_le hp.le
  have h3 : (C a * X ^ W.s : ℂ[X]).natDegree ≤ W.s := natDegree_C_mul_X_pow_le a W.s
  exact (natDegree_sub_le_of_le (natDegree_sub_le_of_le h1 h2) h3).trans (by simp)

lemma slowPart_eq (p : ℂ[X]) (a c₀ : ℂ) (c : ℂ × ℂ → ℂ) (x : ℂ) :
    slowPart W p a c₀ c x = c₀ - p.eval x - a * x ^ W.s + ∑ j ∈ W.slow, c j * Complex.exp ((quadPoly j).eval x) := by
  simp [slowPart]

lemma sum_S_eq (g : ℂ × ℂ → ℂ) : ∑ j ∈ W.S, g j = ∑ j ∈ W.act, g j + (∑ j ∈ W.fast, g j + ∑ j ∈ W.slow, g j) := by
  rw [← W.union_eq, Finset.sum_union (Finset.disjoint_union_right.2 ⟨W.disjoint_act_fast, W.disjoint_act_slow⟩),
    Finset.sum_union W.disjoint_fast_slow]

/-- The operator of the list (II) does not see the difference between the function and its slow part. -/
lemma op_sub_eq {p : ℂ[X]} (hp : p.degree < W.s) (a c₀ : ℂ) (c : ℂ × ℂ → ℂ) {x : ℂ} (hx : x ∈ good (seq W.cII) (W.n + W.m)) :
    op (seq W.cII) (W.n + W.m)
        (fun y => c₀ + ∑ j ∈ W.S, c j * Complex.exp ((quadPoly j).eval y) - (p.eval y + a * y ^ W.s)) x
      = op (seq W.cII) (W.n + W.m) (slowPart W p a c₀ c) x := by
  have hd : ∀ T : Finset (ℂ × ℂ), Differentiable ℂ fun x => ∑ j ∈ T, c j * (Code.term (.inl j)).fn x := fun T =>
    Differentiable.fun_sum fun b _ => ((Polynomial.differentiable _).mul
      (Complex.differentiable_exp.comp (Polynomial.differentiable _))).const_mul _
  have hu := (isSlow_slowPart hp a c₀ c (W := W)).differentiable
  have heq : (fun y => c₀ + ∑ j ∈ W.S, c j * Complex.exp ((quadPoly j).eval y) - (p.eval y + a * y ^ W.s))
      = fun y => 1 * (1 * slowPart W p a c₀ c y + 1 * ∑ j ∈ W.act, c j * (Code.term (.inl j)).fn y)
        + 1 * ∑ j ∈ W.fast, c j * (Code.term (.inl j)).fn y := by
    ext y
    rw [slowPart_eq, sum_S_eq]
    simp only [Code.term, Term.fn, eval_one, one_mul]
    ring
  have hsum : Differentiable ℂ fun y => 1 * slowPart W p a c₀ c y + 1 * ∑ j ∈ W.act, c j * (Code.term (.inl j)).fn y :=
    (hu.const_mul 1).add ((hd W.act).const_mul 1)
  rw [heq, op_linear (fun y _ => hsum.analyticAt y)
      (fun y _ => (hd W.fast).analyticAt y) 1 1 hx,
    op_linear (fun y _ => hu.analyticAt y) (fun y _ => (hd W.act).analyticAt y) 1 1 hx,
    op_sum_fn_eq_zero _ _ (fun j => Code.term (.inl j)) (fun j hj => W.exists_seq_cII (Or.inl hj)) hx,
    op_sum_fn_eq_zero _ _ (fun j => Code.term (.inl j)) (fun j hj => W.exists_seq_cII (Or.inr hj)) hx]
  simp

/-- On the side of the jump that belongs to the coefficient `a`, the function `v` is small. -/
theorem small_side {f : ℝ → ℂ} {p : ℂ[X]} {a c₀ : ℂ} {c : ℂ × ℂ → ℂ} {γ δ C₀ ε σ T₀ T₁ R : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1)
    (hσ : σ = 1 ∨ σ = -1) (hC₀ : 0 ≤ C₀) (hp : p.degree < W.s)
    (hjump : ∀ᵐ x : ℝ, 0 < σ * x → σ * x < δ →
      ‖f x - p.eval (x : ℂ) - a * (x : ℂ) ^ W.s‖ ≤ C₀ * |x| ^ ((W.s : ℝ) + γ))
    (hf : IntegrableOn f (Ioo (-δ) δ))
    (hint : ∫ x in Ioo (-δ) δ, ‖f x - (c₀ + ∑ j ∈ W.S, c j * Complex.exp ((quadPoly j).eval (x : ℂ)))‖ ≤ ε)
    (hT₀ : 0 < T₀) (hεT : ε ≤ T₀ ^ (2 * W.s + 2)) (hT₁ : T₁ ≤ 1) (hTδ : 2 * T₁ ≤ δ) (hlo : W.K ^ 103 * W.lo ≤ T₀)
    (hR : W.K ^ 38 ≤ R) (hTR : T₁ ≤ R * W.lo) {Ψ : ℂ → ℂ}
    (hΨP : ∀ x ∈ good (seq W.cII) W.n, Ψ x = W.P.eval x * op (seq W.cII) W.n (slowPart W p a c₀ c) x) {X : Finset ℂ}
    (hlog : ∀ (t : ℝ) (y : ℂ), 0 < t → t ≤ T₁ → ‖y‖ ≤ 3 / 2 * T₁ → (∀ z ∈ X, W.w / 2 * t ≤ ‖y - z‖) →
      ‖deriv Ψ y‖ ≤ 80 * W.K ^ 62 / t * ‖Ψ y‖) {t : ℝ} (ht0 : T₀ ≤ t) (ht1 : t ≤ T₁) (hZ : Regular W.Z (W.c / 2) t)
    (hX : Regular X (W.w / 2) t) :
    ‖op (seq W.cII) W.n (slowPart W p a c₀ c) ((σ * t : ℝ) : ℂ)‖ * t ^ W.n
      ≤ t ^ W.s * (W.K ^ 81 * (8 * R ^ 2) ^ W.n * (1 + 2 ^ (W.s + 1) * C₀) * T₁ ^ γ) := by
  have hK := W.K_pos
  have ht : 0 < t := hT₀.trans_le ht0
  have hx₀ : |σ * t| = t := by rcases hσ with rfl | rfl <;> simp [abs_of_pos ht]
  set G : ℂ → ℂ := fun y => c₀ + ∑ j ∈ W.S, c j * Complex.exp ((quadPoly j).eval y) with hG
  set g : ℂ → ℂ := fun y => p.eval y + a * y ^ W.s with hg
  have hGd : Differentiable ℂ G := (Differentiable.fun_sum (u := W.S) fun j _ =>
    (Complex.differentiable_exp.comp (Polynomial.differentiable (quadPoly j))).const_mul (c j)).const_add c₀
  have hgd : Differentiable ℂ g := p.differentiable.add ((differentiable_pow W.s).const_mul a)
  have hmain := norm_op_le_integral (isSlow_slowPart hp a c₀ c (W := W)) (w := fun y => G y - g y) (hGd.sub hgd)
    (fun x hx => op_sub_eq hp a c₀ c hx) hΨP ht hx₀ (hlo.trans ht0) hR (ht1.trans hTR) hZ (fun y hy => by
      refine hlog t y ht ht1 ?_ fun z hz => hX.dist_le hy hz
      have h1 := (abs_le.1 hy).2
      nlinarith [W.w_le_half])
  set ρ : ℝ := t / W.K ^ 74 with hρ
  have hρ0 : 0 < ρ := by positivity
  have hρt : 2 * ρ ≤ t := by
    have h1 := num_mul_pow_le W.two_le_K (a := 2) 1 (by norm_num) (p := 0) (q := 74) (by norm_num)
    rw [pow_zero, mul_one] at h1
    rw [hρ, ← mul_div_assoc, div_le_iff₀ (by positivity), mul_comm 2 t]
    exact mul_le_mul_of_nonneg_left h1 ht.le
  have hσt : -t ≤ σ * t ∧ σ * t ≤ t := abs_le.1 hx₀.le
  have hI : ∫ x in (σ * t - ρ)..(σ * t + ρ), ‖G x - g x‖ ≤ ε + (σ * t + ρ - (σ * t - ρ)) * (C₀ * (2 * t) ^ ((W.s : ℝ) + γ)) := by
    refine integral_norm_sub_le hGd.continuous hgd.continuous hf hint (by linarith) (by linarith [hσt.1]) (by linarith [hσt.2]) ?_
    filter_upwards [hjump] with x hx hxI
    have h1 : 0 < σ * x ∧ σ * x < δ ∧ |x| ≤ 2 * t := by
      rcases hσ with rfl | rfl
      · have := hxI.1; have := hxI.2
        exact ⟨by linarith, by linarith, abs_le.2 ⟨by linarith, by linarith⟩⟩
      · have := hxI.1; have := hxI.2
        exact ⟨by linarith, by linarith, abs_le.2 ⟨by linarith, by linarith⟩⟩
    calc ‖f x - g x‖ = ‖f x - p.eval (x : ℂ) - a * (x : ℂ) ^ W.s‖ := by rw [hg]; congr 1; ring
      _ ≤ C₀ * |x| ^ ((W.s : ℝ) + γ) := hx h1.1 h1.2.1
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (abs_nonneg _) h1.2.2 (by positivity)) hC₀
  have hpow : (2 * t) ^ ((W.s : ℝ) + γ) ≤ 2 ^ (W.s + 1) * (t ^ W.s * t ^ γ) := by
    rw [Real.rpow_add (by positivity), Real.rpow_natCast, mul_pow, Real.mul_rpow (by norm_num) ht.le]
    have h1 : (2 : ℝ) ^ γ ≤ 2 := by
      calc (2 : ℝ) ^ γ ≤ 2 ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hγ1
        _ = 2 := Real.rpow_one 2
    calc 2 ^ W.s * t ^ W.s * (2 ^ γ * t ^ γ) ≤ 2 ^ W.s * t ^ W.s * (2 * t ^ γ) := by gcongr
      _ = _ := by ring
  have hε : ε ≤ t ^ (W.s + 1) * t ^ γ := by
    have h1 : t ^ (W.s + 1) ≤ t ^ γ := by
      rw [← Real.rpow_natCast]
      refine Real.rpow_le_rpow_of_exponent_ge ht (ht1.trans hT₁) ?_
      push_cast
      linarith [Nat.cast_nonneg (α := ℝ) W.s]
    calc ε ≤ t ^ (2 * W.s + 2) := hεT.trans (pow_le_pow_left₀ hT₀.le ht0 _)
      _ = t ^ (W.s + 1) * t ^ (W.s + 1) := by rw [← pow_add]; congr 1; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h1 (by positivity)
  have hI2 : ∫ x in (σ * t - ρ)..(σ * t + ρ), ‖G x - g x‖ ≤ t ^ (W.s + 1) * ((1 + 2 ^ (W.s + 1) * C₀) * T₁ ^ γ) := by
    have h1 : t ^ γ ≤ T₁ ^ γ := Real.rpow_le_rpow ht.le ht1 hγ.le
    calc _ ≤ ε + (σ * t + ρ - (σ * t - ρ)) * (C₀ * (2 * t) ^ ((W.s : ℝ) + γ)) := hI
      _ = ε + 2 * ρ * (C₀ * (2 * t) ^ ((W.s : ℝ) + γ)) := by ring
      _ ≤ t ^ (W.s + 1) * t ^ γ + t * (C₀ * (2 ^ (W.s + 1) * (t ^ W.s * t ^ γ))) := by gcongr
      _ = t ^ (W.s + 1) * ((1 + 2 ^ (W.s + 1) * C₀) * t ^ γ) := by ring
      _ ≤ _ := by gcongr
  have hR0 : 0 ≤ R := (by positivity : 0 ≤ W.K ^ 38).trans hR
  refine le_of_mul_le_mul_right ?_ ht
  calc ‖op (seq W.cII) W.n (slowPart W p a c₀ c) ((σ * t : ℝ) : ℂ)‖ * t ^ W.n * t
      = ‖op (seq W.cII) W.n (slowPart W p a c₀ c) ((σ * t : ℝ) : ℂ)‖ * t ^ (W.n + 1) := by ring
    _ ≤ W.K ^ 81 * (8 * R ^ 2) ^ W.n * (t ^ (W.s + 1) * ((1 + 2 ^ (W.s + 1) * C₀) * T₁ ^ γ)) :=
      hmain.trans (mul_le_mul_of_nonneg_left hI2 (by positivity))
    _ = _ := by ring

end Win

end GaussianCount
