module

public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.Analysis.ODE.Gronwall
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Growth of the solutions of a linear system along paths in the plane
-/

@[expose] public section

open Set

namespace GaussianCount

/-- The functions `g 0, …, g (N - 1)` satisfy `g_i' = g_{i+1} + r_i g_i` at `x`, with `g_N = 0` and bounded `r_i`. -/
structure SysAt (N : ℕ) (r g : ℕ → ℂ → ℂ) (ρ S : ℝ) (x : ℂ) : Prop where
  deriv : ∀ i < N, HasDerivAt (g i) (g (i + 1) x + r i x * g i x) x
  last : g N x = 0
  bound : ∀ i < N, ‖r i x‖ ≤ S / ρ

/-- The vector of the functions `ρ ^ i * g i`. -/
noncomputable def vec (N : ℕ) (g : ℕ → ℂ → ℂ) (ρ : ℝ) (x : ℂ) : Fin N → ℂ := fun i => (ρ : ℂ) ^ (i : ℕ) * g i x

variable {N : ℕ} {r g : ℕ → ℂ → ℂ} {ρ S : ℝ}

lemma vec_path (hρ : 0 < ρ) (hS : 0 ≤ S) {l : ℝ} (hl : 0 ≤ l) {γ γ' : ℝ → ℂ}
    (hγ : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivAt γ (γ' s) s) (hγ' : ∀ s ∈ Icc (0 : ℝ) 1, ‖γ' s‖ ≤ l * ρ)
    (h : ∀ s ∈ Icc (0 : ℝ) 1, SysAt N r g ρ S (γ s)) :
    ‖vec N g ρ (γ 1)‖ ≤ Real.exp (l * (1 + S)) * ‖vec N g ρ (γ 0)‖ := by
  have hd : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivAt (fun s => vec N g ρ (γ s))
      (fun i : Fin N => (ρ : ℂ) ^ (i : ℕ) * (γ' s * (g (i + 1) (γ s) + r i (γ s) * g i (γ s)))) s := by
    intro s hs
    refine hasDerivAt_pi.2 fun i : Fin N => ?_
    have h1 := (((h s hs).deriv i i.2).scomp s (hγ s hs)).const_mul ((ρ : ℂ) ^ (i : ℕ))
    simpa only [vec, Function.comp_def, smul_eq_mul] using h1
  have hb : ∀ s ∈ Icc (0 : ℝ) 1, ∀ j ≤ N, ρ ^ j * ‖g j (γ s)‖ ≤ ‖vec N g ρ (γ s)‖ := by
    intro s hs j hj
    rcases hj.lt_or_eq with hj | rfl
    · have := norm_le_pi_norm (vec N g ρ (γ s)) ⟨j, hj⟩
      rwa [vec, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ.le] at this
    · rw [(h s hs).last, norm_zero, mul_zero]
      exact norm_nonneg _
  have key := norm_le_gronwallBound_of_norm_deriv_right_le (f := fun s => vec N g ρ (γ s))
    (f' := fun s (i : Fin N) => (ρ : ℂ) ^ (i : ℕ) * (γ' s * (g (i + 1) (γ s) + r i (γ s) * g i (γ s))))
    (δ := ‖vec N g ρ (γ 0)‖) (K := l * (1 + S)) (ε := 0) (a := 0) (b := 1)
    (fun s hs => (hd s hs).continuousAt.continuousWithinAt)
    (fun s hs => (hd s ⟨hs.1, hs.2.le⟩).hasDerivWithinAt) le_rfl ?_ 1 ⟨zero_le_one, le_rfl⟩
  · rw [gronwallBound_ε0, sub_zero, mul_one, mul_comm] at key
    exact key
  · intro s hs
    have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
    rw [add_zero, pi_norm_le_iff_of_nonneg (by positivity)]
    intro i
    have h1 := hb s hs' (i + 1) i.2
    have h2 := hb s hs' i i.2.le
    rw [norm_mul, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ.le]
    have h3 : ‖g (i + 1) (γ s) + r i (γ s) * g i (γ s)‖ ≤ ‖g (i + 1) (γ s)‖ + S / ρ * ‖g i (γ s)‖ := by
      refine (norm_add_le _ _).trans (add_le_add le_rfl ?_)
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_right ((h s hs').bound i i.2) (norm_nonneg _)
    calc ρ ^ (i : ℕ) * (‖γ' s‖ * ‖g (i + 1) (γ s) + r i (γ s) * g i (γ s)‖)
        ≤ ρ ^ (i : ℕ) * (l * ρ * (‖g (i + 1) (γ s)‖ + S / ρ * ‖g i (γ s)‖)) := by
          refine mul_le_mul_of_nonneg_left (mul_le_mul (hγ' s hs') h3 (norm_nonneg _) (by positivity)) (by positivity)
      _ = l * (ρ ^ ((i : ℕ) + 1) * ‖g (i + 1) (γ s)‖ + S * (ρ ^ (i : ℕ) * ‖g i (γ s)‖)) := by
          field_simp
          ring
      _ ≤ l * (‖vec N g ρ (γ s)‖ + S * ‖vec N g ρ (γ s)‖) := by gcongr
      _ = l * (1 + S) * ‖vec N g ρ (γ s)‖ := by ring

/-- Along an arc of a circle of radius at most `6ρ`. -/
lemma vec_arc (hρ : 0 < ρ) (hS : 0 ≤ S) {R : ℝ} (hR0 : 0 < R) (hR : R ≤ 6 * ρ) {x x' : ℂ} (hx : ‖x‖ = R) (hx' : ‖x'‖ = R)
    (h : ∀ y : ℂ, ‖y‖ = R → SysAt N r g ρ S y) :
    ‖vec N g ρ x'‖ ≤ Real.exp (24 * (1 + S)) * ‖vec N g ρ x‖ := by
  have hx0 : x ≠ 0 := norm_ne_zero_iff.1 (hx ▸ hR0.ne')
  set θ : ℝ := Complex.arg (x' / x) with hθ
  have hθπ : |θ| ≤ 4 := (Complex.abs_arg_le_pi _).trans (by linarith [Real.pi_lt_four])
  have he : x * Complex.exp (θ * Complex.I) = x' := by
    have h1 := Complex.norm_mul_exp_arg_mul_I (x' / x)
    rw [norm_div, hx, hx', div_self hR0.ne', Complex.ofReal_one, one_mul] at h1
    rw [hθ, h1, mul_div_cancel₀ _ hx0]
  have hn : ∀ s : ℝ, ‖x * Complex.exp ((s * θ : ℝ) * Complex.I)‖ = R := fun s => by
    rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, hx]
  have hd : ∀ s : ℝ, HasDerivAt (fun s : ℝ => x * Complex.exp ((s * θ : ℝ) * Complex.I))
      (x * (Complex.exp ((s * θ : ℝ) * Complex.I) * (θ * Complex.I))) s := by
    intro s
    have h1 : HasDerivAt (fun s : ℝ => ((s * θ : ℝ) : ℂ) * Complex.I) (θ * Complex.I) s := by
      have h2 := ((hasDerivAt_id s).mul_const θ).ofReal_comp.mul_const Complex.I
      simpa using h2
    exact (h1.cexp).const_mul x
  have key := vec_path (N := N) (r := r) (g := g) hρ hS (l := 24) (by norm_num) (fun s _ => hd s) (fun s _ => ?_)
    (fun s _ => h _ (hn s))
  · simpa [he] using key
  · rw [← mul_assoc, norm_mul, hn, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
    nlinarith [abs_nonneg θ]

/-- Along a segment of a ray that starts at the origin. -/
lemma vec_ray (hρ : 0 < ρ) (hS : 0 ≤ S) {t : ℝ} (h1 : ρ ≤ t) (h2 : t ≤ 6 * ρ) {u : ℂ} (hu : ‖u‖ = 1)
    (h : ∀ a : ℝ, ρ ≤ a → a ≤ t → SysAt N r g ρ S (a * u)) :
    ‖vec N g ρ (t * u)‖ ≤ Real.exp (5 * (1 + S)) * ‖vec N g ρ (ρ * u)‖ := by
  have hd : ∀ s : ℝ, HasDerivAt (fun s : ℝ => ((ρ + s * (t - ρ) : ℝ) : ℂ) * u) (((t - ρ : ℝ) : ℂ) * u) s := by
    intro s
    have h3 := (((hasDerivAt_id s).mul_const (t - ρ)).const_add ρ).ofReal_comp.mul_const u
    simpa using h3
  have key := vec_path (N := N) (r := r) (g := g) hρ hS (l := 5) (by norm_num) (fun s _ => hd s) (fun s _ => ?_)
    (fun s hs => h _ (by nlinarith [hs.1]) (by nlinarith [hs.2]))
  · simpa using key
  · rw [norm_mul, hu, mul_one, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
    linarith

lemma radial_sep {u v : ℂ} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) {a b : ℝ} (hρ : 0 ≤ ρ) (ha : ρ ≤ a) (hb : ρ ≤ b) :
    ρ * ‖u - v‖ ≤ ‖(a : ℂ) * u - b * v‖ := by
  refine le_of_sq_le_sq ?_ (norm_nonneg _)
  have hu' : u.re * u.re + u.im * u.im = 1 := by rw [← Complex.normSq_apply, ← Complex.sq_norm, hu, one_pow]
  have hv' : v.re * v.re + v.im * v.im = 1 := by rw [← Complex.normSq_apply, ← Complex.sq_norm, hv, one_pow]
  rw [mul_pow, Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, add_zero]
  set p := u.re * v.re + u.im * v.im with hp
  have hp1 : p ≤ 1 := by nlinarith [sq_nonneg (u.re - v.re), sq_nonneg (u.im - v.im)]
  have e1 : (u.re - v.re) * (u.re - v.re) + (u.im - v.im) * (u.im - v.im) = 2 - 2 * p := by
    rw [hp]; linear_combination hu' + hv'
  have e2 : (a * u.re - b * v.re) * (a * u.re - b * v.re) + (a * u.im - b * v.im) * (a * u.im - b * v.im)
      = a ^ 2 + b ^ 2 - 2 * (a * b) * p := by
    rw [hp]; linear_combination a ^ 2 * hu' + b ^ 2 * hv'
  rw [e1, e2]
  have hab : ρ ^ 2 ≤ a * b := by nlinarith
  nlinarith [sq_nonneg (a - b), mul_nonneg (sub_nonneg.2 hab) (sub_nonneg.2 hp1)]

/-- There is a ray that keeps a distance from finitely many points. -/
lemma exists_direction (Z : Finset ℂ) (hρ : 0 < ρ) :
    ∃ u : ℂ, ‖u‖ = 1 ∧ ∀ z ∈ Z, ∀ a : ℝ, ρ ≤ a → ρ / (4 * (Z.card + 1)) ≤ ‖(a : ℂ) * u - z‖ := by
  by_contra hcon
  push Not at hcon
  set M : ℕ := Z.card + 1 with hM
  have hM0 : (0 : ℝ) < M := by positivity
  set e : ℕ → ℂ := fun j => Complex.exp (((j / M : ℝ) : ℂ) * Complex.I) with he
  have hen : ∀ j, ‖e j‖ = 1 := fun j => Complex.norm_exp_ofReal_mul_I _
  choose z hz a ha hza using fun j => hcon (e j) (hen j)
  obtain ⟨i, hi, j, hj, hij, hzz⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to (s := Finset.range M) (t := Z)
    (by rw [Finset.card_range]; omega) (f := z) (fun j _ => hz j)
  wlog hlt : i < j generalizing i j
  · exact this j hj i hi hij.symm hzz.symm (lt_of_le_of_ne (not_lt.1 hlt) hij.symm)
  have h1 : ρ * ‖e j - e i‖ < ρ / (2 * M) := by
    calc ρ * ‖e j - e i‖ ≤ ‖(a j : ℂ) * e j - a i * e i‖ := radial_sep (hen j) (hen i) hρ.le (ha j) (ha i)
      _ = ‖((a j : ℂ) * e j - z j) - (a i * e i - z i)‖ := by rw [hzz]; congr 1; ring
      _ ≤ ‖(a j : ℂ) * e j - z j‖ + ‖(a i : ℂ) * e i - z i‖ := norm_sub_le _ _
      _ < ρ / (4 * M) + ρ / (4 * M) := by
          have h2 := hza j
          have h3 := hza i
          rw [hM]
          push_cast
          exact add_lt_add h2 h3
      _ = ρ / (2 * M) := by field_simp; norm_num
  have h2 : ‖e j - e i‖ < 1 / (2 * M) := by
    rw [div_eq_mul_one_div] at h1
    exact lt_of_mul_lt_mul_left h1 hρ.le
  set y : ℝ := (j - i : ℝ) / M with hy
  have hji : (1 : ℝ) ≤ j - i := by
    have : (i : ℝ) + 1 ≤ j := by exact_mod_cast hlt
    linarith
  have hy1 : 1 / M ≤ y := div_le_div_of_nonneg_right hji hM0.le
  have hy2 : y ≤ 1 := by
    rw [hy, div_le_one hM0]
    have : (j : ℝ) < M := by exact_mod_cast Finset.mem_range.1 hj
    linarith [Nat.cast_nonneg (α := ℝ) i]
  have hy0 : 0 ≤ y := le_trans (by positivity) hy1
  have h3 : ‖e j - e i‖ = 2 * Real.sin (y / 2) := by
    have h4 : e j - e i = e i * (Complex.exp (Complex.I * y) - 1) := by
      rw [mul_sub, mul_one, he]
      simp only
      rw [← Complex.exp_add]
      congr 2
      rw [hy]
      push_cast
      ring
    rw [h4, norm_mul, hen, one_mul, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_of_nonneg]
    have := Real.sin_nonneg_of_nonneg_of_le_pi (x := y / 2) (by linarith) (by linarith [Real.pi_gt_three])
    linarith
  have h5 := Real.mul_le_sin (x := y / 2) (by linarith) (by linarith [Real.pi_gt_three])
  have h6 : (1 : ℝ) / 2 ≤ 2 / Real.pi := by
    rw [div_le_div_iff₀ (by norm_num) Real.pi_pos]
    linarith [Real.pi_lt_four]
  have h7 : 1 / 2 * (y / 2) ≤ 2 / Real.pi * (y / 2) := mul_le_mul_of_nonneg_right h6 (by linarith)
  have h8 : 1 / (2 * M : ℝ) = 1 / M / 2 := by field_simp
  rw [h3, h8] at h2
  linarith

end GaussianCount
