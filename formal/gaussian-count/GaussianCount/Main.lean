module

public import GaussianCount.Statement
public import GaussianCount.Window
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Algebra.Polynomial.Eval.Degree
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Combinatorics.Enumerative.DoubleCounting
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Theorem 1.1
-/

@[expose] public section

open MeasureTheory Polynomial Set
open scoped BigOperators

namespace GaussianCount

private lemma quadratic_normal_form {k : ℕ} (c : Fin k → ℂ) (q : Fin k → ℂ[X])
    (hq : ∀ j, (q j).natDegree ≤ 2) :
    ∃ (S : Finset (ℂ × ℂ)) (c₀ : ℂ) (c' : ℂ × ℂ → ℂ), 0 ∉ S ∧ S.card ≤ k ∧
      ∀ x : ℂ, ∑ j, c j * Complex.exp ((q j).eval x) =
        c₀ + ∑ j ∈ S, c' j * Complex.exp ((quadPoly j).eval x) := by
  classical
  let code : Fin k → ℂ × ℂ := fun j => ((q j).coeff 1, (q j).coeff 2)
  let S := (Finset.univ.image code).erase 0
  let w : Fin k → ℂ := fun j => c j * Complex.exp ((q j).coeff 0)
  let coeff : ℂ × ℂ → ℂ := fun i => ∑ j ∈ Finset.univ with code j = i, w j
  have hzero : 0 ∉ S := Finset.notMem_erase _ _
  have hcard : S.card ≤ k := by
    calc S.card ≤ (Finset.univ.image code).card := Finset.card_erase_le
      _ ≤ k := Finset.card_image_le.trans (by simp)
  have hmap : ∀ j ∈ (Finset.univ : Finset (Fin k)), code j ∈ insert 0 S := by
    intro j hj
    by_cases hz : code j = 0
    · simp [hz]
    · exact Finset.mem_insert_of_mem (Finset.mem_erase.mpr
        ⟨hz, Finset.mem_image_of_mem code hj⟩)
  refine ⟨S, coeff 0, coeff, hzero, hcard, fun x => ?_⟩
  calc
    _ = ∑ j, w j * Complex.exp ((quadPoly (code j)).eval x) := by
      apply Finset.sum_congr rfl
      intro j _
      have heval : (q j).eval x = (q j).coeff 0 + (quadPoly (code j)).eval x := by
        rw [Polynomial.eval_eq_sum_range' (n := 3) (Nat.lt_succ_of_le (hq j)),
          eval_quadPoly]
        simp [Finset.sum_range_succ, code, pow_one]
        ring
      rw [heval, Complex.exp_add, ← mul_assoc]
    _ = ∑ i ∈ insert 0 S, coeff i * Complex.exp ((quadPoly i).eval x) := by
      symm
      rw [← Finset.sum_fiberwise_of_maps_to hmap
        (fun j => w j * Complex.exp ((quadPoly (code j)).eval x))]
      apply Finset.sum_congr rfl
      intro i _
      simp only [coeff, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j hj
      rw [(Finset.mem_filter.mp hj).2]
    _ = _ := by rw [Finset.sum_insert hzero]; simp [eval_quadPoly]

private noncomputable def radius (κ : ℝ) (b : ℕ) (t : ℝ) (i : ℕ) : ℝ :=
  κ ^ (b * i) * t

private lemma active_sum_le {κ t : ℝ} (hκ : 2 ≤ κ) (ht : 0 < t)
    {a b : ℕ} (hab : a + 3 ≤ b) (S : Finset (ℂ × ℂ)) (I : ℕ) :
    (∑ i ∈ Finset.range I,
      (active S (radius κ b t i / κ ^ a) (5 * (κ ^ b * radius κ b t i))).card)
      ≤ 3 * S.card := by
  classical
  have hκ₀ : 0 < κ := by linarith
  have hκ₁ : 1 ≤ κ := by linarith
  let r (i : ℕ) (j : ℂ × ℂ) :=
    lam j (radius κ b t i / κ ^ a) ≤ 1 ∧ 1 ≤ lam j (5 * (κ ^ b * radius κ b t i))
  change (∑ i ∈ Finset.range I, (S.bipartiteAbove r i).card) ≤ _
  rw [Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow]
  -- Active indices for a fixed term fit in three consecutive windows.
  have hsep {i i' : ℕ} {j : ℂ × ℂ} (hi : r i j) (hi' : r i' j) : i' < i + 3 := by
    by_contra! h
    have he : b * i + b + a + 3 ≤ b * i' := by
      have hm := Nat.mul_le_mul_left b h
      rw [Nat.mul_add] at hm
      omega
    let lo := radius κ b t i' / κ ^ a
    let hiRad := 5 * (κ ^ b * radius κ b t i)
    have hhi : 0 < hiRad := by dsimp [hiRad, radius]; positivity
    have hgap : hiRad < lo := by
      apply (lt_div_iff₀ (pow_pos hκ₀ a)).2
      calc
        hiRad * κ ^ a = κ ^ (b * i + b + a) * t * 5 := by
          simp only [hiRad, radius, pow_add]
          ring
        _ < κ ^ (b * i + b + a) * t * κ ^ 3 := by
          apply mul_lt_mul_of_pos_left _ (by positivity)
          have hp : (2 : ℝ) ^ 3 ≤ κ ^ 3 := pow_le_pow_left₀ (by norm_num) hκ 3
          norm_num at hp
          linarith
        _ = κ ^ (b * i + b + a + 3) * t := by rw [pow_add]; ring
        _ ≤ radius κ b t i' :=
          mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hκ₁ he) ht.le
    have hratio : 1 < lo / hiRad := (lt_div_iff₀ hhi).2 (by simpa using hgap)
    have hscale := mul_lam_le j (le_of_lt hratio) (h := hiRad)
    rw [div_mul_cancel₀ _ hhi.ne'] at hscale
    have hmul : lo / hiRad ≤ (lo / hiRad) * lam j hiRad := by
      simpa only [mul_one] using mul_le_mul_of_nonneg_left hi.2 (by linarith)
    exact (not_lt_of_ge (hmul.trans (hscale.trans hi'.1))) hratio
  calc
    _ ≤ ∑ j ∈ S, 3 := by
      apply Finset.sum_le_sum
      intro j _
      let J := (Finset.range I).bipartiteBelow r j
      change J.card ≤ 3
      have hmem (i : ℕ) (hi : i ∈ J) : r i j := by
        have h : i ∈ (Finset.range I).filter (fun l => r l j) := hi
        exact (Finset.mem_filter.mp h).2
      rcases J.eq_empty_or_nonempty with hJ | hJ
      · simp [hJ]
      · let m := J.min' hJ
        have hm : m ∈ J := J.min'_mem hJ
        have hsub : J ⊆ Finset.Ico m (m + 3) := by
          intro i hi
          exact Finset.mem_Ico.mpr ⟨J.min'_le i hi, hsep (hmem m hm) (hmem i hi)⟩
        exact (Finset.card_le_card hsub).trans (by simp)
    _ = _ := by simp [Nat.mul_comm]

private lemma window_count_bound {x b A : ℝ} {k I : ℕ} (hx : 0 ≤ x) (hb : 0 < b)
    (hA : 0 < A) (hI : x / (2 * b) ≤ (I : ℝ)) (n : ℕ → ℕ)
    (hn : ∀ i ∈ Finset.range I, x / A ≤ (n i : ℝ) ^ 2)
    (hsum : (∑ i ∈ Finset.range I, n i) ≤ 3 * k) :
    x ≤ ((6 * b) ^ 2 * A) ^ (1 / 3 : ℝ) * (k : ℝ) ^ (2 / 3 : ℝ) := by
  let v := Real.sqrt (x / A)
  have hv : 0 ≤ v := Real.sqrt_nonneg _
  have hv2 : v ^ 2 = x / A := Real.sq_sqrt (by positivity)
  have hsum' : (∑ i ∈ Finset.range I, (n i : ℝ)) ≤ 3 * k := by exact_mod_cast hsum
  have hprod : x / (2 * b) * v ≤ 3 * k := calc
    _ ≤ I * v := mul_le_mul_of_nonneg_right hI hv
    _ = ∑ _i ∈ Finset.range I, v := by simp
    _ ≤ ∑ i ∈ Finset.range I, (n i : ℝ) := Finset.sum_le_sum fun i hi => by
      have h := Real.sqrt_le_sqrt (hn i hi)
      rwa [Real.sqrt_sq (by positivity)] at h
    _ ≤ _ := hsum'
  have hlinear : x * v ≤ 6 * b * k := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity : 0 < 2 * b)] at hprod
    linarith
  have hcubed : x ^ 3 ≤ ((6 * b) ^ 2 * A) * (k : ℝ) ^ 2 := calc
    _ = (x * v) ^ 2 * A := by
      rw [mul_pow, hv2]
      field_simp
    _ ≤ (6 * b * k) ^ 2 * A :=
      mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hlinear 2) hA.le
    _ = _ := by ring
  have h := Real.rpow_le_rpow (by positivity) hcubed (by norm_num : 0 ≤ (1 / 3 : ℝ))
  rw [Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_natCast x 3,
    ← Real.rpow_mul hx, ← Real.rpow_natCast (k : ℝ) 2,
    ← Real.rpow_mul (by positivity : 0 ≤ (k : ℝ))] at h
  norm_num at h
  exact h

private lemma log_size_le {k s : ℕ} (hk : 1 ≤ k) :
    Real.log ((k + s + 1 : ℕ) : ℝ) ≤
      (1 + Real.log ((s : ℝ) + 2) / Real.log 2) * Real.log (2 * (k : ℝ)) := by
  have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hs : 0 ≤ Real.log ((s : ℝ) + 2) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) s])
  have hlogk : Real.log 2 ≤ Real.log (2 * (k : ℝ)) :=
    Real.log_le_log (by norm_num) (by linarith)
  have hκ : ((k + s + 1 : ℕ) : ℝ) ≤ ((s : ℝ) + 2) * (2 * (k : ℝ)) := by
    push_cast
    nlinarith [mul_nonneg (sub_nonneg.mpr hk') (Nat.cast_nonneg (α := ℝ) s)]
  calc
    _ ≤ Real.log (((s : ℝ) + 2) * (2 * (k : ℝ))) := Real.log_le_log (by positivity) hκ
    _ = Real.log ((s : ℝ) + 2) + Real.log (2 * (k : ℝ)) := Real.log_mul (by positivity) (by positivity)
    _ ≤ _ := by
      have h := mul_le_mul_of_nonneg_left hlogk (div_nonneg hs hlog2.le)
      have he : Real.log ((s : ℝ) + 2) / Real.log 2 * Real.log 2 = Real.log ((s : ℝ) + 2) :=
        div_mul_cancel₀ _ hlog2.ne'
      rw [he] at h
      linarith

/-- **Theorem 1.1.** The error of the approximation of a function with a jump by `k` exponentials of polynomials of
degree at most `2` is at least `exp (-C k^(2/3) log (2k) - K)` in `L¹(-δ, δ)`.  The constant `C` depends only on `s`
and `γ`, and `K` depends only on `s`, `γ`, `δ`, `C₀` and a positive lower bound `a₀` of `|aR - aL|`. -/
theorem error_lower_bound (s : ℕ) {γ : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1) :
    ∃ C : ℝ, ∀ δ C₀ a₀ : ℝ, 0 < δ → δ ≤ 1 → 0 ≤ C₀ → 0 < a₀ → ∃ K : ℝ,
      ∀ (f : ℝ → ℂ) (p : ℂ[X]) (aR aL : ℂ), IntegrableOn f (Ioo (-δ) δ) → HasJump f 0 s γ δ C₀ p aR aL →
        a₀ ≤ ‖aR - aL‖ → ∀ k : ℕ, 1 ≤ k → ∀ (c : Fin k → ℂ) (q : Fin k → ℂ[X]), (∀ j, (q j).natDegree ≤ 2) →
          Real.exp (-(C * (k : ℝ) ^ (2 / 3 : ℝ) * Real.log (2 * k)) - K)
            ≤ ∫ x in Ioo (-δ) δ, ‖f x - ∑ j, c j * Complex.exp ((q j).eval (x : ℂ))‖ := by
  classical
  obtain ⟨a, b, E, hab, hwindow⟩ := window_bound s hγ hγ1
  let d : ℝ := 4 * s + 4
  let A : ℝ := 2 * ((E : ℝ) + 1) / γ
  let M : ℝ := max (2 * (b : ℝ)) (max A (((6 * (b : ℝ)) ^ 2 * A) ^ (1 / 3 : ℝ)))
  let G : ℝ := 1 + Real.log ((s : ℝ) + 2) / Real.log 2
  let C : ℝ := d * M * G
  have hd : 0 < d := by dsimp [d]; positivity
  have hb : 0 < (b : ℝ) := by exact_mod_cast (show 0 < b by omega)
  have hA : 0 < A := by dsimp [A]; positivity
  have hγA : γ * A = 2 * ((E : ℝ) + 1) := by dsimp [A]; field_simp
  have hbM : 2 * (b : ℝ) ≤ M := le_max_left _ _
  have hAM : A ≤ M := (le_max_left _ _).trans (le_max_right _ _)
  have hrootM : ((6 * (b : ℝ)) ^ 2 * A) ^ (1 / 3 : ℝ) ≤ M :=
    (le_max_right _ _).trans (le_max_right _ _)
  have hM : 0 ≤ M := hA.le.trans hAM
  have hG : 0 ≤ G := by
    have hlogs : 0 ≤ Real.log ((s : ℝ) + 2) :=
      Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) s])
    have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    dsimp [G]
    positivity
  have hC : 0 ≤ C := by dsimp [C]; positivity
  refine ⟨C, fun δ C₀ a₀ hδ hδ1 hC₀ ha₀ => ?_⟩
  let B : ℝ := 1 + 2 ^ (s + 1) * C₀
  let z : ℝ := max 0 (max (-Real.log (δ / 2)) ((Real.log B - Real.log a₀) / γ))
  let K : ℝ := d * z
  have hB : 0 < B := by dsimp [B]; positivity
  have hz : 0 ≤ z := le_max_left _ _
  have hzδ : -Real.log (δ / 2) ≤ z := (le_max_left _ _).trans (le_max_right _ _)
  have hzjump : Real.log B - Real.log a₀ ≤ γ * z := by
    have h : (Real.log B - Real.log a₀) / γ ≤ z :=
      (le_max_right _ _).trans (le_max_right _ _)
    simpa only [mul_comm z γ] using (div_le_iff₀ hγ).mp h
  refine ⟨K, fun f p aR aL hf hjump ha k hk c q hq => ?_⟩
  let κ : ℕ := k + s + 1
  let u : ℝ := (k : ℝ) ^ (2 / 3 : ℝ)
  let P : ℝ := C * u * Real.log (2 * (k : ℝ))
  have hκ : 2 ≤ κ := by dsimp [κ]; omega
  have hκ' : (2 : ℝ) ≤ κ := by exact_mod_cast hκ
  have hκpos : 0 < (κ : ℝ) := by linarith
  have hlogκ : 0 < Real.log (κ : ℝ) := Real.log_pos (by linarith)
  have hu : 1 ≤ u := Real.one_le_rpow (by exact_mod_cast hk) (by norm_num)
  have hlogk : 0 ≤ Real.log (2 * (k : ℝ)) :=
    Real.log_nonneg (by have : (1 : ℝ) ≤ k := by exact_mod_cast hk
                        linarith)
  have hP : 0 ≤ P := by dsimp [P]; positivity
  let err : ℝ := ∫ x in Ioo (-δ) δ, ‖f x - ∑ j, c j * Complex.exp ((q j).eval (x : ℂ))‖
  change Real.exp (-P - K) ≤ err
  by_contra! herr
  have herr₀ : 0 ≤ err := integral_nonneg (fun _ => norm_nonneg _)
  let ε : ℝ := (err + Real.exp (-P - K)) / 2
  have hε : 0 < ε := by dsimp [ε]; positivity
  have herrε : err ≤ ε := by dsimp [ε]; linarith
  have hεexp : ε < Real.exp (-P - K) := by dsimp [ε]; linarith
  have hK : 0 ≤ K := mul_nonneg hd.le hz
  have hε₁ : ε < 1 := hεexp.trans_le (Real.exp_le_one_iff.mpr (by linarith))
  let L := -Real.log ε
  have hlogε : Real.log ε = -L := by simp [L]
  have hL : P + K < L := by
    have h := Real.log_lt_log hε hεexp
    rw [Real.log_exp] at h
    dsimp [L]
    linarith
  have hL' : P / d + z < L / d := by
    apply (lt_div_iff₀ hd).2
    rw [add_mul, div_mul_cancel₀ _ hd.ne', mul_comm z d]
    exact hL
  -- The offset z pays for the endpoint condition and the jump prefactor.
  let x : ℝ := (L / d - z) / Real.log (κ : ℝ)
  have hxdef : x * Real.log (κ : ℝ) = L / d - z := div_mul_cancel₀ _ hlogκ.ne'
  have hlarge : M * u < x := by
    have hlog := log_size_le (s := s) hk
    have hmul := mul_le_mul_of_nonneg_left hlog (show 0 ≤ M * u by positivity)
    have hPd : P / d = M * u * (G * Real.log (2 * (k : ℝ))) := by
      dsimp [P, C]
      field_simp
    apply (lt_div_iff₀ hlogκ).2
    rw [hPd] at hL'
    change M * u * Real.log (κ : ℝ) ≤ M * u * (G * Real.log (2 * (k : ℝ))) at hmul
    linarith
  have hMx : M < x := by
    have h := mul_le_mul_of_nonneg_left hu hM
    exact (by simpa only [mul_one] using h : M ≤ M * u).trans_lt hlarge
  have hx : 0 ≤ x := hM.trans hMx.le
  have hxA : A ≤ x := hAM.trans hMx.le
  let I : ℕ := ⌊x / (b : ℝ)⌋₊
  have hI : x / (2 * (b : ℝ)) ≤ (I : ℝ) := by
    have htwo : 2 ≤ x / (b : ℝ) := (le_div_iff₀ hb).2 (hbM.trans hMx.le)
    have hfloor : x / (b : ℝ) < (I : ℝ) + 1 := Nat.lt_floor_add_one _
    have he : x / (2 * (b : ℝ)) = (x / (b : ℝ)) / 2 := by field_simp
    rw [he]
    linarith
  let t : ℝ := ε ^ (1 / (2 * s + 2) : ℝ)
  have ht : 0 < t := Real.rpow_pos_of_pos hε _
  have hlogt : Real.log t = -(2 * (L / d)) := by
    dsimp only [t]
    rw [Real.log_rpow hε, hlogε]
    have he : d = 2 * (2 * (s : ℝ) + 2) := by dsimp [d]; ring
    have hden : 0 < 2 * (s : ℝ) + 2 := by positivity
    rw [he]
    field_simp
  have hδwindow : ε ^ (1 / d : ℝ) ≤ δ / 2 := by
    apply (Real.log_le_log_iff (Real.rpow_pos_of_pos hε _) (by positivity)).mp
    rw [Real.log_rpow hε, hlogε]
    have h : z < L / d := by linarith [div_nonneg hP hd.le]
    rw [show (1 / d) * (-L) = -(L / d) by ring]
    linarith
  obtain ⟨S, c₀, c', hS₀, hS, hform⟩ := quadratic_normal_form c q hq
  have herr' :
      ∫ y in Ioo (-δ) δ, ‖f y - (c₀ + ∑ j ∈ S, c' j * Complex.exp ((quadPoly j).eval (y : ℂ)))‖ ≤ ε := by
    simpa only [err, hform] using herrε
  let n (i : ℕ) := (active S (radius (κ : ℝ) b t i / (κ : ℝ) ^ a)
    (5 * ((κ : ℝ) ^ b * radius (κ : ℝ) b t i))).card
  have hn (i : ℕ) (hi : i ∈ Finset.range I) : x / A ≤ (n i : ℝ) ^ 2 := by
    have hstep : (b : ℝ) * ((i : ℝ) + 1) ≤ x := by
      have hi' : ((i : ℝ) + 1) ≤ I := by exact_mod_cast (Finset.mem_range.mp hi)
      have hfloor : (I : ℝ) ≤ x / (b : ℝ) := Nat.floor_le (by positivity)
      simpa only [mul_comm (b : ℝ) ((i : ℝ) + 1)] using
        (le_div_iff₀ hb).mp (hi'.trans hfloor)
    have hlow : t ≤ radius (κ : ℝ) b t i := by
      simpa only [radius, one_mul] using
        mul_le_mul_of_nonneg_right (one_le_pow₀ (show 1 ≤ (κ : ℝ) by linarith)) ht.le
    have hupp : (κ : ℝ) ^ b * radius (κ : ℝ) b t i ≤ ε ^ (1 / d : ℝ) := by
      apply (Real.log_le_log_iff (by unfold radius; positivity) (Real.rpow_pos_of_pos hε _)).mp
      rw [radius, ← mul_assoc, ← pow_add, Real.log_mul (by positivity) ht.ne',
        Real.log_pow, hlogt, Real.log_rpow hε, hlogε]
      push_cast
      have h := mul_le_mul_of_nonneg_right hstep hlogκ.le
      rw [hxdef] at h
      rw [show (1 / d) * (-L) = -(L / d) by ring]
      nlinarith only [h, hz]
    have hwin := hwindow hκ hS₀ (by dsimp [κ]; omega) hC₀ hδ1 hjump hf hε hε₁ c₀ c'
      herr' hlow hupp hδwindow
    change ‖aR - aL‖ ≤ (κ : ℝ) ^ (E * (n i ^ 2 + 1)) * B * ε ^ (γ / d : ℝ) at hwin
    have hlog := Real.log_le_log ha₀ (ha.trans hwin)
    rw [Real.log_mul (by positivity) (Real.rpow_pos_of_pos hε _).ne',
      Real.log_mul (by positivity) hB.ne', Real.log_pow, Real.log_rpow hε] at hlog
    push_cast at hlog
    rw [show γ / d * Real.log ε = -(γ * (L / d)) by dsimp [L]; ring] at hlog
    have hnorm : γ * x ≤ (E : ℝ) * ((n i : ℝ) ^ 2 + 1) := by
      apply (mul_le_mul_iff_left₀ hlogκ).mp
      rw [mul_assoc γ x, hxdef]
      linarith only [hlog, hzjump]
    have hE : (E : ℝ) * ((n i : ℝ) ^ 2 + 1) ≤ ((E : ℝ) + 1) * ((n i : ℝ) ^ 2 + 1) :=
      mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
        (add_nonneg (sq_nonneg (n i : ℝ)) zero_le_one)
    have hAx := mul_le_mul_of_nonneg_left hxA hγ.le
    rw [hγA] at hAx
    apply (div_le_iff₀ hA).2
    apply (mul_le_mul_iff_right₀ hγ).mp
    rw [show γ * ((n i : ℝ) ^ 2 * A) = (n i : ℝ) ^ 2 * (γ * A) by ring, hγA]
    linarith only [hnorm, hE, hAx]
  have hsum : (∑ i ∈ Finset.range I, n i) ≤ 3 * k :=
    (active_sum_le hκ' ht hab S I).trans (Nat.mul_le_mul_left 3 hS)
  have hxbound := window_count_bound hx hb hA hI n hn hsum
  exact (not_lt_of_ge (hxbound.trans (mul_le_mul_of_nonneg_right hrootM (zero_le_one.trans hu)))) hlarge

end GaussianCount
