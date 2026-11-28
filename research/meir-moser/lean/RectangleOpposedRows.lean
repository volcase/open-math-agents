import Mathlib.Tactic

/-! Two rows of consecutive reciprocal rectangles. The bottom indices increase by
two and the top indices decrease by two. A horizontal shift makes the boundaries
interleave. Equal column numbers have an explicitly quadratic vertical gap. -/

namespace RectangleOpposedRows

open scoped BigOperators

noncomputable def bottomWidth (m j : ℕ) : ℝ := 1 / ((m : ℝ) + 2*j)
noncomputable def topWidth (m k j : ℕ) : ℝ := 1 / ((m : ℝ) + 2*k - 1 - 2*j)
noncomputable def bottomHeight (m j : ℕ) : ℝ := 1 / ((m : ℝ) + 2*j + 1)
noncomputable def topHeight (m k j : ℕ) : ℝ := 1 / ((m : ℝ) + 2*k - 2*j)
noncomputable def height (m k : ℕ) : ℝ := 1 / ((m : ℝ) + 1) + 1 / ((m : ℝ) + 2*k)
noncomputable def shift (m k : ℕ) : ℝ := 2 * (k : ℝ)^2 / (m : ℝ)^2
noncomputable def rowLeft (w : ℕ → ℝ) (j : ℕ) : ℝ := ∑ i ∈ Finset.range j, w i

/-- The lower row uses the even offsets and the upper row the odd offsets
in reverse. In both cases these are the original, unrotated tile dimensions. -/
theorem row_dimensions (m k j : ℕ) (hj : j < k) :
    let b := m+2*j
    let t := m+2*(k-1-j)+1
    (bottomWidth m j = 1/(b:ℝ) ∧ bottomHeight m j = 1/((b:ℝ)+1)) ∧
    (topWidth m k j = 1/(t:ℝ) ∧ topHeight m k j = 1/((t:ℝ)+1)) := by
  have hs : (↑(k-1-j):ℝ) = (k:ℝ)-1-j := by
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
    norm_num
  dsimp only
  unfold bottomWidth bottomHeight topWidth topHeight
  push_cast
  rw [hs]
  constructor <;> constructor <;> ring

theorem covers_batch (m k i : ℕ) (lo : m ≤ i) (hi : i < m+2*k) :
    ∃ j < k, i = m+2*j ∨ i = m+2*(k-1-j)+1 := by
  by_cases even : (i-m)%2 = 0
  · exact ⟨(i-m)/2, by omega, Or.inl (by omega)⟩
  · exact ⟨k-1-(i-m)/2, by omega, Or.inr (by omega)⟩

private theorem matched_real {M K J : ℝ} (hM : 0 < M) (hK : 1 ≤ K)
    (hJ : 0 ≤ J) (hJK : J + 1 ≤ K) :
    let S := 2*M + 2*K + 1
    let g := (1/(M+1) + 1/(M+2*K)) - (1/(M+2*J+1) + 1/(M+2*K-2*J))
    g = 2*S*J*(2*K-1-2*J) /
      ((M+1)*(M+2*K)*(M+2*J+1)*(M+2*K-2*J)) ∧
      0 ≤ g ∧ g ≤ 2*K^2/M^3 := by
  dsimp only
  have ha : 0 < M+2*J+1 := by linarith
  have hb : 0 < M+2*K-2*J := by linarith
  have hc : 0 < M+1 := by linarith
  have hd : 0 < M+2*K := by linarith
  have hs : 0 < 2*M+2*K+1 := by linarith
  have eqn : (1/(M+1) + 1/(M+2*K)) - (1/(M+2*J+1) + 1/(M+2*K-2*J))
      = 2*(2*M+2*K+1)*J*(2*K-1-2*J) /
        ((M+1)*(M+2*K)*(M+2*J+1)*(M+2*K-2*J)) := by
    field_simp
    ring
  refine ⟨eqn, ?_, ?_⟩
  · rw [eqn]
    have : 0 ≤ 2*K-1-2*J := by linarith
    positivity
  · have am : 4/(2*M+2*K+1) ≤ 1/(M+2*J+1) + 1/(M+2*K-2*J) := by
      rw [div_add_div _ _ ha.ne' hb.ne']
      apply (div_le_div_iff₀ hs (mul_pos ha hb)).2
      nlinarith [sq_nonneg ((M+2*J+1)-(M+2*K-2*J))]
    calc
      _ ≤ (1/(M+1) + 1/(M+2*K)) - 4/(2*M+2*K+1) := by linarith
      _ = (2*K-1)^2 / ((M+1)*(M+2*K)*(2*M+2*K+1)) := by field_simp; ring
      _ ≤ (2*K)^2 / (M*M*(2*M)) := by
        apply div_le_div₀ (by positivity) (by nlinarith) (by positivity)
        gcongr <;> linarith
      _ = 2*K^2/M^3 := by ring

/-- Exact gap between equal-numbered columns and its global upper bound. -/
theorem matched_gap (m k j : ℕ) (hm : 0 < m) (hj : j < k) :
    let g := height m k - (bottomHeight m j + topHeight m k j)
    g = 2*(2*(m:ℝ)+2*k+1)*j*(2*(k:ℝ)-1-2*j) /
      (((m:ℝ)+1)*(m+2*(k:ℝ))*(m+2*(j:ℝ)+1)*(m+2*(k:ℝ)-2*j)) ∧
      0 ≤ g ∧ g ≤ 2*(k:ℝ)^2/(m:ℝ)^3 := by
  apply matched_real (by exact_mod_cast hm)
    (by exact_mod_cast (show 1 ≤ k by omega)) (by positivity)
    (by exact_mod_cast (show j + 1 ≤ k by omega))

/-- The neighboring-column gap adds exactly one reciprocal step of size two. -/
theorem neighboring_gap (m k j : ℕ) (hm : 0 < m) (hj : j+1 < k) :
    let g := height m k - (bottomHeight m (j+1) + topHeight m k j)
    g = (height m k - (bottomHeight m j + topHeight m k j)) +
      2 / (((m:ℝ)+2*j+1)*((m:ℝ)+2*j+3)) ∧
      0 ≤ g ∧ g ≤ 2*(k:ℝ)^2/(m:ℝ)^3 + 2/(m:ℝ)^2 := by
  dsimp only
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  have diff : bottomHeight m j - bottomHeight m (j+1) =
      2 / (((m:ℝ)+2*j+1)*((m:ℝ)+2*j+3)) := by
    unfold bottomHeight
    push_cast
    field_simp; ring
  have base := (matched_gap m k j hm (by omega)).2
  have lim : 2 / (((m:ℝ)+2*j+1)*((m:ℝ)+2*j+3)) ≤ 2/(m:ℝ)^2 := by
    rw [pow_two]
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    gcongr <;> linarith [Nat.cast_nonneg (α := ℝ) j]
  have pos : 0 ≤ 2 / (((m:ℝ)+2*j+1)*((m:ℝ)+2*j+3)) := by positivity
  exact ⟨by linarith, by linarith [base.1], by linarith [base.2]⟩

private theorem prefix_succ (w : ℕ → ℝ) (j : ℕ) :
    rowLeft w (j+1) = rowLeft w j + w j := Finset.sum_range_succ _ _

private theorem prefixes (m k j : ℕ) (hm : 0 < m) (hj : j ≤ k) :
    rowLeft (topWidth m k) j ≤ rowLeft (bottomWidth m) j ∧
    rowLeft (bottomWidth m) j - rowLeft (topWidth m k) j ≤ shift m k := by
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  constructor
  · unfold rowLeft
    rw [← Finset.sum_range_reflect (topWidth m k) j]
    apply Finset.sum_le_sum
    intro i hi
    have hi' := Finset.mem_range.mp hi
    unfold topWidth bottomWidth
    have hcast : (↑(j-1-i) : ℝ) = (j:ℝ)-1-i := by
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
      norm_num
    rw [hcast]
    apply one_div_le_one_div_of_le (by positivity)
    linarith [show (j:ℝ) ≤ k by exact_mod_cast hj]
  · unfold rowLeft
    rw [← Finset.sum_sub_distrib]
    calc
      _ ≤ ∑ i ∈ Finset.range j, 2*(k:ℝ)/(m:ℝ)^2 := by
        apply Finset.sum_le_sum
        intro i hi
        have hi' : (i:ℝ)+1 ≤ k := by exact_mod_cast
          (show i+1 ≤ k by have := Finset.mem_range.mp hi; omega)
        have hD : 0 < (m:ℝ)+2*k-1-2*i := by linarith
        have h₁ : bottomWidth m i ≤ 1/(m:ℝ) :=
          one_div_le_one_div_of_le hM (by linarith [Nat.cast_nonneg (α := ℝ) i])
        have h₂ : 1/((m:ℝ)+2*k) ≤ topWidth m k i := by
          apply one_div_le_one_div_of_le hD
          linarith [Nat.cast_nonneg (α := ℝ) i]
        calc
          _ ≤ 1/(m:ℝ) - 1/((m:ℝ)+2*k) := by linarith
          _ = 2*(k:ℝ) / ((m:ℝ)*((m:ℝ)+2*k)) := by field_simp; ring
          _ ≤ 2*(k:ℝ)/(m:ℝ)^2 := by
            rw [pow_two]
            apply div_le_div_of_nonneg_left (by positivity) (by positivity)
            gcongr
            linarith [Nat.cast_nonneg (α := ℝ) k]
      _ = (j:ℝ)*(2*(k:ℝ)/(m:ℝ)^2) := by simp
      _ ≤ (k:ℝ)*(2*(k:ℝ)/(m:ℝ)^2) := by gcongr
      _ = shift m k := by unfold shift; ring

/-- The shift also prevents arbitrarily narrow horizontal slivers. This
includes the two end protrusions at j = 0 and j = k. -/
theorem horizontal_sliver (m k j : ℕ) (hm : 0 < m) (hj : j ≤ k) :
    let e := shift m k + rowLeft (topWidth m k) j - rowLeft (bottomWidth m) j
    (k:ℝ)^2/(m:ℝ)^2 ≤ e ∧ e ≤ shift m k := by
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  have hJ : (j:ℝ) ≤ k := by exact_mod_cast hj
  have half : rowLeft (bottomWidth m) j - rowLeft (topWidth m k) j ≤ (k:ℝ)^2/(m:ℝ)^2 := by
    unfold rowLeft
    rw [← Finset.sum_range_reflect (topWidth m k) j, ← Finset.sum_sub_distrib]
    calc
      _ ≤ ∑ i ∈ Finset.range j, (2*((k:ℝ)-j)+1)/(m:ℝ)^2 := by
        apply Finset.sum_le_sum
        intro i hi
        have hi' := Finset.mem_range.mp hi
        have hcast : (↑(j-1-i) : ℝ) = (j:ℝ)-1-i := by
          rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
          norm_num
        unfold topWidth bottomWidth
        rw [hcast]
        have ha : 0 < (m:ℝ)+2*i := by positivity
        have hb : 0 < (m:ℝ)+2*k-1-2*((j:ℝ)-1-i) := by
          linarith [Nat.cast_nonneg (α := ℝ) i]
        calc
          _ = (2*((k:ℝ)-j)+1)/(((m:ℝ)+2*i)*(m+2*k-1-2*((j:ℝ)-1-i))) := by
            field_simp; ring
          _ ≤ _ := by
            rw [pow_two]
            apply div_le_div_of_nonneg_left (by linarith) (by positivity)
            gcongr <;> linarith [Nat.cast_nonneg (α := ℝ) i]
      _ = ((j:ℝ)*(2*((k:ℝ)-j)+1))/(m:ℝ)^2 := by simp [mul_div_assoc]
      _ ≤ _ := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        have jj : 0 ≤ (j:ℝ)*((j:ℝ)-1) := by
          cases j with
          | zero => norm_num
          | succ j => push_cast; ring_nf; positivity
        nlinarith [sq_nonneg ((k:ℝ)-j)]
  have other := (prefixes m k j hm hj).1
  dsimp only
  unfold shift
  rw [mul_div_assoc]
  constructor <;> linarith

/-- Every shifted top-column boundary is bracketed by successive bottom
boundaries. The left coordinates are sums of the actual reciprocal widths. -/
theorem interleave (m k j : ℕ) (hm : 0 < m) (hsize : 4*k^2 ≤ m) (hj : j < k) :
    rowLeft (bottomWidth m) j ≤ shift m k + rowLeft (topWidth m k) j ∧
    shift m k + rowLeft (topWidth m k) j ≤ rowLeft (bottomWidth m) (j+1) := by
  obtain ⟨le, diff⟩ := prefixes m k j hm hj.le
  refine ⟨by linarith, ?_⟩
  rw [prefix_succ]
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  have hK : (1:ℝ) ≤ k := by exact_mod_cast (show 1 ≤ k by omega)
  have hscale : 4*(k:ℝ)^2 ≤ m := by exact_mod_cast hsize
  have hsmall : shift m k ≤ 1/(2*(m:ℝ)) := by
    unfold shift
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    nlinarith [mul_le_mul_of_nonneg_right hscale hM.le]
  have hwidth : 1/(2*(m:ℝ)) ≤ bottomWidth m j := by
    apply one_div_le_one_div_of_le (by positivity)
    have hJ : (j:ℝ) ≤ k := by exact_mod_cast hj.le
    nlinarith [mul_nonneg (show 0 ≤ (k:ℝ)-1 by linarith) (Nat.cast_nonneg (α:=ℝ) k)]
  linarith

private theorem bottom_mono (m : ℕ) : Monotone (rowLeft (bottomWidth m)) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [prefix_succ]
  have : 0 ≤ bottomWidth m i := by unfold bottomWidth; positivity
  linarith

private theorem top_mono (m k i j : ℕ) (hm : 0 < m) (hij : i ≤ j) (hj : j ≤ k) :
    rowLeft (topWidth m k) i ≤ rowLeft (topWidth m k) j := by
  unfold rowLeft
  apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hij)
  intro r hr _
  have hr' : (r:ℝ)+1 ≤ k := by exact_mod_cast
    (show r+1 ≤ k by have := Finset.mem_range.mp hr; omega)
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  unfold topWidth
  exact one_div_nonneg.mpr (by linarith)

/-- A single bounding box contains both rows. The right edges are the next
prefix sums and the top row has lower y-coordinate height minus its tile height. -/
theorem packet_bounds (m k j : ℕ) (hm : 0 < m) (hj : j < k) :
    let W := shift m k + rowLeft (topWidth m k) k
    (0 ≤ rowLeft (bottomWidth m) j ∧ rowLeft (bottomWidth m) (j+1) ≤ W ∧
      0 ≤ bottomHeight m j ∧ bottomHeight m j ≤ height m k) ∧
    (0 ≤ shift m k + rowLeft (topWidth m k) j ∧
      shift m k + rowLeft (topWidth m k) (j+1) ≤ W ∧
      0 ≤ height m k - topHeight m k j ∧ 0 ≤ topHeight m k j) := by
  have hM : (0:ℝ) < m := by exact_mod_cast hm
  have hJ : (j:ℝ)+1 ≤ k := by exact_mod_cast (show j+1 ≤ k by omega)
  have hb : 0 ≤ bottomHeight m j := by unfold bottomHeight; positivity
  have ht : 0 ≤ topHeight m k j := by unfold topHeight; exact one_div_nonneg.mpr (by linarith)
  have together := (matched_gap m k j hm hj).2.1
  have leftB := bottom_mono m (show 0 ≤ j by omega)
  have leftT := top_mono m k 0 j hm (Nat.zero_le _) hj.le
  have rootB : rowLeft (bottomWidth m) 0 = 0 := by simp [rowLeft]
  have rootT : rowLeft (topWidth m k) 0 = 0 := by simp [rowLeft]
  rw [rootB] at leftB
  rw [rootT] at leftT
  have edgeB := bottom_mono m (show j+1 ≤ k by omega)
  have edgeT := top_mono m k (j+1) k hm (by omega) le_rfl
  have edgeAll := (prefixes m k k hm le_rfl).2
  have shift_pos : 0 ≤ shift m k := by unfold shift; positivity
  dsimp only
  exact ⟨⟨leftB, by linarith, hb, by linarith⟩,
    ⟨by linarith, by linarith, by linarith, ht⟩⟩

/-- Tiles within one row have disjoint interiors. -/
theorem same_row_apart (m k i j : ℕ) (hm : 0 < m) (hij : i < j) (hj : j < k) :
    rowLeft (bottomWidth m) (i+1) ≤ rowLeft (bottomWidth m) j ∧
    shift m k + rowLeft (topWidth m k) (i+1) ≤ shift m k + rowLeft (topWidth m k) j :=
  ⟨bottom_mono m hij, add_le_add_right (top_mono m k (i+1) j hm hij hj.le) _⟩

/-- A bottom and a top tile are separated on x, or on y when the top
tile's upper edge is placed at height m k. -/
theorem cross_row_apart (m k i j : ℕ) (hm : 0 < m) (hsize : 4*k^2 ≤ m)
    (hi : i < k) (hj : j < k) :
    rowLeft (bottomWidth m) (i+1) ≤ shift m k + rowLeft (topWidth m k) j ∨
    shift m k + rowLeft (topWidth m k) (j+1) ≤ rowLeft (bottomWidth m) i ∨
    bottomHeight m i ≤ height m k - topHeight m k j := by
  by_cases h : i < j
  · exact Or.inl ((bottom_mono m (show i+1 ≤ j by omega)).trans
      (interleave m k j hm hsize hj).1)
  by_cases h' : j+1 < i
  · exact Or.inr (Or.inl ((interleave m k (j+1) hm hsize (by omega)).2.trans
      (bottom_mono m (show j+1+1 ≤ i by omega))))
  right; right
  rcases (show i = j ∨ i = j+1 by omega) with rfl | rfl
  · linarith [(matched_gap m k i hm hi).2.1]
  · linarith [(neighboring_gap m k j hm hi).2.1]

end RectangleOpposedRows
