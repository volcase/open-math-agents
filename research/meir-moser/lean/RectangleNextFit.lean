import Mathlib.Tactic

/-! Next-fit shelves for a countable sequence of rectangles with decreasing
heights. The area condition is checked on finite partial sums. -/

namespace RectangleNextFit

open scoped BigOperators

private structure Cursor where
  x : ℝ
  y : ℝ
  rowHeight : ℝ

private noncomputable def cursor (w h : ℕ → ℝ) (W : ℝ) : ℕ → Cursor
  | 0 => ⟨0, 0, h 0⟩
  | n+1 =>
    let c := cursor w h W n
    if c.x + w n + w (n+1) ≤ W then ⟨c.x + w n, c.y, c.rowHeight⟩
    else ⟨0, c.y + c.rowHeight, h (n+1)⟩

/-- A countable next-fit shelf packing. The coordinates are lower-left
corners, and the final disjunction certifies disjoint open interiors.
For finite sequences one may append zero-size pieces. -/
theorem pack (w h : ℕ → ℝ) (W H maxW : ℝ)
    (hw : ∀ n, 0 ≤ w n) (hh : ∀ n, 0 ≤ h n) (hmax : ∀ n, w n ≤ maxW)
    (hwidth : maxW < W) (hdec : Antitone h)
    (harea : ∀ n, ∑ i ∈ Finset.range n, w i * h i ≤ (W-maxW)*(H-h 0)) :
    ∃ x y : ℕ → ℝ, (∀ n, 0 ≤ x n ∧ x n + w n ≤ W ∧ 0 ≤ y n ∧ y n + h n ≤ H) ∧
      ∀ i j, i < j → x i + w i ≤ x j ∨ y i + h i ≤ y j := by
  let c := cursor w h W
  let slack := W-maxW
  have slackPos : 0 < slack := sub_pos.mpr hwidth
  have step (n : ℕ) : c (n+1) =
      if (c n).x + w n + w (n+1) ≤ W then ⟨(c n).x + w n, (c n).y, (c n).rowHeight⟩
      else ⟨0, (c n).y + (c n).rowHeight, h (n+1)⟩ := rfl
  have bounds (n : ℕ) :
      0 ≤ (c n).x ∧ (c n).x + w n ≤ W ∧ 0 ≤ (c n).y ∧ h n ≤ (c n).rowHeight ∧
      slack * ((c n).y + (c n).rowHeight - h 0) + (c n).x*h n ≤
        ∑ i ∈ Finset.range n, w i*h i := by
    induction n with
    | zero =>
      simp only [c, cursor, zero_add, sub_self, mul_zero, zero_mul, add_zero, Finset.sum_range_zero]
      exact ⟨le_rfl,(hmax 0).trans hwidth.le,le_rfl,le_rfl,le_rfl⟩
    | succ n ih =>
      obtain ⟨hx,hxw,hy,hr,hpot⟩ := ih
      have hnext := hdec (show n ≤ n+1 by omega)
      have ext := add_nonneg hx (hw n)
      have credit := mul_le_mul_of_nonneg_left hnext ext
      rw [step, Finset.sum_range_succ]
      split_ifs with good
      · exact ⟨ext,good,hy,hnext.trans hr,by dsimp only; nlinarith⟩
      · have hrequired : slack ≤ (c n).x + w n := by
          dsimp [slack]
          linarith [hmax (n+1)]
        have charged := mul_le_mul_of_nonneg_right hrequired (hh (n+1))
        refine ⟨le_rfl, by simpa using (hmax (n+1)).trans hwidth.le,
          add_nonneg hy ((hh n).trans hr), le_rfl, ?_⟩
        dsimp only
        nlinarith
  refine ⟨fun n => (c n).x, fun n => (c n).y, ?_, ?_⟩
  · intro n
    obtain ⟨hx,hxw,hy,hr,hpot⟩ := bounds n
    have xpos := mul_nonneg hx (hh n)
    have charge : slack * ((c n).y + (c n).rowHeight - h 0) ≤ slack * (H - h 0) := by
      calc
        _ ≤ slack * ((c n).y + (c n).rowHeight - h 0) + (c n).x*h n := by linarith
        _ ≤ _ := hpot.trans (harea n)
    have height := (mul_le_mul_iff_right₀ slackPos).mp charge
    exact ⟨hx,hxw,hy,by linarith⟩
  · intro i j hij
    have separate (n : ℕ) (hin : i < n) :
        ((c i).x+w i ≤ (c n).x ∧ (c i).y+h i ≤ (c n).y+(c n).rowHeight) ∨
        (c i).y+h i ≤ (c n).y := by
      induction n with
      | zero => omega
      | succ n ih =>
        obtain ⟨_,_,_,hr,_⟩ := bounds n
        rw [step]
        by_cases he : i = n
        · subst n
          split_ifs with good
          · exact Or.inl ⟨le_rfl, add_le_add_right hr _⟩
          · exact Or.inr (add_le_add_right hr _)
        · have ih' := ih (by omega)
          have rhpos := (hh n).trans hr
          split_ifs with good
          · rcases ih' with ⟨hx,hy⟩ | hy
            · exact Or.inl ⟨hx.trans (le_add_of_nonneg_right (hw n)),hy⟩
            · exact Or.inr hy
          · rcases ih' with ⟨_,hy⟩ | hy
            · exact Or.inr hy
            · exact Or.inr (hy.trans (le_add_of_nonneg_right rhpos))
    exact (separate j hij).imp And.left id

/-- Exact area of a consecutive block beginning at denominator D. -/
theorem harmonic_sum (D : ℕ) (hD : 0 < D) (n : ℕ) :
    ∑ q ∈ Finset.range n, (1 / ((D:ℝ)+q))*(1 / ((D:ℝ)+q+1)) =
      1/(D:ℝ) - 1/((D:ℝ)+n) := by
  have hD' : (0:ℝ) < D := by exact_mod_cast hD
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, Nat.cast_succ, ← add_assoc]
    have ha : 0 < (D:ℝ) + n := by positivity
    have hb : 0 < (D:ℝ) + n + 1 := by positivity
    field_simp
    ring

/-- Fill one known empty rectangle with a consecutive finite harmonic block. -/
theorem pack_block (D L : ℕ) (hD : 0 < D) (W H : ℝ)
    (hw : 1/(D:ℝ) < W)
    (ha : 1/(D:ℝ) - 1/((D:ℝ)+L) ≤ (W-1/(D:ℝ))*(H-1/((D:ℝ)+1))) :
    ∃ x y : Fin L → ℝ,
      (∀ i, 0 ≤ x i ∧ x i + 1/((D:ℝ)+i.val) ≤ W ∧
        0 ≤ y i ∧ y i + 1/((D:ℝ)+i.val+1) ≤ H) ∧
      ∀ i j, i < j → x i + 1/((D:ℝ)+i.val) ≤ x j ∨ y i + 1/((D:ℝ)+i.val+1) ≤ y j := by
  let w := fun i : ℕ => if i < L then 1/((D:ℝ)+i) else 0
  let h := fun i : ℕ => 1/((D:ℝ)+i+1)
  have dpos : (0:ℝ) < D := by exact_mod_cast hD
  have total (n : ℕ) : ∑ i ∈ Finset.range n, w i * h i =
      ∑ i ∈ Finset.range (min n L), (1/((D:ℝ)+i))*(1/((D:ℝ)+i+1)) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      by_cases hn : n < L
      · simp [w, h, hn, min_eq_left hn.le, Finset.sum_range_succ]
      · have hL : L ≤ n := by omega
        simp [w, hn, min_eq_right hL, min_eq_right (hL.trans (Nat.le_succ n))]
  have area (n : ℕ) : ∑ i ∈ Finset.range n, w i * h i ≤ (W-1/(D:ℝ))*(H-h 0) := by
    rw [total, harmonic_sum D hD]
    have hle : (D:ℝ) + (min n L : ℕ) ≤ D + (L:ℝ) := by
      exact add_le_add_right (by exact_mod_cast (min_le_right n L)) _
    have den : 0 < (D:ℝ) + (min n L : ℕ) := by positivity
    exact (sub_le_sub_left (one_div_le_one_div_of_le den hle) _).trans (by simpa [h] using ha)
  obtain ⟨x,y,fit,apart⟩ := pack w h W H (1/(D:ℝ))
    (fun i => by dsimp [w]; split_ifs <;> positivity)
    (fun i => by dsimp [h]; positivity)
    (fun i => by dsimp [w]; split_ifs <;> first | positivity |
                 exact one_div_le_one_div_of_le dpos (le_add_of_nonneg_right (by positivity)))
    hw (fun i j hij => by dsimp [h]; apply one_div_le_one_div_of_le (by positivity); gcongr)
    area
  refine ⟨fun i => x i.val, fun i => y i.val, ?_, ?_⟩
  · intro i
    simpa [w,h,i.isLt] using fit i.val
  · intro i j hij
    simpa [w,h,i.isLt] using apart i.val j.val hij

/-- The stated empty box of Zhu and Joós (2022, §2.1) has both sides greater
than 188888/10^11. This theorem verifies the continuation inside that box.
The published placement through 10^11 is a separate input. -/
theorem reported_box_continuation :
    ∃ x y : Fin 55468524754 → ℝ,
      (∀ i, 0 ≤ x i ∧ x i + 1/((100000000001:ℝ)+i.val) ≤ 188888/100000000000 ∧
        0 ≤ y i ∧ y i + 1/((100000000001:ℝ)+i.val+1) ≤ 188888/100000000000) ∧
      ∀ i j, i < j → x i + 1/((100000000001:ℝ)+i.val) ≤ x j ∨
        y i + 1/((100000000001:ℝ)+i.val+1) ≤ y j := by
  exact pack_block 100000000001 55468524754 (by decide) _ _ (by norm_num) (by norm_num)

end RectangleNextFit
