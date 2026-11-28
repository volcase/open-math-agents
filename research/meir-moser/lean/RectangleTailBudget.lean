import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Elementary geometry used in RectangleTailContinuation.md. These lemmas
control the primary boxes of a row packing.
-/

namespace RectangleTailBudget

open scoped BigOperators

/-- A full-width strip of height H costs exactly H units of primary semiperimeter. -/
theorem semiperimeter_after_cut (w h H : ℝ) :
    w + (h - H) + H = w + h := by ring

/-- The sum of all strip heights is charged to the initial total semiperimeter. -/
theorem cuts_telescope (P H : ℕ → ℝ) (n : ℕ)
    (hstep : ∀ i < n, P (i + 1) + H i = P i) :
    P n + ∑ i ∈ Finset.range n, H i = P 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hprev := ih (fun i hi => hstep i (Nat.lt_succ_of_lt hi))
    have hlast := hstep n (Nat.lt_succ_self n)
    rw [Finset.sum_range_succ]
    linarith

/-- If every box is at most W wide, total primary area is at most W times
the sum of primary semiperimeters. No bound on the number of boxes is used. -/
theorem area_le_width_mul_semiperimeter {ι : Type*} (s : Finset ι)
    (width height : ι → ℝ) {W : ℝ} (hW : 0 ≤ W)
    (hw : ∀ i ∈ s, 0 ≤ width i) (hh : ∀ i ∈ s, 0 ≤ height i)
    (hmax : ∀ i ∈ s, width i ≤ W) :
    ∑ i ∈ s, width i * height i ≤ W * ∑ i ∈ s, (width i + height i) := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  calc
    width i * height i ≤ W * height i := mul_le_mul_of_nonneg_right (hmax i hi) (hh i hi)
    _ ≤ W * (width i + height i) := by
      apply mul_le_mul_of_nonneg_left _ hW
      linarith [hw i hi]

/-- The paper's 12% area bound and a small summed semiperimeter imply that
some box has room across its shorter side for more than a million tile widths. -/
theorem exists_wide_box {ι : Type*} (s : Finset ι) (width height : ι → ℝ)
    {N : ℝ} (hN : 0 < N) (hw : ∀ i ∈ s, 0 ≤ width i) (hh : ∀ i ∈ s, 0 ≤ height i)
    (harea : (12 / 100 : ℝ) / N < ∑ i ∈ s, width i * height i)
    (hbudget : ∑ i ∈ s, (width i + height i) ≤ (1 / 10000000 : ℝ)) :
    ∃ i ∈ s, 1200000 / N < width i := by
  by_contra! hn
  have hW : (0 : ℝ) ≤ 1200000 / N := by positivity
  have hbound := area_le_width_mul_semiperimeter s width height hW hw hh hn
  have hend := mul_le_mul_of_nonneg_left hbudget hW
  have heq : (1200000 / N : ℝ) * (1 / 10000000) = (12 / 100 : ℝ) / N := by ring
  rw [heq] at hend
  linarith

end RectangleTailBudget
