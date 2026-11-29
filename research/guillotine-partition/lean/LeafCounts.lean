import Guillotine
import Mathlib.Tactic.Linarith

/-! Unrestricted complete saw trees and physical piece counts for each panel. -/

namespace VolCase

/-- Cuts are strict and span the whole current piece. No split budget is imposed.
    Every terminal piece must lie in an input panel. -/
inductive SawTree (ps : List (Rect ℝ)) : Rect ℝ → Type
  | leaf {r p} (hp : p ∈ ps) (h : p.contains r) : SawTree ps r
  | vertical {r} (x : ℝ) (hl : r.left < x) (hr : x < r.right)
      (a : SawTree ps (r.leftOf x)) (b : SawTree ps (r.rightOf x)) : SawTree ps r
  | horizontal {r} (y : ℝ) (hb : r.bottom < y) (ht : y < r.top)
      (a : SawTree ps (r.below y)) (b : SawTree ps (r.above y)) : SawTree ps r

namespace SawTree

/-- Count the terminal pieces that meet the interior of the selected panel
    in positive area. -/
noncomputable def count {ps : List (Rect ℝ)} {r : Rect ℝ} (t : SawTree ps r)
    (p : Rect ℝ) : ℕ :=
  match t with
  | @leaf _ r _ _ _ => if p.overlaps r then 1 else 0
  | vertical _ _ _ a b => a.count p + b.count p
  | horizontal _ _ _ a b => a.count p + b.count p

theorem count_pos {ps : List (Rect ℝ)} {r p : Rect ℝ} (t : SawTree ps r)
    (hp : p.pos) (ho : p.overlaps r) : 0 < t.count p := by
  obtain ⟨hx, hy⟩ := hp
  induction t with
  | leaf _ _ => simp [count, ho]
  | @vertical r x hl hr a b ia ib =>
    obtain ⟨h1, h2, h3, h4⟩ := ho
    by_cases h : p.left < x
    · have z := ia ⟨h,h2,h3,h4⟩
      simp only [count]
      omega
    · have z := ib ⟨h1,lt_of_le_of_lt (le_of_not_gt h) hx,h3,h4⟩
      simp only [count]
      omega
  | @horizontal r y hb ht a b ia ib =>
    obtain ⟨h1, h2, h3, h4⟩ := ho
    by_cases h : p.bottom < y
    · have z := ia ⟨h1,h2,h,h4⟩
      simp only [count]
      omega
    · have z := ib ⟨h1,h2,h3,lt_of_le_of_lt (le_of_not_gt h) hy⟩
      simp only [count]
      omega

private theorem child_bound {r a p : Rect ℝ} {m n : ℕ}
    (h : m + n ≤ if r.contains p then 2 else 1)
    (opposite : r.contains p → ¬ a.contains p → 0 < n) :
    m ≤ if a.contains p then 2 else 1 := by
  by_cases hr : r.contains p <;> by_cases ha : a.contains p <;>
    simp [hr, ha] at * <;> omega

private theorem pos_other_vertical {r p : Rect ℝ} (x : ℝ) (hp : p.pos)
    (hr : r.contains p) :
    (¬ (r.leftOf x).contains p → p.overlaps (r.rightOf x)) ∧
    (¬ (r.rightOf x).contains p → p.overlaps (r.leftOf x)) := by
  rcases hp with ⟨px,py⟩
  rcases hr with ⟨hl,hr,hb,ht⟩
  simp only [Rect.contains, Rect.overlaps, Rect.leftOf, Rect.rightOf, hl, hr, hb, ht,
    true_and, and_true, not_le]
  constructor <;> intro h <;> repeat' first | constructor | assumption | linarith

private theorem pos_other_horizontal {r p : Rect ℝ} (y : ℝ) (hp : p.pos)
    (hr : r.contains p) :
    (¬ (r.below y).contains p → p.overlaps (r.above y)) ∧
    (¬ (r.above y).contains p → p.overlaps (r.below y)) := by
  rcases hp with ⟨px,py⟩
  rcases hr with ⟨hl,hr,hb,ht⟩
  simp only [Rect.contains, Rect.overlaps, Rect.below, Rect.above, hl, hr, hb, ht,
    true_and, and_true, not_le]
  constructor <;> intro h <;> repeat' first | constructor | assumption | linarith

private theorem safe_of_budget {ps : List (Rect ℝ)} {r a b : Rect ℝ}
    (A : SawTree ps a) (B : SawTree ps b) (hp : ∀ p ∈ ps, p.pos)
    (budget : ∀ p ∈ ps, A.count p + B.count p ≤ if r.contains p then 2 else 1) :
    Safe ps r a b := by
  intro p hmem ha hb
  by_contra h
  have u := budget p hmem
  simp only [if_neg h] at u
  have hA := A.count_pos (hp p hmem) ha
  have hB := B.count_pos (hp p hmem) hb
  omega

private theorem cuts_of_local_budget {ps : List (Rect ℝ)} {r : Rect ℝ}
    (t : SawTree ps r) (hp : ∀ p ∈ ps, p.pos)
    (budget : ∀ p ∈ ps, t.count p ≤ if r.contains p then 2 else 1) : Cuts ps r := by
  induction t with
  | leaf hmem hcon => exact .leaf hmem hcon
  | @vertical r x hl hr a b ia ib =>
    simp only [count] at budget
    refine .vertical x hl hr (safe_of_budget a b hp budget) (ia ?_) (ib ?_)
    · intro p hmem
      apply child_bound (budget p hmem)
      exact fun h h' => b.count_pos (hp p hmem) ((pos_other_vertical x (hp p hmem) h).1 h')
    · intro p hmem
      apply child_bound (r := r) (n := a.count p) (by rw [Nat.add_comm]; exact budget p hmem)
      exact fun h h' => a.count_pos (hp p hmem) ((pos_other_vertical x (hp p hmem) h).2 h')
  | @horizontal r y hb ht a b ia ib =>
    simp only [count] at budget
    refine .horizontal y hb ht (safe_of_budget a b hp budget) (ia ?_) (ib ?_)
    · intro p hmem
      apply child_bound (budget p hmem)
      exact fun h h' => b.count_pos (hp p hmem) ((pos_other_horizontal y (hp p hmem) h).1 h')
    · intro p hmem
      apply child_bound (r := r) (n := a.count p) (by rw [Nat.add_comm]; exact budget p hmem)
      exact fun h h' => a.count_pos (hp p hmem) ((pos_other_horizontal y (hp p hmem) h).2 h')

/-- A literal two-piece limit on the final saw job implies the local safety
    rule used by the finite rejection certificate. -/
theorem cuts_of_two {ps : List (Rect ℝ)} {r : Rect ℝ}
    (t : SawTree ps r) (layout : IsPartition r ps)
    (h : ∀ p ∈ ps, t.count p ≤ 2) : Cuts ps r := by
  apply cuts_of_local_budget t (fun p hm => (layout.2.1 p hm).1)
  intro p hm
  simpa only [if_pos (layout.2.1 p hm).2] using h p hm

/-- Every complete cutting plan on a refuted layout leaves at least three
    pieces of some original panel. The offending panel can depend on the plan. -/
theorem exists_three {ps : List (Rect ℝ)} {r : Rect ℝ}
    (layout : IsPartition r ps) (impossible : ¬ Cuts ps r) (t : SawTree ps r) :
    ∃ p ∈ ps, 3 ≤ t.count p := by
  by_contra! h
  apply impossible (t.cuts_of_two layout ?_)
  intro p hm
  exact Nat.le_of_lt_succ (h p hm)

end SawTree
end VolCase
