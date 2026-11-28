import Mathlib.Tactic

/-! Round a whole batch toward a common corner of a monotone gap. Coordinates
are measured from that corner, in units of the mesh on each axis. The widths
and heights of the batch can be different integer multiples of these units.
The wall of the gap can have arbitrary real coordinates. -/

namespace RectangleGapGrid

variable {ι : Type*}

/-- The predicate says where the far corner of a rectangle may lie.
Admissibility of all points between that corner and the origin follows
from this downward-closure condition. -/
def DownClosed (gap : ℝ → ℝ → Prop) : Prop :=
  ∀ ⦃x y X Y⦄, 0 ≤ x → 0 ≤ y → x ≤ X → y ≤ Y → gap X Y → gap x y

def Fits (gap : ℝ → ℝ → Prop) (w h : ι → ℕ) (x y : ι → ℝ) : Prop :=
  (∀ i, 0 ≤ x i ∧ 0 ≤ y i ∧ gap (x i + w i) (y i + h i)) ∧
  ∀ i j, i ≠ j →
    x i + w i ≤ x j ∨ x j + w j ≤ x i ∨
    y i + h i ≤ y j ∨ y j + h j ≤ y i

private theorem floor_apart {x y : ℝ} (d : ℕ) (hx : 0 ≤ x)
    (hxy : x + d ≤ y) : (⌊x⌋₊ : ℝ) + d ≤ ⌊y⌋₊ := by
  have h : ⌊x⌋₊ + d ≤ ⌊y⌋₊ := by
    apply Nat.le_floor
    push_cast
    exact (add_le_add_left (Nat.floor_le hx) _).trans hxy
  exact_mod_cast h

/-- All the pieces can be snapped to the same mesh simultaneously. -/
theorem fits_iff_grid (gap : ℝ → ℝ → Prop) (down : DownClosed gap)
    (w h : ι → ℕ) :
    (∃ x y, Fits gap w h x y) ↔
    ∃ X Y : ι → ℕ, Fits gap w h (fun i => X i) (fun i => Y i) := by
  constructor
  · rintro ⟨x, y, inside, sep⟩
    refine ⟨fun i => ⌊x i⌋₊, fun i => ⌊y i⌋₊, ?_, ?_⟩
    · intro i
      obtain ⟨hx, hy, hg⟩ := inside i
      refine ⟨by positivity, by positivity, down (by positivity) (by positivity) ?_ ?_ hg⟩
      · exact add_le_add_left (Nat.floor_le hx) _
      · exact add_le_add_left (Nat.floor_le hy) _
    · intro i j hij
      rcases sep i j hij with h₁ | h₂ | h₃ | h₄
      · exact Or.inl (floor_apart (w i) (inside i).1 h₁)
      · exact Or.inr (Or.inl (floor_apart (w j) (inside j).1 h₂))
      · exact Or.inr (Or.inr (Or.inl (floor_apart (h i) (inside i).2.1 h₃)))
      · exact Or.inr (Or.inr (Or.inr (floor_apart (h j) (inside j).2.1 h₄)))
  · rintro ⟨X, Y, fit⟩
    exact ⟨_, _, fit⟩

/-- Congruent unit slots in a bounded L, in grid units. In reflected
coordinates a slot belongs to the left arm, the bottom arm, or both. -/
def cells (cols rows left bottom : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range left ×ˢ Finset.range rows) ∪
    (Finset.range cols ×ˢ Finset.range bottom)

theorem count_cells (cols rows left bottom : ℕ) (hl : left ≤ cols)
    (hb : bottom ≤ rows) :
    (cells cols rows left bottom).card + left * bottom = left * rows + cols * bottom := by
  let A := Finset.range left ×ˢ Finset.range rows
  let B := Finset.range cols ×ˢ Finset.range bottom
  have hi : A ∩ B = Finset.range left ×ˢ Finset.range bottom := by
    ext p
    simp only [A, B, Finset.mem_inter, Finset.mem_product, Finset.mem_range]
    omega
  have h := Finset.card_union_add_card_inter A B
  rw [hi] at h
  simpa [cells, A, B, Finset.card_product] using h

/-- If the integer anchors for unit slots have been enumerated, their count
is the exact capacity among all real placements. -/
theorem slot_capacity (gap : ℝ → ℝ → Prop) (down : DownClosed gap)
    (slots : Finset (ℕ × ℕ))
    (mem : ∀ u v : ℕ, (u,v) ∈ slots ↔ gap (u + 1) (v + 1)) (n : ℕ) :
    (∃ x y, Fits gap (fun _ : Fin n => 1) (fun _ => 1) x y) ↔ n ≤ slots.card := by
  classical
  rw [fits_iff_grid gap down]
  constructor
  · rintro ⟨X, Y, inside, sep⟩
    let f : Fin n → slots := fun i => ⟨(X i, Y i), (mem _ _).2 (by simpa using (inside i).2.2)⟩
    have hinj : Function.Injective f := by
      intro i j he
      have hx : X i = X j := congrArg (fun k : slots => k.val.1) he
      have hy : Y i = Y j := congrArg (fun k : slots => k.val.2) he
      by_contra hij
      have := sep i j hij
      simp [hx, hy] at this
      norm_num at this
    simpa using Fintype.card_le_of_injective f hinj
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card (Fin n) ≤ Fintype.card slots by simpa using h)
    refine ⟨fun i => (f i).val.1, fun i => (f i).val.2, ?_, ?_⟩
    · intro i
      exact ⟨by positivity, by positivity, by simpa using (mem _ _).1 (f i).property⟩
    · intro i j hij
      have hne : (f i).val ≠ (f j).val := by
        intro he
        exact hij (f.injective (Subtype.ext he))
      have heq : (f i).val.1 ≠ (f j).val.1 ∨ (f i).val.2 ≠ (f j).val.2 := by
        by_contra! he
        exact hne (Prod.ext he.1 he.2)
      dsimp
      simp only [Nat.cast_one]
      exact_mod_cast (show (f i).val.1 + 1 ≤ (f j).val.1 ∨
        (f j).val.1 + 1 ≤ (f i).val.1 ∨ (f i).val.2 + 1 ≤ (f j).val.2 ∨
        (f j).val.2 + 1 ≤ (f i).val.2 by omega)

/-- The L in the eight-tile example has outer sides 3 in ninths.
Its two arms extend 12/7 and 3/2 units into the square. -/
theorem five_slots :
    (∃ x y, Fits (fun u v => u ≤ 3 ∧ v ≤ 3 ∧ (u ≤ 12/7 ∨ v ≤ 3/2))
      (fun _ : Fin 5 => 1) (fun _ => 1) x y) ∧
    ¬ (∃ x y, Fits (fun u v => u ≤ 3 ∧ v ≤ 3 ∧ (u ≤ 12/7 ∨ v ≤ 3/2))
      (fun _ : Fin 6 => 1) (fun _ => 1) x y) := by
  let gap := fun (u v : ℝ) => u ≤ 3 ∧ v ≤ 3 ∧ (u ≤ 12/7 ∨ v ≤ 3/2)
  have down : DownClosed gap := by
    rintro x y X Y _ _ hx hy ⟨hX,hY,ha|hb⟩
    · exact ⟨hx.trans hX, hy.trans hY, Or.inl (hx.trans ha)⟩
    · exact ⟨hx.trans hX, hy.trans hY, Or.inr (hy.trans hb)⟩
  have mem : ∀ u v : ℕ, (u,v) ∈ cells 3 3 1 1 ↔ gap (u + 1) (v + 1) := by
    intro u v
    simp only [cells, gap, Finset.mem_union, Finset.mem_product, Finset.mem_range]
    constructor
    · rintro (⟨hu,hv⟩ | ⟨hu,hv⟩)
      · have : u = 0 := by omega
        have hv' : (v : ℝ) ≤ 2 := by exact_mod_cast (show v ≤ 2 by omega)
        subst u
        norm_num
        linarith
      · have : v = 0 := by omega
        have hu' : (u : ℝ) ≤ 2 := by exact_mod_cast (show u ≤ 2 by omega)
        subst v
        norm_num
        linarith
    · rintro ⟨hu,hv,ha|hb⟩
      · left
        exact ⟨by exact_mod_cast (show (u : ℝ) < 1 by linarith),
          by exact_mod_cast (show (v : ℝ) < 3 by linarith)⟩
      · right
        exact ⟨by exact_mod_cast (show (u : ℝ) < 3 by linarith),
          by exact_mod_cast (show (v : ℝ) < 1 by linarith)⟩
  change (∃ x y, Fits gap _ _ x y) ∧ ¬ (∃ x y, Fits gap _ _ x y)
  rw [slot_capacity gap down _ mem 5, slot_capacity gap down _ mem 6]
  decide

end RectangleGapGrid
