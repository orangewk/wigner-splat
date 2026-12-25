module

public import GaussianLimits.Closure

/-!
# Products of polynomials and Gaussians are limits of sums of Gaussians

This file contains the characterization of the functions that belong to the closure of the set of sums of `k` Gaussians
for some `k`.
-/

@[expose] public section

open MeasureTheory Filter Topology MvPolynomial Matrix
open scoped ContDiff SchwartzMap ENNReal

namespace GaussianLimits

variable {d : ℕ}

/-- The product of the polynomial `P` and the Gaussian with the exponent `½ xᵀ A x + bᵀ x`, as a Schwartz function on
`ℝ^d` with the maximum norm. -/
noncomputable def polyGaussianPi {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (P : MvPolynomial (Fin d) ℂ)
    (b : Fin d → ℂ) : 𝓢(Fin d → ℝ, ℂ) :=
  schwartzOfEntire (fun z => Complex.exp (eval z (quad A b)) * eval z P)
    ((contDiff_eval (quad A b)).cexp.mul (contDiff_eval P)) fun k l => by
      simpa only [mul_comm] using exists_strip_bound hA b P k l

/-- The same product as a Schwartz function on `ℝ^d` with the Euclidean norm. -/
noncomputable def polyGaussian {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (P : MvPolynomial (Fin d) ℂ)
    (b : Fin d → ℂ) : 𝓢(Rd d, ℂ) := toEuclidean d (polyGaussianPi hA P b)

lemma polyGaussian_apply {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (P : MvPolynomial (Fin d) ℂ)
    (b : Fin d → ℂ) (x : Rd d) : polyGaussian hA P b x = eval (toC x.ofLp) P * gaussian A b x.ofLp := by
  rw [polyGaussian, toEuclidean_apply, polyGaussianPi, schwartzOfEntire_apply, gaussian_eq, mul_comm]

lemma eval_quad_add_single (A : Matrix (Fin d) (Fin d) ℂ) (b : Fin d → ℂ) (i : Fin d) (h : ℂ) (z : Fin d → ℂ) :
    eval z (quad A (b + Pi.single i h)) = eval z (quad A b) + h * z i := by
  rw [eval_quad, eval_quad, add_dotProduct, single_dotProduct]
  ring

/-- Difference quotients with respect to `b` multiply a polynomial by a variable. -/
lemma tendsto_polyGaussian {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A) (P : MvPolynomial (Fin d) ℂ)
    (b : Fin d → ℂ) (i : Fin d) :
    Tendsto (fun n : ℕ => ((n : ℂ) + 1) • polyGaussian hA P (b + Pi.single i ((n : ℂ) + 1)⁻¹) +
      (-((n : ℂ) + 1)) • polyGaussian hA P b) atTop (𝓝 (polyGaussian hA (P * X i) b)) := by
  -- the entire functions `P(z) h⁻¹ (exp (h z_i) - 1)` with `h = 1 / (n + 1)`
  let G : ℕ → (Fin d → ℂ) → ℂ := fun n z =>
    eval z P * (((n : ℂ) + 1) * (Complex.exp (((n : ℂ) + 1)⁻¹ * z i) - 1))
  have hn0 : ∀ n : ℕ, (n : ℂ) + 1 ≠ 0 := fun n => Nat.cast_add_one_ne_zero n
  have hnorm : ∀ n : ℕ, ‖(n : ℂ) + 1‖ = (n : ℝ) + 1 := fun n => by
    rw [show (n : ℂ) + 1 = ((n + 1 : ℕ) : ℂ) by push_cast; rfl, Complex.norm_natCast]
    push_cast
    rfl
  obtain ⟨C, hC, hev⟩ := exists_norm_eval_le d P.totalDegree
  have hP0 := coeffNorm_nonneg P
  have hexp : TendstoExp 2 G fun z => eval z (P * X i) := by
    set K : ℝ := C * coeffNorm P + 1 with hK
    have hK1 : 1 ≤ K := by
      have := mul_nonneg hC hP0
      linarith
    refine ⟨P.totalDegree + 2, fun n => K * (1 / ((n : ℝ) + 1)), fun n => by positivity,
      by simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul K, fun n z => ?_⟩
    set a : ℝ := (n : ℝ) + 1 with ha
    have ha0 : 0 < a := by positivity
    set w : ℂ := ((n : ℂ) + 1)⁻¹ * z i with hw
    have hwn : ‖w‖ ≤ 1 / a * (1 + ‖z‖) := by
      rw [hw, norm_mul, norm_inv, hnorm, one_div]
      gcongr
      exact (norm_le_pi_norm z i).trans (by linarith)
    have h1 : G n z - eval z (P * X i) = eval z P * (((n : ℂ) + 1) * (Complex.exp w - 1 - w)) := by
      have h2 : z i = ((n : ℂ) + 1) * w := by rw [hw, mul_inv_cancel_left₀ (hn0 n)]
      simp only [G, map_mul, eval_X]
      rw [← hw, h2]
      ring
    have h2 : ‖Complex.exp w - 1 - w‖ ≤ ‖w‖ ^ 2 * Real.exp ‖w‖ := by
      have h3 := Complex.norm_exp_sub_sum_le_norm_mul_exp w 2
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, Nat.factorial_zero, Nat.cast_one,
        div_one, pow_one, Nat.factorial_one] at h3
      rwa [sub_sub]
    have h3 : 1 ≤ 1 + ‖z‖ := by linarith [norm_nonneg z]
    have h4 : 1 / a * (1 + ‖z‖) ≤ K * (1 / a) * (1 + ‖z‖) ^ 2 := by
      calc 1 / a * (1 + ‖z‖) = 1 * (1 / a) * (1 + ‖z‖) := by ring
        _ ≤ K * (1 / a) * (1 + ‖z‖) ^ 2 := by
          gcongr
          exact le_self_pow₀ h3 two_ne_zero
    rw [h1, norm_mul, norm_mul, hnorm]
    calc ‖eval z P‖ * (a * ‖Complex.exp w - 1 - w‖)
        ≤ (C * coeffNorm P * (1 + ‖z‖) ^ P.totalDegree) *
            (a * ((1 / a * (1 + ‖z‖)) ^ 2 * Real.exp (K * (1 / a) * (1 + ‖z‖) ^ 2))) := by
          gcongr
          · exact hev P le_rfl z
          · exact h2.trans (by gcongr; exact hwn.trans h4)
      _ = (C * coeffNorm P) * (1 / a) * (1 + ‖z‖) ^ (P.totalDegree + 2) *
            Real.exp (K * (1 / a) * (1 + ‖z‖) ^ 2) := by
          rw [pow_add]
          field_simp
      _ ≤ K * (1 / a) * (1 + ‖z‖) ^ (P.totalDegree + 2) * Real.exp (K * (1 / a) * (1 + ‖z‖) ^ 2) := by
          gcongr
          linarith
  have hGd : ∀ n, ContDiff ℂ ∞ (G n) := fun n =>
    (contDiff_eval P).mul (contDiff_const.mul (((contDiff_const.mul (contDiff_apply ℂ (fun _ : Fin d => ℂ) i)).cexp).sub contDiff_const))
  have hq : ContDiff ℂ ∞ fun z : Fin d → ℂ => Complex.exp (eval z (quad A b)) := (contDiff_eval (quad A b)).cexp
  have h1 : Tendsto (fun n : ℕ => ((n : ℂ) + 1) • polyGaussianPi hA P (b + Pi.single i ((n : ℂ) + 1)⁻¹) +
      (-((n : ℂ) + 1)) • polyGaussianPi hA P b) atTop (𝓝 (polyGaussianPi hA (P * X i) b)) := by
    refine tendsto_schwartz (G := fun n z => Complex.exp (eval z (quad A b)) * G n z)
      (G' := fun z => Complex.exp (eval z (quad A b)) * eval z (P * X i)) (fun n => hq.mul (hGd n))
      (hq.mul (contDiff_eval _)) (fun n x => ?_) (fun x => rfl) (exists_strip_tendsto hA b hexp)
    simp only [_root_.add_apply, _root_.smul_apply, polyGaussianPi, schwartzOfEntire_apply, smul_eq_mul, G,
      eval_quad_add_single, Complex.exp_add]
    ring
  simp only [polyGaussian, ← map_smul, ← map_add]
  exact ((toEuclidean d).continuous.tendsto _).comp h1

/-! ### The union of the closures of the sets `G_k` -/

lemma add_mem_gaussianSums {𝒜 : Set (Rd d → ℂ)} {k l : ℕ} {F F' : L2 d} (hF : F ∈ gaussianSums 𝒜 k)
    (hF' : F' ∈ gaussianSums 𝒜 l) : F + F' ∈ gaussianSums 𝒜 (k + l) := by
  obtain ⟨c, g, hg, h⟩ := hF
  obtain ⟨c', g', hg', h'⟩ := hF'
  refine ⟨Fin.append c c', Fin.append g g', fun j => ?_, ?_⟩
  · refine Fin.addCases (fun i => ?_) (fun i => ?_) j
    · rw [Fin.append_left]
      exact hg i
    · rw [Fin.append_right]
      exact hg' i
  · filter_upwards [Lp.coeFn_add F F', h, h'] with x hx h1 h2
    rw [hx, Pi.add_apply, h1, h2, Fin.sum_univ_add]
    simp only [Fin.append_left, Fin.append_right]

lemma smul_mem_gaussianSums {𝒜 : Set (Rd d → ℂ)} {k : ℕ} (a : ℂ) {F : L2 d} (hF : F ∈ gaussianSums 𝒜 k) :
    a • F ∈ gaussianSums 𝒜 k := by
  obtain ⟨c, g, hg, h⟩ := hF
  refine ⟨fun j => a * c j, g, hg, ?_⟩
  filter_upwards [Lp.coeFn_smul a F, h] with x hx h1
  rw [hx, Pi.smul_apply, h1, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => (mul_assoc _ _ _).symm

lemma add_mem_closure_gaussianSums {𝒜 : Set (Rd d → ℂ)} {k l : ℕ} {F F' : L2 d}
    (hF : F ∈ closure (gaussianSums 𝒜 k)) (hF' : F' ∈ closure (gaussianSums 𝒜 l)) :
    F + F' ∈ closure (gaussianSums 𝒜 (k + l)) :=
  map_mem_closure₂ continuous_add hF hF' fun _ h _ h' => add_mem_gaussianSums h h'

lemma smul_mem_closure_gaussianSums {𝒜 : Set (Rd d → ℂ)} {k : ℕ} (a : ℂ) {F : L2 d}
    (hF : F ∈ closure (gaussianSums 𝒜 k)) : a • F ∈ closure (gaussianSums 𝒜 k) :=
  map_mem_closure (continuous_const_smul a) hF fun _ h => smul_mem_gaussianSums a h

lemma zero_mem_gaussianSums_zero (𝒜 : Set (Rd d → ℂ)) : (0 : L2 d) ∈ gaussianSums 𝒜 0 := by
  refine ⟨fun j => j.elim0, fun j => j.elim0, fun j => j.elim0, ?_⟩
  filter_upwards [Lp.coeFn_zero ℂ 2 (volume : Measure (Rd d))] with x hx
  rw [hx]
  simp

/-- The product of a polynomial `P` and a Gaussian is in the closure of `G_k` for some `k` that depends only on `P`. -/
theorem exists_polyGaussian_mem_closure {A : Matrix (Fin d) (Fin d) ℂ} (hA : IsGaussianMatrix A)
    (P : MvPolynomial (Fin d) ℂ) :
    ∃ k, ∀ b, (polyGaussian hA P b).toLp 2 volume ∈ closure (gaussianSums (gaussians d) k) := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    refine ⟨1, fun b => subset_closure ⟨fun _ => a, fun _ x => gaussian A b x.ofLp, fun _ => ⟨A, b, hA, fun _ => rfl⟩, ?_⟩⟩
    filter_upwards [(polyGaussian hA (C a) b).coeFn_toLp 2 volume] with x hx
    rw [hx, polyGaussian_apply, eval_C, Fin.sum_univ_one]
  | add P Q hP hQ =>
    obtain ⟨k, hk⟩ := hP
    obtain ⟨l, hl⟩ := hQ
    refine ⟨k + l, fun b => ?_⟩
    have h1 : polyGaussian hA (P + Q) b = polyGaussian hA P b + polyGaussian hA Q b := by
      ext x
      rw [_root_.add_apply, polyGaussian_apply, polyGaussian_apply, polyGaussian_apply, map_add, add_mul]
    rw [h1]
    exact add_mem_closure_gaussianSums (hk b) (hl b)
  | mul_X P i hP =>
    obtain ⟨k, hk⟩ := hP
    refine ⟨k + k, fun b => ?_⟩
    have h1 := ((SchwartzMap.toLpCLM ℂ ℂ 2 (volume : Measure (Rd d))).continuous.tendsto _).comp
      (tendsto_polyGaussian hA P b i)
    refine isClosed_closure.mem_of_tendsto h1 (Eventually.of_forall fun n => ?_)
    simp only [Function.comp_apply, map_add, map_smul]
    exact add_mem_closure_gaussianSums (smul_mem_closure_gaussianSums _ (hk _)) (smul_mem_closure_gaussianSums _ (hk _))

/-- **Which functions belong to the closure of `G_k` for some `k`.**

Let `G_k` be the set of all sums of `k` multiples of Gaussians on `ℝ^d`.  A function `f ∈ L²(ℝ^d)` belongs to the closure of
`G_k` in `L²(ℝ^d)` for some `k` if and only if it is a finite sum of products of polynomials and Gaussians. -/
theorem mem_closure_gaussian_sums_iff {d : ℕ} (f : L2 d) :
    (∃ k, f ∈ closure (gaussianSums (gaussians d) k)) ↔
      ∃ (r : ℕ) (P : Fin r → MvPolynomial (Fin d) ℂ) (g : Fin r → Rd d → ℂ), (∀ i, g i ∈ gaussians d) ∧
        ∀ᵐ x : Rd d, f x = ∑ i, eval (toC x.ofLp) (P i) * g i x := by
  constructor
  · rintro ⟨k, hf⟩
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hf
    exact (limit_of_gaussianSums subset_rfl hu fun h => tendsto_const_nhds.inner hlim).1
  · rintro ⟨r, P, g, hg, hf⟩
    choose A b hA hgA using hg
    have h1 : f = ∑ i, (polyGaussian (hA i) (P i) (b i)).toLp 2 volume := by
      refine Lp.ext ?_
      have h2 : ∀ᵐ x : Rd d, ∀ i, (polyGaussian (hA i) (P i) (b i)).toLp 2 volume x = polyGaussian (hA i) (P i) (b i) x :=
        ae_all_iff.2 fun i => (polyGaussian (hA i) (P i) (b i)).coeFn_toLp 2 volume
      filter_upwards [hf, h2, Lp.coeFn_finsetSum (Finset.univ : Finset (Fin r))
        fun i => (polyGaussian (hA i) (P i) (b i)).toLp 2 (volume : Measure (Rd d))] with x h3 h4 h5
      rw [h3, h5, Finset.sum_apply]
      exact Finset.sum_congr rfl fun i _ => by rw [h4, polyGaussian_apply, hgA]
    choose k hk using fun i => exists_polyGaussian_mem_closure (hA i) (P i)
    have h2 : ∀ S : Finset (Fin r), ∃ l, ∑ i ∈ S, (polyGaussian (hA i) (P i) (b i)).toLp 2 volume ∈
        closure (gaussianSums (gaussians d) l) := by
      classical
      intro S
      induction S using Finset.induction_on with
      | empty => exact ⟨0, by rw [Finset.sum_empty]; exact subset_closure (zero_mem_gaussianSums_zero _)⟩
      | insert i S hi ih =>
        obtain ⟨l, hl⟩ := ih
        exact ⟨k i + l, by rw [Finset.sum_insert hi]; exact add_mem_closure_gaussianSums (hk i (b i)) hl⟩
    obtain ⟨l, hl⟩ := h2 Finset.univ
    exact ⟨l, h1 ▸ hl⟩

end GaussianLimits
