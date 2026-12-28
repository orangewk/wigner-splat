module

public import GaussianCount.Decompose
public import Mathlib.Data.Nat.Log

/-!
# One interval of radii (Proposition 5.2 of the paper)
-/

@[expose] public section

open MeasureTheory Polynomial Set

namespace GaussianCount

/-! ### The number of steps -/

lemma exists_steps {χ : ℝ} (hχ : χ ∈ Ioo (0 : ℝ) 1) :
    ∃ q : ℕ, ∀ {κ : ℕ}, 2 ≤ κ → ∃ k : ℕ, (κ : ℝ) ^ 27 * (1 - χ) ^ k ≤ 1 ∧ (8 : ℝ) ^ k ≤ (κ : ℝ) ^ (162 * q) := by
  obtain ⟨q, hq⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < 1 / 2 by norm_num) (show 1 - χ < 1 by linarith [hχ.1])
  refine ⟨q, fun {κ} hκ => ?_⟩
  have h1χ : 0 ≤ 1 - χ := by linarith [hχ.2]
  set L : ℕ := Nat.log 2 κ + 1 with hL
  have h1 : (κ : ℝ) ≤ 2 ^ L := by exact_mod_cast (Nat.lt_pow_succ_log_self one_lt_two κ).le
  have h2 : (2 : ℝ) ^ L ≤ (κ : ℝ) ^ 2 := by
    have h3 : 2 ^ Nat.log 2 κ ≤ κ := Nat.pow_log_le_self 2 (by omega)
    have h4 : 2 ^ L ≤ κ ^ 2 := by
      calc 2 ^ L = 2 ^ Nat.log 2 κ * 2 := pow_succ _ _
        _ ≤ κ * κ := Nat.mul_le_mul h3 hκ
        _ = _ := (sq κ).symm
    exact_mod_cast h4
  refine ⟨q * (27 * L), ?_, ?_⟩
  · calc (κ : ℝ) ^ 27 * (1 - χ) ^ (q * (27 * L)) ≤ (2 ^ L) ^ 27 * (1 / 2) ^ (27 * L) := by
          rw [pow_mul (1 - χ)]
          gcongr
      _ = 1 := by
          rw [← pow_mul, mul_comm L 27, ← mul_pow]
          norm_num
  · calc (8 : ℝ) ^ (q * (27 * L)) = (2 ^ L) ^ (81 * q) := by
          rw [show (8 : ℝ) = 2 ^ 3 by norm_num, ← pow_mul, ← pow_mul]
          congr 1
          ring
      _ ≤ ((κ : ℝ) ^ 2) ^ (81 * q) := pow_le_pow_left₀ (by positivity) h2 _
      _ = _ := by rw [← pow_mul]; congr 1; ring

/-! ### The constants -/

lemma numeric_bound {K C χ : ℝ} (hK : 2 ≤ K) (hC : 1 ≤ C) {b q : ℕ} (hb : C ≤ 2 ^ b) (hq : 1 / χ ≤ q) (s n a : ℕ) :
    2 * (K ^ (a + 4)) ^ n * (8 * K ^ (a + 4) * K ^ 13) ^ (n ^ 2 + s) * (8 * K ^ 13) ^ (n ^ 2)
        * (1 + 3 * 4 ^ s * (32 * K ^ 13) ^ (n ^ 2) * (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ)) * (K ^ 81 * (8 * (K ^ a) ^ 2) ^ n)
      ≤ K ^ ((1 + (a + 4) + (a + 20) * (s + 1) + 16 + (1 + ((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q)) + (81 + (3 + 2 * a)))
        * (n ^ 2 + 1)) := by
  have hK0 : 0 < K := by linarith
  have hK1 : 1 ≤ K := by linarith
  set M : ℕ := n ^ 2 + 1 with hM
  have hn : n ≤ M := (Nat.le_self_pow two_ne_zero n).trans (Nat.le_succ _)
  have hn2 : n ^ 2 ≤ M := Nat.le_succ _
  have hns : n ^ 2 + s ≤ (s + 1) * M := by
    have h0 : (s + 1) * M = s * n ^ 2 + (n ^ 2 + s) + 1 := by rw [hM]; ring
    omega
  have up : ∀ {x : ℝ} {e e' : ℕ}, x ≤ K ^ e → e ≤ e' → x ≤ K ^ e' := fun h1 h2 => h1.trans (pow_le_pow_right₀ hK1 h2)
  have p1 : (2 : ℝ) ≤ K ^ (1 * M) := up (e := 1) (by simpa using hK) (by rw [one_mul]; exact Nat.succ_le_succ (Nat.zero_le _))
  have p2 : (K ^ (a + 4)) ^ n ≤ K ^ ((a + 4) * M) := by
    rw [← pow_mul]
    exact pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ hn)
  have p3 : (8 * K ^ (a + 4) * K ^ 13) ^ (n ^ 2 + s) ≤ K ^ ((a + 20) * (s + 1) * M) := by
    have h1 : 8 * K ^ (a + 4) * K ^ 13 ≤ K ^ (a + 20) := by
      rw [mul_assoc, ← pow_add]
      exact num_mul_pow_le hK 3 (by norm_num) (by omega)
    calc _ ≤ (K ^ (a + 20)) ^ (n ^ 2 + s) := pow_le_pow_left₀ (by positivity) h1 _
      _ = K ^ ((a + 20) * (n ^ 2 + s)) := (pow_mul _ _ _).symm
      _ ≤ _ := pow_le_pow_right₀ hK1 (by rw [mul_assoc]; exact Nat.mul_le_mul_left _ hns)
  have p4 : (8 * K ^ 13) ^ (n ^ 2) ≤ K ^ (16 * M) := by
    calc _ ≤ (K ^ 16) ^ (n ^ 2) := pow_le_pow_left₀ (by positivity) (num_mul_pow_le hK 3 (by norm_num) (by norm_num)) _
      _ = K ^ (16 * n ^ 2) := (pow_mul _ _ _).symm
      _ ≤ _ := pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ hn2)
  have p5 : 3 * 4 ^ s ≤ K ^ ((2 + 2 * s) * M) := by
    calc 3 * (4 : ℝ) ^ s ≤ K ^ 2 * (K ^ 2) ^ s := by gcongr <;> nlinarith
      _ = K ^ (2 + 2 * s) := by rw [← pow_mul, ← pow_add]
      _ ≤ _ := pow_le_pow_right₀ hK1 (Nat.le_mul_of_pos_right _ (Nat.succ_pos _))
  have p6 : (32 * K ^ 13) ^ (n ^ 2) ≤ K ^ (18 * M) := by
    calc _ ≤ (K ^ 18) ^ (n ^ 2) := pow_le_pow_left₀ (by positivity) (num_mul_pow_le hK 5 (by norm_num) (by norm_num)) _
      _ = K ^ (18 * n ^ 2) := (pow_mul _ _ _).symm
      _ ≤ _ := pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ hn2)
  have hC0 : 0 < C := by linarith
  have hG1 : 1 ≤ C * 8 ^ (n ^ 2 + s) := one_le_mul_of_one_le_of_one_le hC (one_le_pow₀ (by norm_num))
  have p7 : (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ) ≤ K ^ ((b + 3 * (s + 1)) * q * M) := by
    have h1 : C * 8 ^ (n ^ 2 + s) ≤ K ^ (b + 3 * (n ^ 2 + s)) := by
      calc C * 8 ^ (n ^ 2 + s) ≤ 2 ^ b * 8 ^ (n ^ 2 + s) := by gcongr
        _ = 2 ^ (b + 3 * (n ^ 2 + s)) := by rw [show (8 : ℝ) = 2 ^ 3 by norm_num, ← pow_mul, ← pow_add]
        _ ≤ _ := pow_le_pow_left₀ (by norm_num) hK _
    calc (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ) ≤ (C * 8 ^ (n ^ 2 + s)) ^ (q : ℝ) := Real.rpow_le_rpow_of_exponent_le hG1 hq
      _ = (C * 8 ^ (n ^ 2 + s)) ^ q := Real.rpow_natCast _ _
      _ ≤ (K ^ (b + 3 * (n ^ 2 + s))) ^ q := pow_le_pow_left₀ (by positivity) h1 _
      _ = K ^ ((b + 3 * (n ^ 2 + s)) * q) := (pow_mul _ _ _).symm
      _ ≤ _ := by
        refine pow_le_pow_right₀ hK1 ?_
        have h2 : b + 3 * (n ^ 2 + s) ≤ (b + 3 * (s + 1)) * M := by
          calc b + 3 * (n ^ 2 + s) ≤ b * M + 3 * ((s + 1) * M) :=
                add_le_add (Nat.le_mul_of_pos_right _ (Nat.succ_pos _)) (Nat.mul_le_mul_left _ hns)
            _ = _ := by ring
        calc (b + 3 * (n ^ 2 + s)) * q ≤ (b + 3 * (s + 1)) * M * q := Nat.mul_le_mul_right _ h2
          _ = _ := by ring
  have p8 : K ^ 81 * (8 * (K ^ a) ^ 2) ^ n ≤ K ^ ((81 + (3 + 2 * a)) * M) := by
    have h1 : 8 * (K ^ a) ^ 2 ≤ K ^ (3 + 2 * a) := by
      rw [← pow_mul]
      exact num_mul_pow_le hK 3 (by norm_num) (by omega)
    calc _ ≤ K ^ (81 * M) * (K ^ (3 + 2 * a)) ^ n := by
          gcongr
          exact Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
      _ ≤ K ^ (81 * M) * K ^ ((3 + 2 * a) * M) := by
          rw [← pow_mul]
          exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hK1 (Nat.mul_le_mul_left _ hn)) (by positivity)
      _ = _ := by rw [← pow_add]; congr 1; ring
  have p9 : 1 + 3 * 4 ^ s * (32 * K ^ 13) ^ (n ^ 2) * (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ)
      ≤ K ^ ((1 + ((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q)) * M) := by
    have h1 : 3 * 4 ^ s * (32 * K ^ 13) ^ (n ^ 2) * (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ)
        ≤ K ^ (((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q) * M) := by
      calc _ ≤ K ^ ((2 + 2 * s) * M) * K ^ (18 * M) * K ^ ((b + 3 * (s + 1)) * q * M) := by gcongr
        _ = _ := by rw [← pow_add, ← pow_add]; congr 1; ring
    have h2 : 1 ≤ K ^ (((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q) * M) := one_le_pow₀ hK1
    calc _ ≤ 2 * K ^ (((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q) * M) := by linarith
      _ ≤ K ^ (1 * M) * K ^ (((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q) * M) := by gcongr
      _ = _ := by rw [← pow_add]; congr 1; ring
  have hp : 0 ≤ (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ) := Real.rpow_nonneg (by linarith) _
  calc _ ≤ K ^ (1 * M) * K ^ ((a + 4) * M) * K ^ ((a + 20) * (s + 1) * M) * K ^ (16 * M)
        * K ^ ((1 + ((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q)) * M) * K ^ ((81 + (3 + 2 * a)) * M) := by gcongr
    _ = _ := by
      rw [← pow_add, ← pow_add, ← pow_add, ← pow_add, ← pow_add]
      congr 1
      ring

namespace Win

variable {W : Win}

lemma exists_regular_both {X : Finset ℂ} (hX : 16 * W.w * X.card ≤ 1) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ t, ρ ≤ t ∧ t ≤ 2 * ρ ∧ Regular W.Z W.c t ∧ Regular X W.w t := by
  obtain ⟨t, ⟨ht1, ht2⟩, htZ, htX⟩ : {t ∈ Icc ρ (2 * ρ) | Regular W.Z W.c t ∧ Regular X W.w t}.Nonempty := by
    refine nonempty_of_measure_ne_zero (μ := volume) (ne_of_gt (lt_of_lt_of_le ?_
      (volume_regular_ge W.c_pos.le W.mul_c_mul_card_le W.w_pos.le hX hρ)))
    rw [ENNReal.ofReal_pos]
    positivity
  exact ⟨t, ht1, ht2, htZ, htX⟩

/-- The bound for the height of the jump, before the constants are collected. -/
theorem jump_le {χ C : ℝ} (hχ : χ ∈ Ioo (0 : ℝ) 1) (hC : 1 ≤ C)
    (htwo : ∀ {ρ : ℝ}, 0 < ρ → ∀ {Ψ : ℂ → ℂ}, Differentiable ℂ Ψ → ∀ {M η : ℝ}, 0 < η → η ≤ M → ∀ {E : Set ℝ},
      E ⊆ Icc ρ (2 * ρ) → ENNReal.ofReal (2 / 5 * ρ) ≤ volume E → (∀ x, ‖x‖ ≤ 8 * ρ → ‖Ψ x‖ ≤ M) →
      (∀ t ∈ E, ‖Ψ (t : ℂ)‖ ≤ η) → ∀ x, ‖x‖ ≤ ρ → ‖Ψ x‖ ≤ C * (η ^ χ * M ^ (1 - χ)))
    {f : ℝ → ℂ} {p : ℂ[X]} {aR aL c₀ : ℂ} {c : ℂ × ℂ → ℂ} {γ δ C₀ ε T₀ T₁ R A : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1) (hC₀ : 0 ≤ C₀)
    (hjump : HasJump f 0 W.s γ δ C₀ p aR aL) (hf : IntegrableOn f (Ioo (-δ) δ))
    (hint : ∫ x in Ioo (-δ) δ, ‖f x - (c₀ + ∑ j ∈ W.S, c j * Complex.exp ((quadPoly j).eval (x : ℂ)))‖ ≤ ε)
    (hT₀ : 0 < T₀) (hεT : ε ≤ T₀ ^ (2 * W.s + 2)) (hT₁ : T₁ ≤ 1) (hTδ : 2 * T₁ ≤ δ) (h5 : 5 * T₁ ≤ W.hi)
    (hlo : W.K ^ 103 * W.lo ≤ T₀) (hR : W.K ^ 38 ≤ R) (hTR : T₁ ≤ R * W.lo) {k : ℕ} (hk : W.K ^ 27 * (1 - χ) ^ k ≤ 1)
    (hkT : 2 * (8 ^ k * (2 * T₀)) ≤ T₁) (hA : 1 ≤ A) (hhi : 2 * (W.K ^ 103 * W.hi) ≤ A * T₀) :
    ‖aR - aL‖ ≤ 2 * A ^ W.n * (8 * A * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (8 * W.K ^ 13) ^ (W.n ^ 2)
      * (1 + 3 * 4 ^ W.s * (32 * W.K ^ 13) ^ (W.n ^ 2) * (C * 8 ^ (W.n ^ 2 + W.s)) ^ (1 / χ))
      * (W.K ^ 81 * (8 * R ^ 2) ^ W.n * (1 + 2 ^ (W.s + 1) * C₀) * T₁ ^ γ) := by
  classical
  have hK := W.K_pos
  have h8 : (1 : ℝ) ≤ 8 ^ k := one_le_pow₀ (by norm_num)
  have h2T : 2 * T₀ ≤ T₁ := by nlinarith
  have hT₁0 : 0 < T₁ := by linarith
  have hR0 : 0 < R := (by positivity : 0 < W.K ^ 38).trans_le hR
  set η : ℝ := W.K ^ 81 * (8 * R ^ 2) ^ W.n * (1 + 2 ^ (W.s + 1) * C₀) * T₁ ^ γ with hη
  have hη0 : 0 < η := by positivity
  have hp := hjump.degree_lt
  have huR := isSlow_slowPart hp aR c₀ c (W := W)
  have huL := isSlow_slowPart hp aL c₀ c (W := W)
  obtain ⟨ΨR, hΨR, hΨRP⟩ := exists_entire (seq W.cII) W.n huR.differentiable
  obtain ⟨ΨL, hΨL, hΨLP⟩ := exists_entire (seq W.cII) W.n huL.differentiable
  obtain ⟨XR, hXR, hlogR⟩ := exists_zeros_slow huR hΨR hΨRP hT₁0 h5
  obtain ⟨XL, hXL, hlogL⟩ := exists_zeros_slow huL hΨL hΨLP hT₁0 h5
  have hX : 16 * W.w * (XR ∪ XL).card ≤ 1 := by
    have h1 : ((XR ∪ XL).card : ℝ) ≤ 14 * W.K ^ 27 := by
      calc ((XR ∪ XL).card : ℝ) ≤ XR.card + XL.card := by exact_mod_cast Finset.card_union_le _ _
        _ ≤ _ := by linarith
    rw [Win.w, mul_right_comm, mul_inv_le_iff₀ (by positivity), one_mul]
    calc 16 * ((XR ∪ XL).card : ℝ) ≤ 224 * W.K ^ 27 := by linarith
      _ ≤ _ := num_mul_pow_le W.two_le_K 8 (by norm_num) (by norm_num)
  have hjR : ∀ᵐ x : ℝ, 0 < (1 : ℝ) * x → (1 : ℝ) * x < δ →
      ‖f x - p.eval (x : ℂ) - aR * (x : ℂ) ^ W.s‖ ≤ C₀ * |x| ^ ((W.s : ℝ) + γ) := by
    filter_upwards [hjump.right] with x hx h1 h2
    have h3 := hx (by linarith) (by linarith)
    rwa [zero_add] at h3
  have hjL : ∀ᵐ x : ℝ, 0 < (-1 : ℝ) * x → (-1 : ℝ) * x < δ →
      ‖f x - p.eval (x : ℂ) - aL * (x : ℂ) ^ W.s‖ ≤ C₀ * |x| ^ ((W.s : ℝ) + γ) := by
    filter_upwards [hjump.left] with x hx h1 h2
    have h3 := hx (by linarith) (by linarith)
    rwa [zero_add] at h3
  have hsmR : W.SmallOn (XR ∪ XL) (slowPart W p aR c₀ c) T₀ T₁ η := by
    intro t ht0 ht1 hZ hXt
    have h1 := small_side hγ hγ1 (Or.inl rfl) hC₀ hp hjR hf hint hT₀ hεT hT₁ hTδ hlo hR hTR hΨRP (X := XR ∪ XL)
      (fun t y h1 h2 h3 h4 => hlogR t y h1 h2 h3 fun z hz => h4 z (Finset.mem_union_left _ hz)) ht0 ht1 hZ hXt
    rwa [one_mul] at h1
  obtain ⟨t, ht1, ht2, htZ, htX⟩ := exists_regular_both hX hT₀
  have ht : 0 < t := hT₀.trans_le ht1
  have htZ' := htZ.half W.c_pos.le ht.le
  have hL := small_side hγ hγ1 (Or.inr rfl) hC₀ hp hjL hf hint hT₀ hεT hT₁ hTδ hlo hR hTR hΨLP (X := XR ∪ XL)
    (fun t y h1 h2 h3 h4 => hlogL t y h1 h2 h3 fun z hz => h4 z (Finset.mem_union_right _ hz)) ht1 (ht2.trans h2T) htZ'
    (htX.half W.w_pos.le ht.le)
  rw [← hη] at hL
  set x : ℂ := ((-1 * t : ℝ) : ℂ) with hx
  have hnx : ‖x‖ = t := by rw [hx, Complex.norm_real]; simp [abs_of_pos ht]
  have hR' := bound_bottom hχ hC htwo hX huR hΨR hΨRP hT₀ h5 hη0 hsmR hk hkT ht1 ht2 htZ' hnx
  have hh : 0 < W.hi := W.lo_pos.trans_le W.lo_le
  have hKh : 0 < W.K ^ 103 * W.hi := by positivity
  obtain ⟨T, ⟨hT1, hT2⟩, hTZ⟩ := exists_regular W.c_pos.le W.mul_c_mul_card_le (a := W.K ^ 103 * W.hi)
    (b := 2 * (W.K ^ 103 * W.hi)) hKh (by linarith)
  have hhT : W.hi ≤ T := (le_mul_of_one_le_left hh.le (one_le_pow₀ W.one_le_K)).trans hT1
  have hlow := op_pow_lower ht hT1 htZ' (hTZ.half W.c_pos.le (hh.le.trans hhT)) hA (by linarith) (by nlinarith) hnx
  set J : ℝ := 3 * 4 ^ W.s * (32 * W.K ^ 13) ^ (W.n ^ 2) * (C * 8 ^ (W.n ^ 2 + W.s)) ^ (1 / χ) with hJ
  set F : ℝ := 2 * A ^ W.n * (8 * A * W.K ^ 13) ^ (W.n ^ 2 + W.s) * (8 * W.K ^ 13) ^ (W.n ^ 2) with hF
  have hF0 : 0 ≤ F := by positivity
  set d := ‖op (seq W.cII) W.n (fun y => y ^ W.s) x‖ with hd
  have hrel : (aR - aL) * op (seq W.cII) W.n (fun y => y ^ W.s) x
      = op (seq W.cII) W.n (slowPart W p aL c₀ c) x - op (seq W.cII) W.n (slowPart W p aR c₀ c) x := by
    have hxZ : x ∉ W.Z := notMem_Z_of_regular ht htZ' (by rw [hnx, sub_self, abs_zero]; have := W.c_pos; positivity)
    have h1 := op_linear (t := seq W.cII) (n := W.n) (fun y _ => huR.differentiable.analyticAt y)
      (fun y _ => (differentiable_pow (𝕜 := ℂ) W.s).analyticAt y) 1 (aR - aL) (W.good_n hxZ)
    have h2 : (fun y => 1 * slowPart W p aR c₀ c y + (aR - aL) * y ^ W.s) = slowPart W p aL c₀ c := by
      ext y
      rw [slowPart_eq, slowPart_eq]
      ring
    rw [h2] at h1
    rw [h1]
    ring
  have hmain : ‖aR - aL‖ * (t ^ W.n * d) ≤ (1 + J) * (t ^ W.s * η) := by
    have h1 : ‖aR - aL‖ * d ≤ ‖op (seq W.cII) W.n (slowPart W p aL c₀ c) x‖ + ‖op (seq W.cII) W.n (slowPart W p aR c₀ c) x‖ := by
      rw [hd, ← norm_mul, hrel]
      exact norm_sub_le _ _
    calc ‖aR - aL‖ * (t ^ W.n * d) = ‖aR - aL‖ * d * t ^ W.n := by ring
      _ ≤ (‖op (seq W.cII) W.n (slowPart W p aL c₀ c) x‖ + ‖op (seq W.cII) W.n (slowPart W p aR c₀ c) x‖) * t ^ W.n := by gcongr
      _ = ‖op (seq W.cII) W.n (slowPart W p aL c₀ c) x‖ * t ^ W.n + ‖op (seq W.cII) W.n (slowPart W p aR c₀ c) x‖ * t ^ W.n := by
        ring
      _ ≤ t ^ W.s * η + J * (t ^ W.s * η) := add_le_add hL hR'
      _ = _ := by ring
  have hts : 0 < t ^ W.s := by positivity
  refine le_of_mul_le_mul_right ?_ hts
  calc ‖aR - aL‖ * t ^ W.s ≤ ‖aR - aL‖ * (F * (t ^ W.n * d)) := mul_le_mul_of_nonneg_left hlow (norm_nonneg _)
    _ = F * (‖aR - aL‖ * (t ^ W.n * d)) := by ring
    _ ≤ F * ((1 + J) * (t ^ W.s * η)) := mul_le_mul_of_nonneg_left hmain hF0
    _ = _ := by ring

end Win

/-- **Proposition 5.2.**  If a sum of exponentials approximates a function with a jump with the error `ε` in `L¹`, then for
every interval `[T₀, κ ^ C₁ T₀]` between two powers of `ε` the height of the jump is at most a power of `ε` times
`κ ^ (E (n² + 1))`, where `n` is the number of active terms for this interval. -/
theorem window_bound (s : ℕ) {γ : ℝ} (hγ : 0 < γ) (hγ1 : γ ≤ 1) :
    ∃ a C₁ E : ℕ, a + 3 ≤ C₁ ∧ ∀ {κ : ℕ}, 2 ≤ κ → ∀ {S : Finset (ℂ × ℂ)}, 0 ∉ S → S.card + s + 1 ≤ κ →
      ∀ {f : ℝ → ℂ} {p : ℂ[X]} {aR aL : ℂ} {δ C₀ : ℝ}, 0 ≤ C₀ → δ ≤ 1 → HasJump f 0 s γ δ C₀ p aR aL →
      IntegrableOn f (Ioo (-δ) δ) → ∀ {ε : ℝ}, 0 < ε → ε < 1 → ∀ (c₀ : ℂ) (c : ℂ × ℂ → ℂ),
      ∫ x in Ioo (-δ) δ, ‖f x - (c₀ + ∑ j ∈ S, c j * Complex.exp ((quadPoly j).eval (x : ℂ)))‖ ≤ ε →
      ∀ {T₀ : ℝ}, ε ^ (1 / (2 * s + 2) : ℝ) ≤ T₀ → (κ : ℝ) ^ C₁ * T₀ ≤ ε ^ (1 / (4 * s + 4) : ℝ) →
      ε ^ (1 / (4 * s + 4) : ℝ) ≤ δ / 2 →
        ‖aR - aL‖ ≤ (κ : ℝ) ^ (E * ((active S (T₀ / κ ^ a) (5 * (κ ^ C₁ * T₀))).card ^ 2 + 1))
          * (1 + 2 ^ (s + 1) * C₀) * ε ^ (γ / (4 * s + 4) : ℝ) := by
  obtain ⟨χ, hχ, C, hC, htwo⟩ := two_constants
  obtain ⟨q, hq⟩ := exists_steps hχ
  obtain ⟨b, hb⟩ : ∃ b : ℕ, C ≤ 2 ^ b := (pow_unbounded_of_one_lt C (by norm_num : (1 : ℝ) < 2)).imp fun _ h => h.le
  obtain ⟨q₁, hq₁⟩ : ∃ q₁ : ℕ, 1 / χ ≤ q₁ := exists_nat_ge _
  set C₁ : ℕ := 162 * q + 106 with hC₁
  set a' : ℕ := C₁ + 103 with ha'
  refine ⟨103, C₁, 1 + (a' + 4) + (a' + 20) * (s + 1) + 16 + (1 + ((2 + 2 * s) + 18 + (b + 3 * (s + 1)) * q₁))
    + (81 + (3 + 2 * a')), by omega, ?_⟩
  intro κ hκ S h0 hcard f p aR aL δ C₀ hC₀ hδ1 hjump hf ε hε0 hε1 c₀ c hint T₀ hT₀ε hT₁ε hεδ
  have hK2 : (2 : ℝ) ≤ κ := by exact_mod_cast hκ
  have hK0 : (0 : ℝ) < κ := by linarith
  have hK1 : (1 : ℝ) ≤ κ := by linarith
  have hT₀ : 0 < T₀ := (Real.rpow_pos_of_pos hε0 _).trans_le hT₀ε
  set T₁ : ℝ := (κ : ℝ) ^ C₁ * T₀ with hT₁
  have hT₁0 : 0 < T₁ := by positivity
  have hTT : T₀ ≤ T₁ := le_mul_of_one_le_left hT₀.le (one_le_pow₀ hK1)
  have hlolt : T₀ / (κ : ℝ) ^ 103 ≤ T₀ := div_le_self hT₀.le (one_le_pow₀ hK1)
  let W : Win := ⟨S, s, κ, T₀ / (κ : ℝ) ^ 103, 5 * T₁, h0, hcard, hκ, by positivity, by linarith⟩
  have hWK : W.K = κ := rfl
  have hWs : W.s = s := rfl
  have hWlo : W.lo = T₀ / (κ : ℝ) ^ 103 := rfl
  have hWhi : W.hi = 5 * T₁ := rfl
  have hWn : W.n = (active S (T₀ / (κ : ℝ) ^ 103) (5 * T₁)).card := rfl
  obtain ⟨k, hk1, hk2⟩ := hq hκ
  have hεT : ε ≤ T₀ ^ (2 * s + 2) := by
    calc ε = (ε ^ (1 / (2 * s + 2) : ℝ)) ^ (2 * s + 2) := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul hε0.le]
          push_cast
          rw [one_div, inv_mul_cancel₀ (by positivity), Real.rpow_one]
      _ ≤ _ := pow_le_pow_left₀ (Real.rpow_nonneg hε0.le _) hT₀ε _
  have hT₁1 : T₁ ≤ 1 := hT₁ε.trans (Real.rpow_le_one hε0.le hε1.le (by positivity))
  have hkT : 2 * (8 ^ k * (2 * T₀)) ≤ T₁ := by
    calc 2 * ((8 : ℝ) ^ k * (2 * T₀)) = 4 * 8 ^ k * T₀ := by ring
      _ ≤ 4 * (κ : ℝ) ^ (162 * q) * T₀ := by gcongr
      _ ≤ _ := mul_le_mul_of_nonneg_right (num_mul_pow_le hK2 2 (by norm_num) (by omega)) hT₀.le
  have hmain := Win.jump_le (W := W) hχ hC htwo (R := (κ : ℝ) ^ a') (A := (κ : ℝ) ^ (a' + 4)) (T₁ := T₁) hγ hγ1 hC₀ hjump hf hint
    hT₀ hεT hT₁1 (by linarith) (by rw [hWhi]) (by rw [hWK, hWlo, mul_div_cancel₀ _ (by positivity)])
    (by rw [hWK]; exact pow_le_pow_right₀ hK1 (by omega))
    (by
      rw [hWlo, hT₁, ha', pow_add (κ : ℝ) C₁ 103]
      refine le_of_eq ?_
      field_simp) (by rw [hWK]; exact hk1) hkT (one_le_pow₀ hK1) (by
      rw [hWK, hWhi, hT₁]
      calc 2 * ((κ : ℝ) ^ 103 * (5 * ((κ : ℝ) ^ C₁ * T₀))) = 10 * (κ : ℝ) ^ (C₁ + 103) * T₀ := by rw [pow_add]; ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (num_mul_pow_le hK2 4 (by norm_num) (by omega)) hT₀.le)
  rw [hWK, hWs, hWn] at hmain
  set n : ℕ := (active S (T₀ / (κ : ℝ) ^ 103) (5 * T₁)).card with hn
  have hTγ : T₁ ^ γ ≤ ε ^ (γ / (4 * s + 4) : ℝ) := by
    calc T₁ ^ γ ≤ (ε ^ (1 / (4 * s + 4) : ℝ)) ^ γ := Real.rpow_le_rpow hT₁0.le hT₁ε hγ.le
      _ = _ := by rw [← Real.rpow_mul hε0.le]; congr 1; ring
  have hnum := numeric_bound (K := κ) hK2 hC hb hq₁ s n a'
  calc ‖aR - aL‖ ≤ _ := hmain
    _ = (2 * ((κ : ℝ) ^ (a' + 4)) ^ n * (8 * (κ : ℝ) ^ (a' + 4) * (κ : ℝ) ^ 13) ^ (n ^ 2 + s) * (8 * (κ : ℝ) ^ 13) ^ (n ^ 2)
        * (1 + 3 * 4 ^ s * (32 * (κ : ℝ) ^ 13) ^ (n ^ 2) * (C * 8 ^ (n ^ 2 + s)) ^ (1 / χ))
        * ((κ : ℝ) ^ 81 * (8 * ((κ : ℝ) ^ a') ^ 2) ^ n)) * (1 + 2 ^ (s + 1) * C₀) * T₁ ^ γ := by ring
    _ ≤ _ := by gcongr

end GaussianCount
