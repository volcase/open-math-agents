import Mathlib

/-! Sharp control of the end of a consecutive harmonic row by shifting its
starting index. This is a local construction inside a chosen chamber. -/

namespace RectangleRowTiming

noncomputable def width (a k : ℕ) : ℝ := ∑ j ∈ Finset.range k, 1/((a:ℝ)+j)

theorem shift_one (a k : ℕ) (ha : 0 < a) :
    width a k - width (a+1) k = (k:ℝ)/((a:ℝ)*(a+k)) := by
  have A : (0:ℝ) < a := by exact_mod_cast ha
  induction k with
  | zero => simp [width]
  | succ k ih =>
    simp only [width, Finset.sum_range_succ] at ih ⊢
    push_cast at *
    rw [show (∑ j ∈ Finset.range k, 1 / ((a:ℝ) + j)) + 1/((a:ℝ)+k) -
        ((∑ j ∈ Finset.range k, 1 / ((a:ℝ)+1+j)) + 1/((a:ℝ)+1+k)) =
        ((∑ j ∈ Finset.range k, 1 / ((a:ℝ)+j)) -
        ∑ j ∈ Finset.range k, 1 / ((a:ℝ)+1+j)) + 1/((a:ℝ)+k)-1/((a:ℝ)+1+k) by ring, ih]
    have h₁ : 0 < (a:ℝ)+k := by positivity
    have h₂ : 0 < (a:ℝ)+k+1 := by positivity
    rw [show (a:ℝ)+1+k = a+k+1 by ring, ← add_assoc]
    field_simp
    ring

private theorem shift_many (a k d : ℕ) (ha : 0 < a) (hk : k ≤ a) (hd : d ≤ a) :
    (k:ℝ)*d/(6*(a:ℝ)^2) ≤ width a k - width (a+d) k := by
  have A : (0:ℝ) < a := by exact_mod_cast ha
  have D : (d:ℝ) ≤ a := by exact_mod_cast hd
  have term (j : ℕ) (hj : j ∈ Finset.range k) :
      (d:ℝ)/(6*(a:ℝ)^2) ≤ 1/((a:ℝ)+j) - 1/((a:ℝ)+d+j) := by
    have J : (j:ℝ) ≤ a := by exact_mod_cast (Finset.mem_range.mp hj).le.trans hk
    have eq : 1/((a:ℝ)+j) - 1/((a:ℝ)+d+j) = d / (((a:ℝ)+j)*(a+d+j)) := by
      field_simp
      ring
    rw [eq]
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    calc
      _ ≤ ((a:ℝ)+a)*(a+a+a) := by gcongr
      _ = _ := by ring
  have all := Finset.sum_le_sum term
  simpa [width, Nat.cast_add, Finset.sum_sub_distrib, mul_div_assoc] using all

/-- A row with k tiles overshoots W at a, but its first k−1 tiles fit there.
Delaying by at most d indices makes all k fit and bounds the unused width by
the effect of a single index shift. -/
theorem fit_in_window (a k d : ℕ) (ha : 0 < a) (hk : 0 < k) (hka : k ≤ a)
    (hd : d ≤ a) (hwork : 6*a ≤ k*d) (W : ℝ)
    (first : width a (k-1) ≤ W) (excess : W < width a k) :
    ∃ b : ℕ, a < b ∧ b ≤ a+d ∧ 0 ≤ W-width b k ∧
      W-width b k < (k:ℝ)/((a:ℝ)*(a+k)) := by
  have A : (0:ℝ) < a := by exact_mod_cast ha
  have step : 1/(a:ℝ) ≤ (k:ℝ)*d/(6*(a:ℝ)^2) := by
    have H : (6:ℝ)*a ≤ (k:ℝ)*d := by exact_mod_cast hwork
    apply (div_le_div_iff₀ A (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr H) A.le]
  have last : width a k ≤ W+1/(a:ℝ) := by
    obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    simp only [Nat.add_one_sub_one] at first
    change (∑ j ∈ Finset.range (r+1), 1/((a:ℝ)+j)) ≤ _
    rw [Finset.sum_range_succ]
    exact add_le_add first (one_div_le_one_div_of_le A (le_add_of_nonneg_right (by positivity)))
  have ok : width (a+d) k ≤ W := by linarith [shift_many a k d ha hka hd]
  have found : ∃ s : ℕ, s ≤ d ∧ width (a+s) k ≤ W := ⟨d, le_rfl, ok⟩
  let s := Nat.find found
  have hs : s ≤ d ∧ width (a+s) k ≤ W := Nat.find_spec found
  have spos : 0 < s := by
    by_contra! he
    have eq : s = 0 := by omega
    rw [eq, Nat.add_zero] at hs
    exact excess.not_ge hs.2
  have prev : W < width (a+(s-1)) k := by
    by_contra! he
    exact Nat.find_min found (m := s-1) (by change s-1 < s; omega) ⟨by omega, he⟩
  have P : a + (s-1) + 1 = a+s := by omega
  have single := shift_one (a+(s-1)) k (by omega)
  rw [P] at single
  refine ⟨a+s, by omega, by omega, by linarith [hs.2], ?_⟩
  calc
    W-width (a+s) k < width (a+(s-1)) k - width (a+s) k := by linarith
    _ = _ := single
    _ ≤ (k:ℝ)/((a:ℝ)*(a+k)) := by
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      push_cast
      gcongr <;> linarith [show (0:ℝ) ≤ ((s-1:ℕ):ℝ) by positivity]

/-- Every sufficiently wide chamber at cursor a admits a nearly full-width
consecutive row. The row starts within 6/W+1 indices, and leaves less than
3W/a unused at its end. Index reservations for different chambers may overlap. -/
theorem row_near (a : ℕ) (ha : 0 < a) (W : ℝ) (hW : 0 < W) (hhalf : W ≤ 1/2)
    (hroom : 12 ≤ (a:ℝ)*W) :
    ∃ b k : ℕ, a < b ∧ (b:ℝ) ≤ a+6/W+1 ∧
      (a:ℝ)*W < k ∧ (k:ℝ) ≤ 2*a*W+1 ∧
      0 ≤ W - width b k ∧ W-width b k < 3*W/a := by
  have A : (0:ℝ) < a := by exact_mod_cast ha
  have halfRow : 1 / 2 < width a a := by
    have h : ∀ j ∈ Finset.range a, 1/(2*(a:ℝ)) < 1/((a:ℝ)+j) := by
      intro j hj
      have J : (j:ℝ) < a := by exact_mod_cast Finset.mem_range.mp hj
      apply one_div_lt_one_div_of_lt (by positivity)
      linarith
    have t := Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.mpr ha.ne') h
    calc
      1 / (2:ℝ) = (a:ℝ)*(1/(2*a)) := by field_simp
      _ < _ := by simpa [width] using t
  have found : ∃ k : ℕ, W < width a k := ⟨a,hhalf.trans_lt halfRow⟩
  let k := Nat.find found
  have excess : W < width a k := Nat.find_spec found
  have hka : k ≤ a := Nat.find_min' found (hhalf.trans_lt halfRow)
  have hk : 0 < k := by
    by_contra! hz
    have e : k = 0 := by omega
    simp [e,width] at excess
    linarith
  have prev : width a (k-1) ≤ W := not_lt.mp (Nat.find_min found (m := k-1) (by change k-1 < k; omega))
  have under : width a k ≤ (k:ℝ)/a := by
    have t := Finset.sum_le_sum (s := Finset.range k) (fun j _ =>
      one_div_le_one_div_of_le A (le_add_of_nonneg_right (show (0:ℝ) ≤ j by positivity)))
    simpa [width, div_eq_mul_inv] using t
  have lower : (a:ℝ)*W < k := by
    have := (lt_div_iff₀ A).mp (excess.trans_le under)
    linarith only [this]
  have lowerWidth : ((k-1:ℕ):ℝ)/(2*a) ≤ width a (k-1) := by
    have term (j : ℕ) (hj : j ∈ Finset.range (k-1)) : 1/(2*(a:ℝ)) ≤ 1/((a:ℝ)+j) := by
      have J : (j:ℝ) ≤ a := by exact_mod_cast (show j ≤ a by have := Finset.mem_range.mp hj; omega)
      apply one_div_le_one_div_of_le (by positivity)
      linarith
    simpa [width, div_eq_mul_inv] using Finset.sum_le_sum term
  have upper : (k:ℝ) ≤ 2*a*W+1 := by
    have := (div_le_iff₀ (by positivity : 0 < 2*(a:ℝ))).mp (lowerWidth.trans prev)
    rw [Nat.cast_sub hk, Nat.cast_one] at this
    linarith only [this]
  let d := ⌈6/W⌉₊
  have dLo : 6/W ≤ (d:ℝ) := Nat.le_ceil _
  have dHi : (d:ℝ) < 6/W+1 := Nat.ceil_lt_add_one (by positivity)
  have da : d ≤ a := by
    apply Nat.ceil_le.mpr
    apply (div_le_iff₀ hW).mpr
    linarith
  have work : 6*a ≤ k*d := by
    suffices hh : (6:ℝ)*a ≤ (k:ℝ)*d by exact_mod_cast hh
    calc
      6*(a:ℝ) = ((a:ℝ)*W)*(6/W) := by field_simp
      _ ≤ _ := by gcongr
  obtain ⟨b,hb,hbd,nonneg,gap⟩ := fit_in_window a k d ha hk hka da work W prev excess
  refine ⟨b,k,hb,?_,lower,upper,nonneg,gap.trans_le ?_⟩
  · have tmp : (b : ℝ) ≤ (a:ℝ)+d := by exact_mod_cast hbd
    linarith
  · apply (div_le_div_iff₀ (by positivity) A).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr upper) A.le,
      mul_nonneg (show 0 ≤ (a:ℝ)*W-1 by linarith) A.le,
      mul_nonneg (show 0 ≤ (k:ℝ) by positivity) (mul_nonneg A.le hW.le)]

end RectangleRowTiming





