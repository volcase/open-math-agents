import Mathlib.Tactic

/-! Geometry of capping the row length of a collection of primary rectangles.
The estimates apply before any assertions about the inherited packing jobs. -/

namespace RectanglePanelBudget

/-- A rectangular grid of panels with both sides at most c costs at most
twice the area divided by c in added semiperimeter. -/
theorem grid_bound {w h c : ℝ} (hw : 0 < w) (hh : 0 < h) (hc : 0 < c) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ w / a ≤ c ∧ h / b ≤ c ∧
      (a : ℝ) * b * (w / a + h / b) - (w + h) ≤ 2*w*h/c := by
  let a := ⌈w/c⌉₊
  let b := ⌈h/c⌉₊
  have aw : w/c ≤ (a : ℝ) := Nat.le_ceil _
  have bh : h/c ≤ (b : ℝ) := Nat.le_ceil _
  have ap : (0 : ℝ) < a := lt_of_lt_of_le (div_pos hw hc) aw
  have bp : (0 : ℝ) < b := lt_of_lt_of_le (div_pos hh hc) bh
  have ha : (a : ℝ) < w/c+1 := Nat.ceil_lt_add_one (div_nonneg hw.le hc.le)
  have hb : (b : ℝ) < h/c+1 := Nat.ceil_lt_add_one (div_nonneg hh.le hc.le)
  refine ⟨a,b,by exact_mod_cast ap,by exact_mod_cast bp,?_,?_,?_⟩
  · exact (div_le_iff₀ ap).2 (by linarith [(div_le_iff₀ hc).1 aw])
  · exact (div_le_iff₀ bp).2 (by linarith [(div_le_iff₀ hc).1 bh])
  · have cancel : (a : ℝ)*b*(w/a+h/b) = b*w+a*h := by
      field_simp
    rw [cancel]
    calc
      (b : ℝ)*w+a*h-(w+h) ≤ (h/c+1)*w+(w/c+1)*h-(w+h) := by
        linarith [mul_le_mul_of_nonneg_right hb.le hw.le,
          mul_le_mul_of_nonneg_right ha.le hh.le]
      _ = 2*w*h/c := by ring

/-- Cutting a box across length h increases the sum of shorter sides by at
most h, the very same charge as for the increase in total semiperimeter. -/
theorem shorter_after_split (a b h : ℝ) (hh : 0 ≤ h) :
    min a h + min b h ≤ min (a+b) h + h := by
  have h1 := min_le_left a h
  have h2 := min_le_left b h
  have h3 := min_le_right a h
  have h4 := min_le_right b h
  rcases le_total (a+b) h with hle | hle
  · rw [min_eq_left hle]
    linarith
  · rw [min_eq_right hle]
    linarith

/-- A row across the longer dimension spends its entire height from
the sum of shorter sides. -/
theorem shorter_after_row {w l H : ℝ} (hw : w ≤ l) (hH : 0 ≤ H) :
    min (w-H) l + H = min w l := by
  rw [min_eq_left hw, min_eq_left (by linarith : w-H ≤ l)]
  ring

/-- The panel costs in successive dyadic epochs have a uniformly bounded
sum. In an epoch starting at T the area is at most 1/T and the cap on
the panel dimensions is 1/√(2T). -/
theorem epoch_cost (M : ℝ) (hM : 0 < M) (n : ℕ) :
    (∑ e ∈ Finset.range n, (2 * Real.sqrt 2 / Real.sqrt M) *
        (1 / Real.sqrt 2)^e) ≤ 10 / Real.sqrt M := by
  have hroot : 0 < Real.sqrt 2 := by positivity
  have hsq := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  have hr : Real.sqrt 2 > 1 := by nlinarith
  have hratio : (1:ℝ)/Real.sqrt 2 < 1 := (div_lt_one hroot).2 hr
  have ht : (∑ e ∈ Finset.range n, ((1:ℝ)/Real.sqrt 2)^e) ≤
      1/(1 - 1/Real.sqrt 2) := by
    rw [le_div_iff₀ (by linarith)]
    have geom := geom_sum_mul_neg ((1:ℝ)/Real.sqrt 2) n
    linarith [show 0 ≤ ((1:ℝ)/Real.sqrt 2)^n by positivity]
  rw [← Finset.mul_sum]
  have spos : 0 < Real.sqrt M := Real.sqrt_pos.2 hM
  calc
    _ ≤ (2*Real.sqrt 2/Real.sqrt M) * (1/(1-1/Real.sqrt 2)) :=
      mul_le_mul_of_nonneg_left ht (by positivity)
    _ ≤ 10/Real.sqrt M := by
      have hh : 7/5 < Real.sqrt 2 := by nlinarith
      field_simp
      apply (div_le_iff₀ (by linarith : 0 < Real.sqrt 2-1)).2
      nlinarith

end RectanglePanelBudget
