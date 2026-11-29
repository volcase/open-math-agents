import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.NormNum

/-!
# Guillotine cuts with a one-split budget for each original panel

Upward and rightward coordinates increase. Rectangles have positive dimensions in
a partition. Contact only along an edge or at a corner is never an overlap.
-/

namespace VolCase

structure Rect (α : Type*) where
  left : α
  right : α
  bottom : α
  top : α
  deriving DecidableEq, Repr

namespace Rect

variable {α β : Type*}

def pos [LT α] (a : Rect α) : Prop := a.left < a.right ∧ a.bottom < a.top

def contains [LE α] (a b : Rect α) : Prop :=
  a.left ≤ b.left ∧ b.right ≤ a.right ∧ a.bottom ≤ b.bottom ∧ b.top ≤ a.top

def overlaps [LT α] (a b : Rect α) : Prop :=
  a.left < b.right ∧ b.left < a.right ∧ a.bottom < b.top ∧ b.bottom < a.top

instance [LinearOrder α] (a b : Rect α) : Decidable (a.contains b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

instance [LinearOrder α] (a b : Rect α) : Decidable (a.overlaps b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def map (f g : α → β) (a : Rect α) : Rect β :=
  ⟨f a.left, f a.right, g a.bottom, g a.top⟩

def leftOf (a : Rect α) (x : α) : Rect α := {a with right := x}
def rightOf (a : Rect α) (x : α) : Rect α := {a with left := x}
def below (a : Rect α) (y : α) : Rect α := {a with top := y}
def above (a : Rect α) (y : α) : Rect α := {a with bottom := y}

theorem map_contains [LinearOrder α] [LinearOrder β] {f g : α → β}
    (hf : Monotone f) (hg : Monotone g) {a b : Rect α} (h : a.contains b) :
    (a.map f g).contains (b.map f g) :=
  ⟨hf h.1, hf h.2.1, hg h.2.2.1, hg h.2.2.2⟩

theorem overlaps_of_map [LinearOrder α] [LinearOrder β] {f g : α → β}
    (hf : Monotone f) (hg : Monotone g) {a b : Rect α}
    (h : (a.map f g).overlaps (b.map f g)) : a.overlaps b :=
  ⟨hf.reflect_lt h.1, hf.reflect_lt h.2.1, hg.reflect_lt h.2.2.1, hg.reflect_lt h.2.2.2⟩

end Rect

variable {α β : Type*}

/-- If a cut crosses a panel inside this piece, the piece must still contain the
entire panel. After the first split, every descendant meeting it leaves part of
the panel outside, so neither fragment can be split again. -/
def Safe [LinearOrder α] (panels : List (Rect α)) (piece a b : Rect α) : Prop :=
  ∀ p ∈ panels, p.overlaps a → p.overlaps b → piece.contains p

instance [LinearOrder α] (panels : List (Rect α)) (piece a b : Rect α) :
    Decidable (Safe panels piece a b) := by
  unfold Safe
  infer_instance

/-- A complete cutting tree. Leaves must fit inside a single original panel.
Each interior node is one strict full-width or full-height cut. -/
inductive Cuts [LinearOrder α] (panels : List (Rect α)) : Rect α → Prop
  | leaf {r p} (hp : p ∈ panels) (h : p.contains r) : Cuts panels r
  | vertical {r} (x : α) (hl : r.left < x) (hr : x < r.right)
      (hs : Safe panels r (r.leftOf x) (r.rightOf x))
      (a : Cuts panels (r.leftOf x)) (b : Cuts panels (r.rightOf x)) : Cuts panels r
  | horizontal {r} (y : α) (hb : r.bottom < y) (ht : y < r.top)
      (hs : Safe panels r (r.below y) (r.above y))
      (a : Cuts panels (r.below y)) (b : Cuts panels (r.above y)) : Cuts panels r

private theorem map_safe [LinearOrder α] [LinearOrder β] {f g : α → β}
    (hf : Monotone f) (hg : Monotone g) {ps : List (Rect α)} {r a b : Rect α}
    (hs : Safe ps r a b) :
    Safe (ps.map (Rect.map f g)) (r.map f g) (a.map f g) (b.map f g) := by
  intro q hq hqa hqb
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hq
  exact Rect.map_contains hf hg (hs p hp (Rect.overlaps_of_map hf hg hqa)
    (Rect.overlaps_of_map hf hg hqb))

/-- Snapping both coordinates by any nondecreasing maps preserves feasibility.
If a cut snaps to a side of the piece, the other child's image is the whole piece.
The statement also handles degenerate images, which are discarded by its caller. -/
theorem Cuts.map [LinearOrder α] [LinearOrder β] {f g : α → β}
    (hf : Monotone f) (hg : Monotone g) {ps : List (Rect α)} {r : Rect α}
    (h : Cuts ps r) : Cuts (ps.map (Rect.map f g)) (r.map f g) := by
  induction h with
  | leaf hp hc =>
    exact .leaf (List.mem_map_of_mem hp) (Rect.map_contains hf hg hc)
  | @vertical r x hl hr hs _ _ ia ib =>
    rcases lt_or_eq_of_le (hf hl.le) with hl' | e
    · rcases lt_or_eq_of_le (hf hr.le) with hr' | e
      · exact .vertical (f x) hl' hr' (map_safe hf hg hs) ia ib
      · simpa [Rect.map, Rect.leftOf, e] using ia
    · simpa [Rect.map, Rect.rightOf, ← e] using ib
  | @horizontal r y hb ht hs _ _ ia ib =>
    rcases lt_or_eq_of_le (hg hb.le) with hb' | e
    · rcases lt_or_eq_of_le (hg ht.le) with ht' | e
      · exact .horizontal (g y) hb' ht' (map_safe hf hg hs) ia ib
      · simpa [Rect.map, Rect.below, e] using ia
    · simpa [Rect.map, Rect.above, ← e] using ib

def asReal (a : Rect ℕ) : Rect ℝ := a.map Nat.cast Nat.cast

/-- Every real solution of a natural-coordinate layout gives an integer solution.
The converse follows from the same mapping theorem applied to the inclusion. -/
theorem integer_iff_real {ps : List (Rect ℕ)} {r : Rect ℕ} :
    Cuts ps r ↔ Cuts (ps.map asReal) (asReal r) := by
  constructor
  · exact Cuts.map (f := (Nat.cast : ℕ → ℝ)) (g := (Nat.cast : ℕ → ℝ))
      (fun _ _ h => Nat.cast_le.mpr h) (fun _ _ h => Nat.cast_le.mpr h)
  · intro h
    have hm : Monotone (Nat.floor : ℝ → ℕ) := fun _ _ h => Nat.floor_le_floor h
    have hs (a : Rect ℕ) : Rect.map Nat.floor Nat.floor (asReal a) = a := by
      cases a; simp [asReal, Rect.map]
    simpa [List.map_map, Function.comp_def, hs] using h.map hm hm

/-- A geometric tiling uses closed rectangles for coverage and disjoint interiors
for separation. The four inequalities in `contains` concern full rectangles. -/
def IsPartition (s : Rect ℝ) (ps : List (Rect ℝ)) : Prop :=
  s.pos ∧ (∀ p ∈ ps, p.pos ∧ s.contains p) ∧ ps.Pairwise (fun p q => ¬ p.overlaps q) ∧
  ∀ x y : ℝ, s.left ≤ x → x ≤ s.right → s.bottom ≤ y → y ≤ s.top →
    ∃ p ∈ ps, p.left ≤ x ∧ x ≤ p.right ∧ p.bottom ≤ y ∧ y ≤ p.top

/-- The universal assertion asked in MathOverflow question 379390. -/
def UniversalAssertion : Prop := ∀ s ps, IsPartition s ps → Cuts ps s

/-- A natural-coordinate sheet with its lower-left corner at the origin. -/
def sheet (w h : ℕ) : Rect ℕ := ⟨0, w, 0, h⟩

def cell (i j : ℕ) : Rect ℕ := ⟨i, i+1, j, j+1⟩

instance [LinearOrder α] (r : Rect α) : Decidable r.pos :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- A finite tiling certificate. Coverage includes every closed unit square. -/
def TileCheck (w h : ℕ) (ps : List (Rect ℕ)) : Prop :=
  0 < w ∧ 0 < h ∧ (∀ p ∈ ps, p.pos ∧ (sheet w h).contains p) ∧
  ps.Pairwise (fun p q => ¬ p.overlaps q) ∧
  ∀ i ∈ List.range w, ∀ j ∈ List.range h, ∃ p ∈ ps, p.contains (cell i j)

instance (w h : ℕ) (ps : List (Rect ℕ)) : Decidable (TileCheck w h ps) := by
  unfold TileCheck
  infer_instance

private theorem cell_cover {n : ℕ} (hn : 0 < n) {x : ℝ} (hx : 0 ≤ x) (hu : x ≤ n) :
    ∃ i : ℕ, i < n ∧ (i : ℝ) ≤ x ∧ x ≤ (i+1 : ℕ) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : (n : ℝ) ≤ x
    · exact ⟨n, Nat.lt_succ_self _, h, hu⟩
    · have hl : x < n := lt_of_not_ge h
      have hn' : 0 < n := by exact_mod_cast hx.trans_lt hl
      obtain ⟨i, hi, hs⟩ := ih hn' hl.le
      exact ⟨i, Nat.lt_succ_of_lt hi, hs⟩

theorem partition_of_tileCheck {w h : ℕ} {ps : List (Rect ℕ)} (hc : TileCheck w h ps) :
    IsPartition (asReal (sheet w h)) (ps.map asReal) := by
  obtain ⟨hw, hh, hpan, hdis, hcov⟩ := hc
  have hm : Monotone (Nat.cast : ℕ → ℝ) := fun _ _ h => Nat.cast_le.mpr h
  refine ⟨⟨Nat.cast_lt.mpr hw, Nat.cast_lt.mpr hh⟩, ?_, ?_, ?_⟩
  · intro q hq
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hq
    obtain ⟨hpos, hcon⟩ := hpan p hp
    exact ⟨⟨Nat.cast_lt.mpr hpos.1, Nat.cast_lt.mpr hpos.2⟩, Rect.map_contains hm hm hcon⟩
  · exact List.Pairwise.map _ (fun _ _ h h' => h (Rect.overlaps_of_map hm hm h')) hdis
  · intro x y hxl hxr hyb hyt
    obtain ⟨i, hi, hil, hir⟩ := cell_cover hw (by simpa [sheet, asReal, Rect.map] using hxl) hxr
    obtain ⟨j, hj, hjb, hjt⟩ := cell_cover hh (by simpa [sheet, asReal, Rect.map] using hyb) hyt
    obtain ⟨p, hp, hpij⟩ := hcov i (List.mem_range.mpr hi) j (List.mem_range.mpr hj)
    exact ⟨asReal p, List.mem_map_of_mem hp, (hm hpij.1).trans hil, hir.trans (hm hpij.2.1),
      (hm hpij.2.2.1).trans hjb, hjt.trans (hm hpij.2.2.2)⟩

/-- The verifier accepts a set of losing pieces. For every possible first cut,
either the cut already splits a spent panel or a child belongs to the set. -/
def LossCheck (ps : List (Rect ℕ)) (lost : Rect ℕ → Bool) (r : Rect ℕ) : Prop :=
  (∀ p ∈ ps, ¬ p.contains r) ∧
  (∀ x ∈ List.range r.right, r.left < x → Safe ps r (r.leftOf x) (r.rightOf x) →
    lost (r.leftOf x) = true ∨ lost (r.rightOf x) = true) ∧
  (∀ y ∈ List.range r.top, r.bottom < y → Safe ps r (r.below y) (r.above y) →
    lost (r.below y) = true ∨ lost (r.above y) = true)

instance (ps : List (Rect ℕ)) (lost : Rect ℕ → Bool) (r : Rect ℕ) :
    Decidable (LossCheck ps lost r) := by
  unfold LossCheck
  infer_instance

/-- Boolean form for fast replay. Checking a losing child first avoids the panel
scan for a cut that already has a certified failing continuation. -/
def lossTest (ps : List (Rect ℕ)) (lost : Rect ℕ → Bool) (r : Rect ℕ) : Bool :=
  ps.all (fun p => !decide (p.contains r)) &&
  (List.range r.right).all (fun x =>
    !(decide (r.left < x)) || lost (r.leftOf x) || lost (r.rightOf x) ||
    ps.any (fun p => decide (p.overlaps (r.leftOf x)) && decide (p.overlaps (r.rightOf x)) &&
      !decide (r.contains p))) &&
  (List.range r.top).all (fun y =>
    !(decide (r.bottom < y)) || lost (r.below y) || lost (r.above y) ||
    ps.any (fun p => decide (p.overlaps (r.below y)) && decide (p.overlaps (r.above y)) &&
      !decide (r.contains p)))

theorem lossCheck_of_test {ps : List (Rect ℕ)} {lost : Rect ℕ → Bool} {r : Rect ℕ}
    (h : lossTest ps lost r = true) : LossCheck ps lost r := by
  simp only [lossTest, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_false_iff_not, List.any_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1.1, ?_, ?_⟩
  · intro x hx hlo hs
    rcases h.1.2 x hx with (((hn | ha) | hb) | ⟨p, hp, ⟨hl, hr⟩, hbad⟩)
    · exact (hn hlo).elim
    · exact Or.inl ha
    · exact Or.inr hb
    · exact (hbad (hs p hp hl hr)).elim
  · intro y hy hlo hs
    rcases h.2 y hy with (((hn | ha) | hb) | ⟨p, hp, ⟨hl, hr⟩, hbad⟩)
    · exact (hn hlo).elim
    · exact Or.inl ha
    · exact Or.inr hb
    · exact (hbad (hs p hp hl hr)).elim

theorem no_cuts_of_lossCheck {ps : List (Rect ℕ)} {lost : Rect ℕ → Bool}
    (hc : ∀ r, lost r = true → LossCheck ps lost r) {r : Rect ℕ}
    (hr : lost r = true) : ¬ Cuts ps r := by
  intro success
  induction success with
  | leaf hp h => exact (hc _ hr).1 _ hp h
  | vertical x hl hu hs _ _ ia ib =>
    rcases (hc _ hr).2.1 x (List.mem_range.mpr hu) hl hs with ha | hb
    · exact ia ha
    · exact ib hb
  | horizontal y hl hu hs _ _ ia ib =>
    rcases (hc _ hr).2.2 y (List.mem_range.mpr hu) hl hs with ha | hb
    · exact ia ha
    · exact ib hb

/-- Replay one left-coordinate slice of a finite array of losing boxes. -/
def planeTest (n : ℕ) (ps : List (Rect ℕ)) (bad : Rect ℕ → Bool) (x : ℕ) : Bool :=
  (List.range n).all fun z => (List.range n).all fun y => (List.range n).all fun w =>
    let r : Rect ℕ := ⟨x,z,y,w⟩
    !bad r || lossTest ps bad r

theorem lossCheck_of_planes {n : ℕ} {ps : List (Rect ℕ)} {bad : Rect ℕ → Bool}
    (bound : ∀ r, bad r = true → r.left < n ∧ r.right < n ∧ r.bottom < n ∧ r.top < n)
    (planes : ∀ x, x < n → planeTest n ps bad x = true)
    (r : Rect ℕ) (hr : bad r = true) : LossCheck ps bad r := by
  obtain ⟨hl, hz, hb, ht⟩ := bound r hr
  have h := planes r.left hl
  simp only [planeTest, List.all_eq_true, List.mem_range] at h
  apply lossCheck_of_test
  simpa [hr] using h r.right hz r.bottom hb r.top ht

/-- Local form for a certificate stored as a directed acyclic graph. The generator
lists just one already-refuted child for each safe cut, with duplicates removed. -/
theorem no_cuts_of_children {ps : List (Rect ℕ)} {children : List (Rect ℕ)} {r : Rect ℕ}
    (hc : LossCheck ps (fun s => children.contains s) r)
    (hh : ∀ s ∈ children, ¬ Cuts ps s) : ¬ Cuts ps r := by
  intro success
  cases success with
  | leaf hp h => exact hc.1 _ hp h
  | vertical x hl hu hs a b =>
    rcases hc.2.1 x (List.mem_range.mpr hu) hl hs with ha | hb
    · exact hh _ (List.contains_iff_mem.mp ha) a
    · exact hh _ (List.contains_iff_mem.mp hb) b
  | horizontal y hl hu hs a b =>
    rcases hc.2.2 y (List.mem_range.mpr hu) hl hs with ha | hb
    · exact hh _ (List.contains_iff_mem.mp ha) a
    · exact hh _ (List.contains_iff_mem.mp hb) b

theorem disproof_of_checks {w h : ℕ} {ps : List (Rect ℕ)} {lost : Rect ℕ → Bool}
    (ht : TileCheck w h ps) (hc : ∀ r, lost r = true → LossCheck ps lost r)
    (hs : lost (sheet w h) = true) : ¬ UniversalAssertion := by
  intro h
  exact no_cuts_of_lossCheck hc hs (integer_iff_real.mpr
    (h _ _ (partition_of_tileCheck ht)))

end VolCase
