import FormalConjectures.Mathoverflow.«34145»

/-! The first reciprocal rectangle in a unit-square packing must be axis-parallel. -/

namespace RectangleFirstOrientation

open Mathoverflow34145

/-- If the four projected corners lie in the unit interval, the sum of the
absolute projections of the two edges is at most one. -/
private theorem projection_bound {a u v : ℝ}
    (h₀ : a ∈ Set.Icc 0 1) (hu : a + u ∈ Set.Icc 0 1)
    (hv : a + v ∈ Set.Icc 0 1) (huv : a + u + v ∈ Set.Icc 0 1) :
    |u| + |v| ≤ 1 := by
  rcases le_total 0 u with h | h <;> rcases le_total 0 v with k | k
  · rw [abs_of_nonneg h, abs_of_nonneg k]
    linarith [h₀.1, huv.2]
  · rw [abs_of_nonneg h, abs_of_nonpos k]
    linarith [hu.2, hv.1]
  · rw [abs_of_nonpos h, abs_of_nonneg k]
    linarith [hu.1, hv.2]
  · rw [abs_of_nonpos h, abs_of_nonpos k]
    linarith [h₀.2, huv.1]

private theorem shorter_projection_zero {c s : ℝ} (hs : 0 ≤ s)
    (hsc : s ≤ c) (hcircle : c ^ 2 + s ^ 2 = 1) (hspan : c + s / 2 ≤ 1) :
    s = 0 := by
  by_contra hs₀
  have hpos : 0 < s := lt_of_le_of_ne hs (Ne.symm hs₀)
  have hsum : 0 ≤ 1 + (c + s / 2) := by linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hspan) hsum,
    mul_nonneg (sub_nonneg.mpr hsc) hs, sq_pos_of_pos hpos]

/-- A rectangle of width one and height one half can fit inside the unit
square only with a horizontal or vertical long edge. -/
theorem first_rectangle_axis_parallel (a : ℝ × ℝ) (θ : Real.Angle)
    (hfit : (Rectangle.mk 1 (1 / 2) a θ).toSet ⊆ unitSquare) :
    θ.sin = 0 ∨ θ.cos = 0 := by
  have corner (x y : ℝ) (hx : x ∈ Set.Icc 0 1) (hy : y ∈ Set.Icc 0 1) :
      rigidMotion a θ (scale 1 (1 / 2) (x, y)) ∈ unitSquare :=
    hfit ⟨_, ⟨(x, y), ⟨hx.1, hx.2, hy.1, hy.2⟩, rfl⟩, rfl⟩
  have hzero : (0 : ℝ) ∈ Set.Icc 0 1 := ⟨by norm_num, by norm_num⟩
  have hone : (1 : ℝ) ∈ Set.Icc 0 1 := ⟨by norm_num, by norm_num⟩
  have h₀ := corner 0 0 hzero hzero
  have h₁ := corner 1 0 hone hzero
  have h₂ := corner 0 1 hzero hone
  have h₃ := corner 1 1 hone hone
  norm_num [unitSquare, rigidMotion, scale] at h₀ h₁ h₂ h₃
  have hx := projection_bound (a := a.1) (u := θ.cos) (v := -(θ.sin / 2))
    ⟨h₀.1, h₀.2.1⟩ ⟨h₁.1, h₁.2.1⟩
    ⟨by linarith [h₂.1], by linarith [h₂.2.1]⟩
    ⟨by linarith [h₃.1], by linarith [h₃.2.1]⟩
  have hy := projection_bound (a := a.2) (u := θ.sin) (v := θ.cos / 2)
    h₀.2.2 h₁.2.2
    ⟨by linarith [h₂.2.2.1], by linarith [h₂.2.2.2]⟩
    ⟨by linarith [h₃.2.2.1], by linarith [h₃.2.2.2]⟩
  rw [abs_neg, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hx
  rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hy
  have hcircle : |θ.cos| ^ 2 + |θ.sin| ^ 2 = 1 := by
    simpa only [sq_abs] using θ.cos_sq_add_sin_sq
  rcases le_total |θ.sin| |θ.cos| with hsc | hcs
  · exact Or.inl (abs_eq_zero.mp (shorter_projection_zero (abs_nonneg _) hsc hcircle hx))
  · exact Or.inr (abs_eq_zero.mp (shorter_projection_zero (abs_nonneg _) hcs
      (by linarith [hcircle]) hy))

/-- The orientation restriction applies directly to index zero of the formal configuration. -/
theorem configuration_first_axis_parallel (c : Configuration)
    (hfit : (c.rect 0).toSet ⊆ unitSquare) :
    (c.rect 0).rotation.sin = 0 ∨ (c.rect 0).rotation.cos = 0 := by
  have hw : (c.rect 0).width = 1 := by simpa using c.rect_width 0
  have hh : (c.rect 0).height = 1 / 2 := by simpa using c.rect_height 0
  apply first_rectangle_axis_parallel (c.rect 0).start
  have heq : Rectangle.mk 1 (1 / 2) (c.rect 0).start (c.rect 0).rotation = c.rect 0 := by
    calc
      _ = Rectangle.mk (c.rect 0).width (c.rect 0).height
          (c.rect 0).start (c.rect 0).rotation := by rw [hw, hh]
      _ = c.rect 0 := rfl
  exact heq ▸ hfit

/- Informal consequence. Rotate the entire square by a quarter-turn if needed
so the first rectangle forms a full-width horizontal strip of height 1/2.
Every other rectangle has connected interior and lies wholly above or below
that strip. Translate the upper group down by 1/2. This gives a packing of the
remaining rectangles into a single 1 by 1/2 box, regardless of the initial
height of the first strip. -/

end RectangleFirstOrientation
