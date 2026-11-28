import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic

/-! Horizontal slices of finite half-open rectangle dissections. Integrating the
pointwise covering multiplicity gives the width of every row. Comparing a row with
one immediately below it gives the signed sum of all horizontal edges at its height. -/

namespace RectangleRowBalance

open Set MeasureTheory
open scoped BigOperators

private noncomputable def segment (l r : ℝ) : ℝ → ℝ :=
  (Ico l r).indicator (fun _ => (1 : ℝ))

private lemma segment_integrable (l r : ℝ) : Integrable (segment l r) :=
  (integrable_indicator_iff measurableSet_Ico).2 (integrableOn_const measure_Ico_lt_top.ne)

private lemma segment_integral {l r : ℝ} (h : l ≤ r) : ∫ x, segment l r x = r-l := by
  rw [segment, integral_indicator_const 1 measurableSet_Ico, Real.volume_real_Ico_of_le h]
  simp

/-- At every point, the number of half-open rectangles containing the point equals
the indicator of the half-open unit square. Shared edges belong to only one piece. -/
def PartitionsUnitSquare {ι : Type*} (s : Finset ι) (l r b t : ι → ℝ) : Prop :=
  ∀ x y : ℝ, (∑ i ∈ s, if b i ≤ y ∧ y < t i ∧ l i ≤ x ∧ x < r i then (1 : ℝ) else 0) =
    if 0 ≤ y ∧ y < 1 ∧ 0 ≤ x ∧ x < 1 then 1 else 0

theorem row_width {ι : Type*} {s : Finset ι} {l r b t : ι → ℝ}
    (hp : PartitionsUnitSquare s l r b t) (hw : ∀ i ∈ s, l i ≤ r i) (y : ℝ) :
    (∑ i ∈ s, if b i ≤ y ∧ y < t i then r i-l i else 0) =
      if 0 ≤ y ∧ y < 1 then 1 else 0 := by
  classical
  let row (i : ι) : ℝ → ℝ := if b i ≤ y ∧ y < t i then segment (l i) (r i) else 0
  have hrow (x : ℝ) : (∑ i ∈ s, row i x) =
      (if 0 ≤ y ∧ y < 1 then segment 0 1 else 0) x := by
    convert hp x y using 1
    · apply Finset.sum_congr rfl
      intro i hi
      by_cases hv : b i ≤ y ∧ y < t i
      · simp [row, hv, segment, indicator_apply]
      · have he : ¬(b i ≤ y ∧ y < t i ∧ l i ≤ x ∧ x < r i) := fun h => hv ⟨h.1,h.2.1⟩
        simp [row, hv, he]
    · by_cases hv : 0 ≤ y ∧ y < 1
      · simp [hv, segment, indicator_apply]
      · have he : ¬(0 ≤ y ∧ y < 1 ∧ 0 ≤ x ∧ x < 1) := fun h => hv ⟨h.1,h.2.1⟩
        simp [hv, he]
  have integralEq := congrArg (fun f : ℝ → ℝ => ∫ x, f x) (funext hrow)
  change ∫ x, ∑ i ∈ s, row i x = _ at integralEq
  rw [integral_finsetSum s] at integralEq
  · convert integralEq using 1
    · apply Finset.sum_congr rfl
      intro i hi
      by_cases h : b i ≤ y ∧ y < t i <;> simp [row, h, segment_integral (hw i hi)]
    · by_cases h : 0 ≤ y ∧ y < 1 <;> simp [h, segment_integral zero_le_one]
  · intro i hi
    by_cases h : b i ≤ y ∧ y < t i <;> simp [row, h, segment_integrable]

private lemma left_sample (s : Finset ℝ) (y : ℝ) :
    ∃ z < y, ∀ a ∈ s, a < y → a ≤ z := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨y-1, by linarith, by simp⟩
  | insert a s ha ih =>
    obtain ⟨z,hz,hs⟩ := ih
    by_cases hay : a < y
    · refine ⟨max a z, max_lt hay hz, ?_⟩
      intro c hc hcy
      rcases Finset.mem_insert.1 hc with rfl | hc
      · exact le_max_left _ _
      · exact (hs c hc hcy).trans (le_max_right _ _)
    · refine ⟨z,hz,?_⟩
      intro c hc hcy
      rcases Finset.mem_insert.1 hc with rfl | hc
      · contradiction
      · exact hs c hc hcy

private lemma interval_jump {a b z y : ℝ} (hab : a < b) (hz : z < y)
    (ha : a < y → a ≤ z) (hb : b < y → b ≤ z) (w : ℝ) :
    ((if a ≤ y ∧ y < b then w else 0) - (if a ≤ z ∧ z < b then w else 0)) =
    ((if a = y then w else 0) - (if b = y then w else 0)) := by
  split_ifs <;> grind

/-- The horizontal widths starting at a height minus those ending there give
zero at interior levels, one at the bottom, and minus one at the top. -/
theorem width_jump {ι : Type*} {s : Finset ι} {l r b t : ι → ℝ}
    (hp : PartitionsUnitSquare s l r b t) (hw : ∀ i ∈ s, l i ≤ r i)
    (hh : ∀ i ∈ s, b i < t i) (y : ℝ) :
    (∑ i ∈ s, ((if b i = y then r i-l i else 0) - (if t i = y then r i-l i else 0))) =
      ((if 0 = y then 1 else 0) - (if 1 = y then 1 else 0)) := by
  classical
  let edges := insert (0 : ℝ) (insert 1 (s.image b ∪ s.image t))
  obtain ⟨z,hz,hs⟩ := left_sample edges y
  have ej (i : ι) (hi : i ∈ s) := interval_jump (hh i hi) hz
    (hs _ (by simp [edges, Finset.mem_image_of_mem b hi]))
    (hs _ (by simp [edges, Finset.mem_image_of_mem t hi])) (r i-l i)
  have sq := interval_jump (a := 0) (b := 1) zero_lt_one hz
    (hs _ (by simp [edges])) (hs _ (by simp [edges])) 1
  have h := Finset.sum_congr rfl (fun i hi => (ej i hi).symm)
  rw [h, Finset.sum_sub_distrib, row_width hp hw y, row_width hp hw z]
  exact sq

private lemma right_sample (s : Finset ℝ) (x : ℝ) :
    ∃ v > x, ∀ a ∈ s, x < a → v < a := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨x+1, by linarith, by simp⟩
  | insert a s ha ih =>
    obtain ⟨v,hv,hs⟩ := ih
    by_cases xa : x < a
    · obtain ⟨w,hxw,hwa⟩ := exists_between xa
      refine ⟨min v w, lt_min hv hxw, ?_⟩
      intro c hc hxc
      rcases Finset.mem_insert.1 hc with rfl | hc
      · exact (min_le_right ..).trans_lt hwa
      · exact (min_le_left ..).trans_lt (hs c hc hxc)
    · refine ⟨v,hv,?_⟩
      intro c hc hxc
      rcases Finset.mem_insert.1 hc with rfl | hc
      · contradiction
      · exact hs c hc hxc

private lemma sample_interval {l r x v : ℝ} (xv : x < v)
    (hl : x < l → v < l) (hr : x < r → v < r) :
    ((l ≤ x ∧ x < r) ↔ v ∈ Icc l r) ∧ ((l ≤ x ∧ x < r) ↔ v ∈ Ioo l r) := by
  simp only [mem_Icc, mem_Ioo]
  grind

/-- A closed rectangular tiling with disjoint open interiors induces the corresponding
half-open dissection, including at every shared corner. A sample immediately above and
to the right of the queried point avoids every boundary of the finite family. -/
theorem partition_of_closed_tiling {ι : Type*} {s : Finset ι} {l r b t : ι → ℝ}
    (cover : (⋃ i ∈ s, (Icc (l i) (r i) ×ˢ Icc (b i) (t i))) =
      Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1)
    (apart : ∀ i ∈ s, ∀ j ∈ s, i ≠ j →
      Disjoint (Ioo (l i) (r i) ×ˢ Ioo (b i) (t i))
        (Ioo (l j) (r j) ×ˢ Ioo (b j) (t j))) :
    PartitionsUnitSquare s l r b t := by
  classical
  intro x y
  let xs := insert (0 : ℝ) (insert 1 (s.image l ∪ s.image r))
  let ys := insert (0 : ℝ) (insert 1 (s.image b ∪ s.image t))
  obtain ⟨v,xv,vbound⟩ := right_sample xs x
  obtain ⟨w,yw,wbound⟩ := right_sample ys y
  have sx := sample_interval (l := 0) (r := 1) xv
    (vbound _ (by simp [xs])) (vbound _ (by simp [xs]))
  have sy := sample_interval (l := 0) (r := 1) yw
    (wbound _ (by simp [ys])) (wbound _ (by simp [ys]))
  have ix (i : ι) (hi : i ∈ s) := sample_interval (l := l i) (r := r i) xv
    (vbound _ (by simp [xs, Finset.mem_image_of_mem l hi]))
    (vbound _ (by simp [xs, Finset.mem_image_of_mem r hi]))
  have iy (i : ι) (hi : i ∈ s) := sample_interval (l := b i) (r := t i) yw
    (wbound _ (by simp [ys, Finset.mem_image_of_mem b hi]))
    (wbound _ (by simp [ys, Finset.mem_image_of_mem t hi]))
  have atSample : (∃ i ∈ s, v ∈ Icc (l i) (r i) ∧ w ∈ Icc (b i) (t i)) ↔
      v ∈ Icc 0 1 ∧ w ∈ Icc 0 1 := by
    have eq := Set.ext_iff.mp cover (v,w)
    simpa only [mem_iUnion, exists_prop, mem_prod] using eq
  by_cases inside : 0 ≤ y ∧ y < 1 ∧ 0 ≤ x ∧ x < 1
  · obtain ⟨k,hk,hx,hy⟩ := atSample.mpr ⟨sx.1.mp inside.2.2, sy.1.mp ⟨inside.1,inside.2.1⟩⟩
    have kx := (ix k hk).1.mpr hx
    have ky := (iy k hk).1.mpr hy
    rw [if_pos inside, Finset.sum_eq_single k]
    · exact if_pos ⟨ky.1,ky.2,kx⟩
    · intro i hi hik
      apply if_neg
      intro h
      have him : (v,w) ∈ Ioo (l i) (r i) ×ˢ Ioo (b i) (t i) :=
        ⟨(ix i hi).2.mp h.2.2,(iy i hi).2.mp ⟨h.1,h.2.1⟩⟩
      exact Set.disjoint_left.1 (apart i hi k hk hik) him
        ⟨(ix k hk).2.mp kx,(iy k hk).2.mp ky⟩
    · intro h
      contradiction
  · rw [if_neg inside]
    apply Finset.sum_eq_zero
    intro i hi
    apply if_neg
    intro h
    obtain ⟨hx,hy⟩ := atSample.mp
      ⟨i, hi, (ix i hi).1.mp h.2.2, (iy i hi).1.mp ⟨h.1,h.2.1⟩⟩
    have hys := sy.1.mpr hy
    exact inside ⟨hys.1,hys.2,sx.1.mpr hx⟩

/-- A finite packing into the unit square covers it when the ordinary rectangle
areas sum to one. The disjoint open rectangles have this same area, and any
missing point of the open square would lie in a nonempty open gap. -/
theorem closed_cover_of_area {ι : Type*} {s : Finset ι} {l r b t : ι → ℝ}
    (hw : ∀ i ∈ s, l i ≤ r i) (hh : ∀ i ∈ s, b i ≤ t i)
    (inside : ∀ i ∈ s, Icc (l i) (r i) ×ˢ Icc (b i) (t i) ⊆
      Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1)
    (apart : ∀ i ∈ s, ∀ j ∈ s, i ≠ j →
      Disjoint (Ioo (l i) (r i) ×ˢ Ioo (b i) (t i))
        (Ioo (l j) (r j) ×ˢ Ioo (b j) (t j)))
    (area : ∑ i ∈ s, (r i-l i)*(t i-b i) = 1) :
    (⋃ i ∈ s, (Icc (l i) (r i) ×ˢ Icc (b i) (t i))) =
      Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 := by
  let sq := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1
  let sqo := Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1
  let box (i : ι) := Icc (l i) (r i) ×ˢ Icc (b i) (t i)
  let core (i : ι) := Ioo (l i) (r i) ×ˢ Ioo (b i) (t i)
  let tiles := ⋃ i ∈ s, box i
  have incl : tiles ⊆ sq := iUnion₂_subset inside
  have coreBox (i : ι) : core i ⊆ box i := prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self
  have csub : (⋃ i ∈ s, core i) ⊆ tiles :=
    iUnion₂_mono fun i _ => coreBox i
  have sqfin : volume sq ≠ ⊤ := (isCompact_Icc.prod isCompact_Icc).measure_lt_top.ne
  have ac : volume.real (⋃ i ∈ s, core i) = 1 := by
    rw [measureReal_biUnion_finset (fun i hi j hj hij => apart i hi j hj hij)
        (fun _ _ => measurableSet_Ioo.prod measurableSet_Ioo)
        (fun i hi => measure_ne_top_of_subset ((coreBox i).trans (inside i hi)) sqfin)]
    convert area using 1
    apply Finset.sum_congr rfl
    intro i hi
    change volume.real (Ioo (l i) (r i) ×ˢ Ioo (b i) (t i)) = _
    rw [Measure.volume_eq_prod, measureReal_prod_prod,
      Real.volume_real_Ioo_of_le (hw i hi), Real.volume_real_Ioo_of_le (hh i hi)]
  have sqArea : volume.real sq = 1 := by
    change volume.real (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) = 1
    rw [Measure.volume_eq_prod, measureReal_prod_prod]
    norm_num
  have allArea : volume.real tiles = 1 := by
    exact le_antisymm ((measureReal_mono incl sqfin).trans_eq sqArea)
      (ac ▸ measureReal_mono csub (measure_ne_top_of_subset incl sqfin))
  have closed : IsClosed tiles := isClosed_biUnion_finset fun _ _ => isClosed_Icc.prod isClosed_Icc
  have rest : volume.real (sq \ tiles) = 0 := by
    rw [measureReal_sdiff incl closed.measurableSet sqfin, sqArea, allArea, sub_self]
  have sqm : sqo ⊆ sq := prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self
  have diff : sqo \ tiles ⊆ sq \ tiles := fun _ h => ⟨sqm h.1,h.2⟩
  have diffzero := measureReal_mono_null (μ := volume) diff rest
    (measure_ne_top_of_subset sdiff_subset sqfin)
  have vzero : volume (sqo \ tiles) = 0 :=
    (measureReal_eq_zero_iff (measure_ne_top_of_subset (diff.trans sdiff_subset) sqfin)).mp diffzero
  have gap : IsOpen (sqo \ tiles) := (isOpen_Ioo.prod isOpen_Ioo).sdiff closed
  have sub : sqo ⊆ tiles := sdiff_eq_empty.mp (gap.eq_empty_of_measure_zero vzero)
  have cl : closure sqo = sq := by
    change closure (Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1) = _
    rw [closure_prod_eq, closure_Ioo (zero_ne_one : (0 : ℝ) ≠ 1)]
  exact incl.antisymm (cl ▸ closure_minimal sub closed)

end RectangleRowBalance
