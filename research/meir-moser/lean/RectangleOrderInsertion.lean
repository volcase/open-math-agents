import Mathlib.Tactic

/-! An exact insertion test when existing horizontal and vertical precedences
are fixed. Each axis can use a different feasible assignment of coordinates. -/

namespace RectangleOrderInsertion

variable {ι : Type*}

/-- Lower coordinates of intervals in the unit segment satisfying all required
end-before-start inequalities. -/
structure Fits (size : ι → ℝ) (before : ι → ι → Prop) (pos : ι → ℝ) : Prop where
  lower : ∀ i, 0 ≤ pos i
  upper : ∀ i, pos i + size i ≤ 1
  precedence : ∀ ⦃i j⦄, before i j → pos i + size i ≤ pos j

/-- Coordinatewise earliest and latest assignments, both attained. -/
structure Extremes (size : ι → ℝ) (before : ι → ι → Prop) where
  early : ι → ℝ
  late : ι → ℝ
  early_fits : Fits size before early
  late_fits : Fits size before late
  earliest : ∀ p, Fits size before p → ∀ i, early i ≤ p i
  latest : ∀ p, Fits size before p → ∀ i, p i ≤ late i

/-- Every nonempty feasible precedence system has simultaneously attainable
coordinatewise extrema. This also applies to infinite index sets. -/
noncomputable def extremesOfFits {size : ι → ℝ} {before : ι → ι → Prop}
    (p₀ : ι → ℝ) (hp₀ : Fits size before p₀) : Extremes size before := by
  let values := fun i : ι => {z : ℝ | ∃ p, Fits size before p ∧ p i = z}
  have ne (i : ι) : (values i).Nonempty := ⟨p₀ i, p₀, hp₀, rfl⟩
  have low (i : ι) : BddBelow (values i) :=
    ⟨0, by rintro z ⟨p, hp, rfl⟩; exact hp.lower i⟩
  have high (i : ι) : BddAbove (values i) :=
    ⟨1 - size i, by rintro z ⟨p, hp, rfl⟩; linarith [hp.upper i]⟩
  have early_le (p : ι → ℝ) (hp : Fits size before p) (i : ι) :
      sInf (values i) ≤ p i := csInf_le (low i) ⟨p, hp, rfl⟩
  have le_late (p : ι → ℝ) (hp : Fits size before p) (i : ι) :
      p i ≤ sSup (values i) := le_csSup (high i) ⟨p, hp, rfl⟩
  refine ⟨fun i => sInf (values i), fun i => sSup (values i), ?_, ?_, early_le, le_late⟩
  · refine ⟨?_, ?_, ?_⟩
    · intro i
      apply le_csInf (ne i)
      rintro z ⟨p, hp, rfl⟩
      exact hp.lower i
    · intro i
      linarith [early_le p₀ hp₀ i, hp₀.upper i]
    · intro i j hij
      apply le_csInf (ne j)
      rintro z ⟨p, hp, rfl⟩
      exact (add_le_add_left (early_le p hp i) _).trans (hp.precedence hij)
  · refine ⟨?_, ?_, ?_⟩
    · intro i
      exact (hp₀.lower i).trans (le_late p₀ hp₀ i)
    · intro i
      apply (le_sub_iff_add_le).mp
      apply csSup_le (ne i)
      rintro z ⟨p, hp, rfl⟩
      exact (le_sub_iff_add_le).mpr (hp.upper i)
    · intro i j hij
      apply (le_sub_iff_add_le).mp
      apply csSup_le (ne i)
      rintro z ⟨p, hp, rfl⟩
      exact (le_sub_iff_add_le).mpr ((hp.precedence hij).trans (le_late p hp j))


namespace Extremes

variable {size : ι → ℝ} {before : ι → ι → Prop}

/-- Put an interval at its earliest position whenever it can finish before
the proposed anchor. Put every other interval at its latest position. -/
noncomputable def choose (E : Extremes size before) (a : ℝ) (i : ι) : ℝ :=
  if E.early i + size i ≤ a then E.early i else E.late i

theorem choose_fits (E : Extremes size before) (hs : ∀ i, 0 ≤ size i) (a : ℝ) :
    Fits size before (E.choose a) := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro i
    unfold choose
    split <;> first | exact E.early_fits.lower i | exact E.late_fits.lower i
  · intro i
    unfold choose
    split <;> first | exact E.early_fits.upper i | exact E.late_fits.upper i
  · intro i j hij
    have he := E.early_fits.precedence hij
    by_cases hj : E.early j + size j ≤ a
    · have hi : E.early i + size i ≤ a := by linarith [hs j]
      simpa [choose, hi, hj] using he
    · have hle : E.choose a i ≤ E.late i := by
        by_cases hi : E.early i + size i ≤ a
        · simpa [choose, hi] using E.latest E.early E.early_fits i
        · simp [choose, hi]
      simpa only [choose, if_neg hj] using
        (add_le_add_left hle (size i)).trans (E.late_fits.precedence hij)

theorem choose_separates (E : Extremes size before) (a s : ℝ) (i : ι)
    (h : E.early i + size i ≤ a ∨ a + s ≤ E.late i) :
    E.choose a i + size i ≤ a ∨ a + s ≤ E.choose a i := by
  by_cases hi : E.early i + size i ≤ a
  · exact Or.inl (by simp [choose, hi])
  · exact Or.inr (by simpa [choose, hi] using h.resolve_left hi)

end Extremes

/-- Each pair of old rectangles is separated on at least one axis by the
prescribed relations. This is satisfied by the relations of a sequence pair. -/
def CoversPairs (beforeX beforeY : ι → ι → Prop) : Prop :=
  ∀ i j, i ≠ j → (beforeX i j ∨ beforeX j i) ∨ (beforeY i j ∨ beforeY j i)

def Apart (x y w h X Y W H : ℝ) : Prop :=
  (x + w ≤ X ∨ X + W ≤ x) ∨ (y + h ≤ Y ∨ Y + H ≤ y)

theorem apart_of_covers {w h x y : ι → ℝ} {beforeX beforeY : ι → ι → Prop}
    (hcover : CoversPairs beforeX beforeY) (hx : Fits w beforeX x)
    (hy : Fits h beforeY y) (i j : ι) (hne : i ≠ j) :
    Apart (x i) (y i) (w i) (h i) (x j) (y j) (w j) (h j) := by
  rcases hcover i j hne with (hij | hji) | (hij | hji)
  · exact Or.inl (Or.inl (hx.precedence hij))
  · exact Or.inl (Or.inr (hx.precedence hji))
  · exact Or.inr (Or.inl (hy.precedence hij))
  · exact Or.inr (Or.inr (hy.precedence hji))

/-- A new tile anchored at (X,Y) can be inserted after repositioning the old
tiles exactly when every old tile can get out of its way on at least one axis.
All old precedences and unit-square containment are enforced. -/
theorem insert_iff {w h : ι → ℝ} {beforeX beforeY : ι → ι → Prop}
    (Ex : Extremes w beforeX) (Ey : Extremes h beforeY)
    (hw : ∀ i, 0 ≤ w i) (hh : ∀ i, 0 ≤ h i)
    (X Y W H : ℝ) :
    (0 ≤ X ∧ X + W ≤ 1 ∧ 0 ≤ Y ∧ Y + H ≤ 1 ∧
      ∃ x y, Fits w beforeX x ∧ Fits h beforeY y ∧
        ∀ i, Apart (x i) (y i) (w i) (h i) X Y W H) ↔
    (0 ≤ X ∧ X + W ≤ 1 ∧ 0 ≤ Y ∧ Y + H ≤ 1 ∧
      ∀ i, (Ex.early i + w i ≤ X ∨ X + W ≤ Ex.late i) ∨
        (Ey.early i + h i ≤ Y ∨ Y + H ≤ Ey.late i)) := by
  constructor
  · rintro ⟨x₀, x₁, y₀, y₁, x, y, hx, hy, sep⟩
    refine ⟨x₀, x₁, y₀, y₁, fun i => ?_⟩
    rcases sep i with (a | b) | (a | b)
    · exact Or.inl (Or.inl ((add_le_add_left (Ex.earliest x hx i) _).trans a))
    · exact Or.inl (Or.inr (b.trans (Ex.latest x hx i)))
    · exact Or.inr (Or.inl ((add_le_add_left (Ey.earliest y hy i) _).trans a))
    · exact Or.inr (Or.inr (b.trans (Ey.latest y hy i)))
  · rintro ⟨x₀, x₁, y₀, y₁, sep⟩
    refine ⟨x₀, x₁, y₀, y₁, Ex.choose X, Ey.choose Y, Ex.choose_fits hw X,
      Ey.choose_fits hh Y, fun i => ?_⟩
    rcases sep i with hx | hy
    · exact Or.inl (Ex.choose_separates X W i hx)
    · exact Or.inr (Ey.choose_separates Y H i hy)

/-- In one axis the only candidate anchors needed are zero and the earliest
right endpoints of the old intervals. -/
noncomputable def candidates [Fintype ι] {size : ι → ℝ} {before : ι → ι → Prop}
    (E : Extremes size before) : Finset ℝ :=
  insert 0 (Finset.univ.image fun i => E.early i + size i)

private theorem round_down (s : Finset ℝ) (hs : 0 ∈ s) (a : ℝ) (ha : 0 ≤ a) :
    ∃ a' ∈ s, 0 ≤ a' ∧ a' ≤ a ∧ ∀ z ∈ s, z ≤ a → z ≤ a' := by
  let t := s.filter (· ≤ a)
  have h₀ : 0 ∈ t := Finset.mem_filter.mpr ⟨hs, ha⟩
  have ht : t.Nonempty := ⟨0, h₀⟩
  have hm := Finset.mem_filter.mp (t.max'_mem ht)
  refine ⟨t.max' ht, hm.1, Finset.le_max' t 0 h₀, hm.2, ?_⟩
  intro z hz hza
  exact Finset.le_max' t z (Finset.mem_filter.mpr ⟨hz, hza⟩)

/-- Exact finite search for insertion among all new anchors and all
repositionings consistent with the earlier precedence constraints. -/
theorem exists_insert_iff_candidates [Fintype ι] {w h : ι → ℝ}
    {beforeX beforeY : ι → ι → Prop} (Ex : Extremes w beforeX)
    (Ey : Extremes h beforeY) (hw : ∀ i, 0 ≤ w i) (hh : ∀ i, 0 ≤ h i)
    (W H : ℝ) :
    (∃ X Y, 0 ≤ X ∧ X + W ≤ 1 ∧ 0 ≤ Y ∧ Y + H ≤ 1 ∧
      ∃ x y, Fits w beforeX x ∧ Fits h beforeY y ∧
        ∀ i, Apart (x i) (y i) (w i) (h i) X Y W H) ↔
    (∃ X ∈ candidates Ex, ∃ Y ∈ candidates Ey,
      0 ≤ X ∧ X + W ≤ 1 ∧ 0 ≤ Y ∧ Y + H ≤ 1 ∧
      ∀ i, (Ex.early i + w i ≤ X ∨ X + W ≤ Ex.late i) ∨
        (Ey.early i + h i ≤ Y ∨ Y + H ≤ Ey.late i)) := by
  classical
  constructor
  · rintro ⟨X, Y, hp⟩
    obtain ⟨hx₀, hx₁, hy₀, hy₁, hsep⟩ := (insert_iff Ex Ey hw hh X Y W H).mp hp
    obtain ⟨X', hX', hx₀', hX, hroundX⟩ :=
      round_down (candidates Ex) (by simp [candidates]) X hx₀
    obtain ⟨Y', hY', hy₀', hY, hroundY⟩ :=
      round_down (candidates Ey) (by simp [candidates]) Y hy₀
    refine ⟨X', hX', Y', hY', hx₀', by linarith, hy₀', by linarith, fun i => ?_⟩
    rcases hsep i with (hx | hx) | (hy | hy)
    · exact Or.inl (Or.inl (hroundX _ (Finset.mem_insert_of_mem
        (Finset.mem_image.mpr ⟨i, Finset.mem_univ i, rfl⟩)) hx))
    · exact Or.inl (Or.inr (by linarith))
    · exact Or.inr (Or.inl (hroundY _ (Finset.mem_insert_of_mem
        (Finset.mem_image.mpr ⟨i, Finset.mem_univ i, rfl⟩)) hy))
    · exact Or.inr (Or.inr (by linarith))
  · rintro ⟨X, _, Y, _, hp⟩
    exact ⟨X, Y, (insert_iff Ex Ey hw hh X Y W H).mpr hp⟩

end RectangleOrderInsertion

