import Mathlib.Tactic

/-! End-to-end rows of harmonic tiles in a thin rectangular gap. Lengths
and coordinates are in the original unit-square scale. -/

namespace RectangleSliverRowFit

open scoped BigOperators

/-- Width of a tight row beginning at denominator n and containing k tiles.
The same expression with a smaller k is the exact x-coordinate of tile k. -/
noncomputable def rowWidth (n k : ℕ) : ℝ := ∑ t ∈ Finset.range k, 1 / ((n:ℝ)+t)

/-- The height of the gap above the tile with offset s in the row starting at i. -/
noncomputable def gapHeight (i s : ℕ) : ℝ := 1 / ((i:ℝ)+1) - 1 / ((i:ℝ)+s+1)

theorem rowWidth_succ (n k : ℕ) :
    rowWidth n (k+1) = rowWidth n k + 1/((n:ℝ)+k) :=
  Finset.sum_range_succ _ _

theorem monotone_rowWidth (n : ℕ) : Monotone (rowWidth n) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [rowWidth_succ]
  exact le_add_of_nonneg_right (by positivity)

theorem rowWidth_bound {n : ℕ} (hn : 0 < n) (k : ℕ) :
    rowWidth n k ≤ (k:ℝ)/n := by
  have np : (0:ℝ) < n := by exact_mod_cast hn
  have hs (t : ℕ) : 1/((n:ℝ)+t) ≤ 1/(n:ℝ) :=
    one_div_le_one_div_of_le np (le_add_of_nonneg_right (by positivity))
  calc
    _ ≤ ∑ _t ∈ Finset.range k, 1/(n:ℝ) := Finset.sum_le_sum (fun t _ => hs t)
    _ = _ := by simp [div_eq_mul_inv]

/-- Accepting the first child's height already forces enough width for a row
of up to the cube root of the child index. -/
theorem width_at_release {i s n k : ℕ} (hi : 2 ≤ i) (hs : 0 < s)
    (hc : s^3 ≤ i) (hk : k^3 ≤ n) (hfit : 1/((n:ℝ)+1) ≤ gapHeight i s) :
    k*(i+s) ≤ n := by
  have boundSide : 2*s^2 ≤ i := by
    by_cases h : s = 1
    · simpa [h] using hi
    · have h2 : 2 ≤ s := by omega
      nlinarith [Nat.mul_le_mul_right (s^2) h2]
  have hsi : s ≤ i := by nlinarith [Nat.mul_le_mul_left s (show 1 ≤ s by omega)]
  have cap : s^2*(i+s) ≤ i^2 := calc
    _ ≤ s^2*(i+i) := Nat.mul_le_mul_left _ (Nat.add_le_add_left hsi _)
    _ = (2*s^2)*i := by ring
    _ ≤ i*i := Nat.mul_le_mul_right _ boundSide
    _ = i^2 := by ring
  have denom : (0:ℝ) < (i:ℝ)+1 := by positivity
  have denom' : (0:ℝ) < (i:ℝ)+s+1 := by positivity
  have next : (0:ℝ) < (n:ℝ)+1 := by positivity
  unfold gapHeight at hfit
  field_simp at hfit
  have hi' : (i:ℝ)*((i:ℝ)+s) ≤ s*n := by nlinarith
  have lower : i*(i+s) ≤ s*n := by exact_mod_cast hi'
  by_contra! small
  have kp : 0 < k := by by_contra! h; interval_cases k; simp_all
  have low : i < s*k := by
    by_contra! h
    have h₁ := Nat.mul_le_mul_right (i+s) h
    have h₂ := Nat.mul_lt_mul_of_pos_left small hs
    nlinarith
  have sq : k^2 < i+s := by
    by_contra! h
    have h₁ := Nat.mul_le_mul_left k h
    nlinarith
  have h₁ := Nat.mul_lt_mul_of_pos_left sq (pow_pos hs 2)
  have h₂ : i^2 < (s*k)^2 := Nat.pow_lt_pow_left low (by decide)
  nlinarith

/-- Exact local coordinates for every child in the row. Each lower-left corner
is `(rowWidth n q, 0)`; the separation inequality allows boundary contact. -/
theorem row_fits_sliver {i s n k : ℕ} (hi : 2 ≤ i) (hs : 0 < s)
    (hc : s^3 ≤ i) (hn : 0 < n) (hk : k^3 ≤ n)
    (hfit : 1/((n:ℝ)+1) ≤ gapHeight i s) :
    (∀ q < k, 0 ≤ rowWidth n q ∧
        rowWidth n q + 1/((n:ℝ)+q) ≤ 1/((i:ℝ)+s) ∧
        1/((n:ℝ)+q+1) ≤ gapHeight i s) ∧
      (∀ q r : ℕ, q < r → rowWidth n q + 1/((n:ℝ)+q) ≤ rowWidth n r) := by
  have hwidth := width_at_release hi hs hc hk hfit
  have hw : (k:ℝ)/n ≤ 1/((i:ℝ)+s) := by
    have ii : (0:ℝ) < i := by exact_mod_cast (show 0 < i by omega)
    apply (div_le_div_iff₀ (by exact_mod_cast hn) (by positivity)).mpr
    simpa only [one_mul] using (show (k:ℝ)*((i:ℝ)+s) ≤ n by exact_mod_cast hwidth)
  constructor
  · intro q hq
    refine ⟨Finset.sum_nonneg (fun _ _ => by positivity), ?_, ?_⟩
    · rw [← rowWidth_succ]
      exact ((monotone_rowWidth n hq).trans (rowWidth_bound hn k)).trans hw
    · exact (one_div_le_one_div_of_le (by positivity : (0:ℝ) < n+1)
        (by linarith [(Nat.cast_nonneg q : (0:ℝ) ≤ q)])).trans hfit
  · intro q r hqr
    rw [← rowWidth_succ]
    exact monotone_rowWidth n hqr

/-- If the next whole row overflows a partially filled width, its own width
bounds the unused endpoint. This estimate uses the actual harmonic widths. -/
theorem remaining_width {used W : ℝ} {n k : ℕ} (hn : 0 < n)
    (hprev : used ≤ W) (hstop : W < used + rowWidth n k) :
    0 ≤ W-used ∧ W-used < (k:ℝ)/n := by
  exact ⟨sub_nonneg.mpr hprev, lt_of_lt_of_le (by linarith : W-used < rowWidth n k)
    (rowWidth_bound hn k)⟩

/-- A partial row may be cut at an endpoint of the current chamber. If some
tiles remain, the unused width is strictly less than the next tile width. -/
theorem split_at_width (n k : ℕ) (width : ℝ) (hwidth : 0 ≤ width) :
    ∃ r ≤ k, rowWidth n r ≤ width ∧
      (r = k ∨ width - rowWidth n r < 1/((n:ℝ)+r)) := by
  induction k with
  | zero => exact ⟨0,le_rfl,by simpa [rowWidth] using hwidth, Or.inl rfl⟩
  | succ k ih =>
    by_cases fit : rowWidth n (k+1) ≤ width
    · exact ⟨k+1,le_rfl,fit,Or.inl rfl⟩
    · obtain ⟨r,hr,hfit,he | hrest⟩ := ih
      · subst r
        refine ⟨k,Nat.le_succ _,hfit,Or.inr ?_⟩
        rw [rowWidth_succ] at fit
        linarith
      · exact ⟨r,hr.trans (Nat.le_succ _),hfit,Or.inr hrest⟩

/-- Offsetting the coordinates of a suffix preserves every tight edge contact. -/
theorem append_width (n r k : ℕ) :
    rowWidth n (r+k) = rowWidth n r + rowWidth (n+r) k := by
  induction k with
  | zero => simp [rowWidth]
  | succ k ih =>
    rw [Nat.add_succ, rowWidth_succ, ih, rowWidth_succ]
    push_cast
    ring

end RectangleSliverRowFit
