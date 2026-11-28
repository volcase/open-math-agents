import RectangleStaggeredIndex

/-! Four distinct harmonic tiles in one prescribed harmonic rectangle.
The local construction includes both members of the later sibling pair. -/

namespace RectangleStaggeredCell

noncomputable def side (k : ℕ) : ℝ := 1 / (k : ℝ)

structure Tile where
  index : ℕ
  x : ℝ
  y : ℝ

def Inside (W H : ℝ) (r : Tile) : Prop :=
  0 ≤ r.x ∧ 0 ≤ r.y ∧ r.x + side r.index ≤ W ∧ r.y + side (r.index + 1) ≤ H

/-- A separating horizontal or vertical line between two tile interiors. -/
def Apart (r s : Tile) : Prop :=
  r.x + side r.index ≤ s.x ∨ s.x + side s.index ≤ r.x ∨
  r.y + side (r.index + 1) ≤ s.y ∨ s.y + side (s.index + 1) ≤ r.y

noncomputable def cell (n : ℕ) : List Tile :=
  let k := 2*n
  let D := k*(k+1)
  let a := side k
  let b := side (k+1)
  let f := side D
  let g := side (D+1)
  [⟨k, 0, 0⟩, ⟨k+1, a+f, side (n+1) - side (k+2)⟩,
   ⟨D, a, b-g⟩, ⟨D+1, a, b⟩]

private theorem estimates (n : ℕ) (hn : 0 < n) :
    let k := 2*n
    let D := k*(k+1)
    side k + side D + side (k+1) = side n ∧
    side (D+1) ≤ side D ∧ side (D+1) ≤ side (k+1) ∧
    side (k+1) + side (D+2) ≤ side (n+1) ∧
    side (k+1) - side (D+1) ≤ side (n+1) - side (k+2) := by
  dsimp only
  have h : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn' : (0 : ℝ) < (n : ℝ) := by positivity
  have h2 : (n : ℝ) ≤ (n : ℝ)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr h) hn'.le]
  have h3 : (n : ℝ)^2 ≤ (n : ℝ)^3 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (sq_nonneg (n : ℝ))]
  simp only [side, Nat.cast_ofNat, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · field_simp
    ring
  · apply one_div_le_one_div_of_le (by positivity)
    linarith
  · apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  · field_simp
    nlinarith
  · field_simp
    nlinarith [sq_nonneg ((n : ℝ)^2)]

/-- The two corner tiles and both later tiles all fit, with disjoint interiors. -/
theorem pack_cell (n : ℕ) (hn : 0 < n) :
    (∀ r ∈ cell n, Inside (side n) (side (n+1)) r) ∧ (cell n).Pairwise Apart := by
  let k := 2*n
  let D := k*(k+1)
  obtain ⟨width, hg, hgb, roof, _⟩ := estimates n hn
  change side k + side D + side (k+1) = side n at width
  change side (D+1) ≤ side D at hg
  change side (D+1) ≤ side (k+1) at hgb
  change side (k+1) + side (D+2) ≤ side (n+1) at roof
  have pos (j : ℕ) : 0 ≤ side j := by unfold side; positivity
  have hd : side (k+2) ≤ side (n+1) := by
    apply one_div_le_one_div_of_le (by positivity : (0 : ℝ) < ((n+1 : ℕ) : ℝ))
    exact_mod_cast (show n+1 ≤ k+2 by dsimp [k]; omega)
  change (∀ r ∈ [⟨k,0,0⟩, ⟨k+1, side k + side D, side (n+1) - side (k+2)⟩,
      ⟨D, side k, side (k+1) - side (D+1)⟩, ⟨D+1, side k, side (k+1)⟩],
      Inside (side n) (side (n+1)) r) ∧ _
  constructor
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl <;> dsimp [Inside]
    all_goals refine ⟨?_, ?_, ?_, ?_⟩ <;>
      linarith [pos k, pos (k+1), pos D, pos (D+2)]
  · change ([⟨k,0,0⟩, ⟨k+1, side k + side D, side (n+1) - side (k+2)⟩,
      ⟨D, side k, side (k+1) - side (D+1)⟩, ⟨D+1, side k, side (k+1)⟩] : List Tile).Pairwise Apart
    simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
      forall_eq_or_imp, forall_eq, List.Pairwise.nil, and_true, forall_false, implies_true]
    dsimp [Apart]
    have hf := pos D
    repeat' apply And.intro
    all_goals first | left; linarith | right; left; linarith | right; right; left; linarith

/-- The third tile reaches across the full gap between the corner tiles.
Its lower edge is at or below the lower edge of the upper-right tile. -/
theorem spans_gap (n : ℕ) (hn : 0 < n) :
    let k := 2*n
    let D := k*(k+1)
    side k + side D = side n - side (k+1) ∧
    side (k+1) - side (D+1) ≤ side (n+1) - side (k+2) := by
  obtain ⟨hw, _, _, _, hh⟩ := estimates n hn
  exact ⟨by linarith, hh⟩

theorem cell_indices (n : ℕ) :
    ((cell n).map Tile.index).toFinset = RectangleStaggeredIndex.quadruple n := by
  simp [cell, RectangleStaggeredIndex.quadruple, RectangleStaggeredIndex.B, Nat.mul_assoc]

/-- Every tile after the first has a unique group. That group's prescribed local
placements fit simultaneously in a box with sides 1/n and 1/(n+1). -/
theorem unique_local_group (k : ℕ) (hk : 2 ≤ k) :
    ∃! n, n ∈ RectangleStaggeredIndex.P ∧ k ∈ (cell n).map Tile.index ∧
      (∀ r ∈ cell n, Inside (side n) (side (n+1)) r) ∧ (cell n).Pairwise Apart := by
  obtain ⟨n, ⟨hs, hm⟩, hu⟩ := RectangleStaggeredIndex.tile_owner k hk
  rw [← cell_indices, List.mem_toFinset] at hm
  refine ⟨n, ⟨hs, hm, pack_cell n (RectangleStaggeredIndex.selected_pos hs)⟩, ?_⟩
  rintro m ⟨hsm, hkm, _⟩
  apply hu m
  exact ⟨hsm, by rwa [← cell_indices, List.mem_toFinset]⟩

/-- After the first split both corner regions have height at most 1/4.
If one of them is split again and a corner region gives up the height of R₄,
every tile R₈ through R₁₅ is too tall for that region in either orientation. -/
theorem short_corner {H v : ℝ} (hH : H ≤ 1/4) (hv : 1/5 ≤ v)
    {k : ℕ} (hk : 8 ≤ k) (hlim : k ≤ 15) :
    H-v < side (k+1) ∧ H-v < side k := by
  have hp : 0 < k := by omega
  have hh : (1 : ℝ)/16 ≤ side (k+1) := by
    apply one_div_le_one_div_of_le (by positivity : (0 : ℝ) < ((k+1 : ℕ) : ℝ))
    exact_mod_cast (show k+1 ≤ 16 by omega)
  have hw : side (k+1) ≤ side k := by
    apply one_div_le_one_div_of_le (by positivity : (0 : ℝ) < (k : ℝ))
    exact_mod_cast Nat.le_succ k
  constructor <;> linarith

end RectangleStaggeredCell
