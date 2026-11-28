import RectanglePrefix

/-! A coordinate-free certificate for harmonic rectangle layouts built by
placing two smaller layouts side by side or one above the other. The checker
keeps the two grid extents and the set of indices represented by each layout. -/

namespace RectangleExtend
open Mathoverflow34145 Set

def grid : ℕ := 720720000000

def rounded (n : ℕ) : ℕ := (grid + n - 1) / n

private noncomputable def scaleGrid (n : ℕ) : ℝ := n / (grid : ℝ)

private lemma scale_add (a b : ℕ) :
    scaleGrid (a+b) = scaleGrid a + scaleGrid b := by simp [scaleGrid, Nat.cast_add, add_div]

private lemma scale_mono {a b : ℕ} (h : a ≤ b) : scaleGrid a ≤ scaleGrid b :=
  div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)

private lemma enough {n : ℕ} (hn : 0 < n) : 1 / (n : ℝ) ≤ scaleGrid (rounded n) := by
  have hm := Nat.mod_lt (grid+n-1) hn
  have hd := Nat.mod_add_div (grid+n-1) n
  have bound : grid ≤ n * rounded n := by unfold rounded; omega
  apply (div_le_div_iff₀ (by exact_mod_cast hn) (by norm_num [grid] : 0 < (grid : ℝ))).mpr
  rw [one_mul, mul_comm]
  exact_mod_cast bound

structure Block where
  width : ℕ
  height : ℕ
  mask : ℕ
  deriving Repr

def tile (i : ℕ) : Block := ⟨rounded (i+1), rounded (i+2), 2^i⟩

def beside (a b : Block) : Block := ⟨a.width+b.width, max a.height b.height, a.mask ||| b.mask⟩
def above (a b : Block) : Block := ⟨max a.width b.width, a.height+b.height, a.mask ||| b.mask⟩

private def cell (x y : ℝ) (w h : ℕ) : Set (ℝ × ℝ) :=
  Icc x (x+scaleGrid w) ×ˢ Icc y (y+scaleGrid h)

def Realizes (b : Block) : Prop :=
  ∀ x y : ℝ, ∃ f : Configuration,
    (∀ i, b.mask.testBit i = true → (f.rect i).toSet ⊆ cell x y b.width b.height) ∧
    (∀ i j, b.mask.testBit i = true → b.mask.testBit j = true → i ≠ j →
      interior (f.rect i).toSet ∩ interior (f.rect j).toSet = ∅)

private theorem tile_ok (n : ℕ) : Realizes (tile n) := by
  intro x y
  let f : Configuration := {
    rect i := ⟨1/(i+1), 1/(i+2), (x,y), 0⟩
    rect_width _ := rfl
    rect_height _ := rfl }
  refine ⟨f, ?_, ?_⟩
  · intro i hi
    have eq : n = i := by simpa [tile, Nat.testBit_two_pow] using hi
    subst i
    have coord {a d t : ℝ} (d0 : 0 ≤ d) {k : ℕ} (dk : d ≤ scaleGrid k) (ht : t ∈ Icc 0 1) :
        a+d*t ∈ Icc a (a+scaleGrid k) :=
      ⟨by linarith [mul_nonneg d0 ht.1], by linarith [mul_le_of_le_one_right d0 ht.2]⟩
    rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    change 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1 at hp
    simp only [f, rigidMotion, scale, Real.Angle.cos_zero, Real.Angle.sin_zero, mul_one,
      mul_zero, sub_zero, add_zero]
    exact ⟨coord (by positivity) (by simpa [tile] using enough (n := n+1) (by omega)) ⟨hp.1,hp.2.1⟩,
      coord (by positivity) (by simpa [tile] using enough (n := n+2) (by omega)) hp.2.2⟩
  · intro i j hi hj ne
    simp [tile, Nat.testBit_two_pow] at hi hj
    exact (ne (hi.symm.trans hj)).elim

private theorem merge {a b out : Block} (ha : Realizes a) (hb : Realizes b)
    (masks : out.mask = a.mask ||| b.mask) (dx dy : ℝ)
    (fitsA : ∀ x y, cell x y a.width a.height ⊆ cell x y out.width out.height)
    (fitsB : ∀ x y, cell (x+dx) (y+dy) b.width b.height ⊆ cell x y out.width out.height)
    (apart : ∀ x y, Disjoint (interior (cell x y a.width a.height))
      (interior (cell (x+dx) (y+dy) b.width b.height))) : Realizes out := by
  classical
  intro x y
  obtain ⟨f, fin, fsep⟩ := ha x y
  obtain ⟨g, gin, gsep⟩ := hb (x+dx) (y+dy)
  let c : Configuration := {
    rect i := if a.mask.testBit i then f.rect i else g.rect i
    rect_width i := by split <;> simp [Configuration.rect_width]
    rect_height i := by split <;> simp [Configuration.rect_height] }
  have who i (h : out.mask.testBit i = true) : a.mask.testBit i = true ∨ b.mask.testBit i = true := by
    simpa [masks, Nat.testBit_or] using h
  refine ⟨c, ?_, ?_⟩
  · intro i hi
    by_cases h : a.mask.testBit i = true
    · simpa [c,h] using (fin i h).trans (fitsA x y)
    · simpa [c,h] using (gin i ((who i hi).resolve_left h)).trans (fitsB x y)
  · intro i j hi hj ne
    have across (u v : ℕ) (hu : a.mask.testBit u = true) (hv : b.mask.testBit v = true) :
        interior (f.rect u).toSet ∩ interior (g.rect v).toSet = ∅ :=
      Set.disjoint_iff_inter_eq_empty.mp ((apart x y).mono (interior_mono (fin u hu))
        (interior_mono (gin v hv)))
    by_cases ai : a.mask.testBit i = true <;> by_cases aj : a.mask.testBit j = true
    · simpa [c,ai,aj] using fsep i j ai aj ne
    · simpa [c,ai,aj] using across i j ai ((who j hj).resolve_left aj)
    · simpa [c,ai,aj,Set.inter_comm] using across j i aj ((who i hi).resolve_left ai)
    · simpa [c,ai,aj] using gsep i j ((who i hi).resolve_left ai) ((who j hj).resolve_left aj) ne

private lemma cell_sub {x y X Y : ℝ} {w h W H : ℕ}
    (xl : X ≤ x) (xr : x + scaleGrid w ≤ X + scaleGrid W)
    (yl : Y ≤ y) (yr : y + scaleGrid h ≤ Y + scaleGrid H) :
    cell x y w h ⊆ cell X Y W H :=
  Set.prod_mono (Icc_subset_Icc xl xr) (Icc_subset_Icc yl yr)

private lemma scale_nonneg (n : ℕ) : 0 ≤ scaleGrid n := by unfold scaleGrid; positivity

private theorem beside_ok {a b : Block} (ha : Realizes a) (hb : Realizes b) : Realizes (beside a b) := by
  apply merge ha hb rfl (scaleGrid a.width) 0
  · intro x y
    refine cell_sub (le_refl x) ?_ (le_refl y) ?_
    · simp only [beside, scale_add]; linarith [scale_nonneg b.width]
    · exact add_le_add_right (scale_mono (le_max_left ..)) _
  · intro x y
    refine cell_sub (by linarith [scale_nonneg a.width]) ?_ (by simp) ?_
    · simp [beside, scale_add, add_assoc]
    · simpa only [add_zero, beside] using add_le_add_right (scale_mono (le_max_right a.height b.height)) y
  · intro x y
    rw [Set.disjoint_left]
    intro p hp hq
    simp only [cell, interior_prod_eq, interior_Icc, mem_prod, mem_Ioo] at hp hq
    exact lt_asymm hp.1.2 hq.1.1

private theorem above_ok {a b : Block} (ha : Realizes a) (hb : Realizes b) : Realizes (above a b) := by
  apply merge ha hb rfl 0 (scaleGrid a.height)
  · intro x y
    refine cell_sub (le_refl x) ?_ (le_refl y) ?_
    · exact add_le_add_right (scale_mono (le_max_left ..)) _
    · simp only [above, scale_add]; linarith [scale_nonneg b.height]
  · intro x y
    refine cell_sub (by simp) ?_ (by linarith [scale_nonneg a.height]) ?_
    · simpa only [add_zero, above] using add_le_add_right (scale_mono (le_max_right a.width b.width)) x
    · simp [above, scale_add, add_assoc]
  · intro x y
    rw [Set.disjoint_left]
    intro p hp hq
    simp only [cell, interior_prod_eq, interior_Icc, mem_prod, mem_Ioo] at hp hq
    exact lt_asymm hp.2.2 hq.2.1

inductive Plan where
  | leaf (index : ℕ)
  | x (left right : Plan)
  | y (lower upper : Plan)

/-- A contiguous ascending run, with its length stored as the number after the first tile. -/
def run (join : Plan → Plan → Plan) (start : ℕ) : ℕ → Plan
  | 0 => .leaf start
  | n+1 => join (run join start n) (.leaf (start+n+1))
def Plan.bounds : Plan → Block
  | .leaf i => tile i
  | .x l r => beside l.bounds r.bounds
  | .y l r => above l.bounds r.bounds

theorem Plan.sound (plan : Plan) : Realizes plan.bounds := by
  induction plan with
  | leaf i => exact tile_ok i
  | x l r il ir => exact beside_ok il ir
  | y l r il ir => exact above_ok il ir

/-- Check a slicing layout using only its axis decisions and tile indices. -/
theorem Plan.prefix {plan : Plan} {N : ℕ}
    (checked : plan.bounds.width ≤ grid ∧ plan.bounds.height ≤ grid ∧ plan.bounds.mask = 2^N-1)
    {n : ℕ} (hn : n ≤ N) : RectangleLimit.PrefixFits n := by
  obtain ⟨f, hinside, hapart⟩ := plan.sound 0 0
  have bit (i : Fin n) : plan.bounds.mask.testBit i = true := by
    rw [checked.2.2, Nat.testBit_two_pow_sub_one, decide_eq_true_eq]
    exact i.isLt.trans_le hn
  refine ⟨fun i => f.rect i, fun i => f.rect_width i, fun i => f.rect_height i, ?_, ?_⟩
  · intro i
    rw [RectangleLimit.square_as_product]
    have one : scaleGrid grid = 1 := by norm_num [scaleGrid, grid]
    exact (hinside i (bit i)).trans (Set.prod_mono
      (Icc_subset_Icc le_rfl (by simpa [one] using scale_mono checked.1))
      (Icc_subset_Icc le_rfl (by simpa [one] using scale_mono checked.2.1)))
  · intro i j ne
    exact hapart i j (bit i) (bit j) (fun he => ne (Fin.ext he))

end RectangleExtend


