import RectanglePrefix

/-! Embedding an infinite tail in the space of one omitted prefix tile. -/
namespace RectangleRepair

open Set Mathoverflow34145

/-- The tile with mathematical denominator `D + q`, in local axis-parallel
coordinates with lower left corner `(x,y)`. -/
def tileBox (D q : ℕ) (x y : ℝ) : Set (ℝ × ℝ) :=
  Icc x (x + 1 / ((D : ℝ) + q)) ×ˢ Icc y (y + 1 / ((D : ℝ) + q + 1))

/-- A plan for the tail beginning with mathematical tile `D`. -/
structure TailChart (D : ℕ) (W H : ℝ) where
  x : ℕ → ℝ
  y : ℕ → ℝ
  fits : ∀ q, tileBox D q (x q) (y q) ⊆ Icc 0 W ×ˢ Icc 0 H
  apart : Pairwise fun i j =>
    interior (tileBox D i (x i) (y i)) ∩ interior (tileBox D j (x j) (y j)) = ∅

private theorem scaled_unit {w h : ℝ} (hw : 0 < w) (hh : 0 < h) :
    scale w h '' unitSquare = Icc 0 w ×ˢ Icc 0 h := by
  ext p
  constructor
  · rintro ⟨v,hv,rfl⟩
    change 0 ≤ v.1 ∧ v.1 ≤ 1 ∧ 0 ≤ v.2 ∧ v.2 ≤ 1 at hv
    exact ⟨⟨mul_nonneg hw.le hv.1,mul_le_of_le_one_right hw.le hv.2.1⟩,
      mul_nonneg hh.le hv.2.2.1,mul_le_of_le_one_right hh.le hv.2.2.2⟩
  · rintro ⟨hx,hy⟩
    refine ⟨(p.1 / w,p.2 / h), ?_, ?_⟩
    · exact ⟨div_nonneg hx.1 hw.le,(div_le_one hw).2 hx.2,
        div_nonneg hy.1 hh.le,(div_le_one hh).2 hy.2⟩
    · ext <;> dsimp [scale] <;> field_simp

private noncomputable def place (host : Rectangle) (D q : ℕ) (x y : ℝ) : Rectangle :=
  ⟨1 / ((D : ℝ)+q),1 / ((D : ℝ)+q+1),rigidMotion host.start host.rotation (x,y),host.rotation⟩

private theorem place_set (host : Rectangle) {D : ℕ} (hD : 0 < D) (q : ℕ) (x y : ℝ) :
    (place host D q x y).toSet =
      RectangleLimit.placementMap host.start host.rotation '' tileBox D q x y := by
  let w := 1 / ((D : ℝ)+q)
  let h := 1 / ((D : ℝ)+q+1)
  have hw : 0 < w := by dsimp [w]; positivity
  have hh : 0 < h := by dsimp [h]; positivity
  let shift := fun v : ℝ × ℝ => (x+v.1,y+v.2)
  have coords : tileBox D q x y = shift '' (Icc 0 w ×ˢ Icc 0 h) := by
    ext p
    constructor
    · rintro ⟨hx,hy⟩
      change x ≤ p.1 ∧ p.1 ≤ x+w at hx
      change y ≤ p.2 ∧ p.2 ≤ y+h at hy
      refine ⟨(p.1-x,p.2-y), ⟨⟨by dsimp; linarith [hx.1],by dsimp; linarith [hx.2]⟩,
        by dsimp; linarith [hy.1],by dsimp; linarith [hy.2]⟩, ?_⟩
      ext <;> simp [shift]
    · rintro ⟨v,⟨hx,hy⟩,rfl⟩
      exact ⟨⟨le_add_of_nonneg_right hx.1,add_le_add_right hx.2 _⟩,
        le_add_of_nonneg_right hy.1,add_le_add_right hy.2 _⟩
  change rigidMotion (rigidMotion host.start host.rotation (x,y)) host.rotation ''
    (scale w h '' unitSquare) = _
  rw [scaled_unit hw hh, coords, Set.image_image]
  apply Set.image_congr
  intro v _
  change rigidMotion (rigidMotion host.start host.rotation (x,y)) host.rotation v =
    rigidMotion host.start host.rotation (x+v.1,y+v.2)
  ext <;> simp [rigidMotion] <;> ring

/-- Omits zero-based index `k` from the physical packing. -/
def FitsExcept (k : ℕ) : Prop :=
  ∃ c : Configuration, (∀ n, n ≠ k → (c.rect n).toSet ⊆ unitSquare) ∧
    ∀ i j, i ≠ k → j ≠ k → i ≠ j →
      interior (c.rect i).toSet ∩ interior (c.rect j).toSet = ∅

/-- Replace a single tile in any finite prefix by a chart for its entire tail.
The selected tile may have any orientation in the original placement. -/
theorem fitsExcept_of_chart {N k : ℕ} (hk : k < N)
    (hprefix : RectangleLimit.PrefixFits N) {W H : ℝ} (chart : TailChart (N+1) W H)
    (hW : W ≤ 1 / ((k : ℝ)+1)) (hH : H ≤ 1 / ((k : ℝ)+2)) : FitsExcept k := by
  obtain ⟨r,rw',rh,rin,rapart⟩ := hprefix
  let host := r ⟨k,hk⟩
  let e := RectangleLimit.placementMap host.start host.rotation
  let fresh := fun q => place host (N+1) q (chart.x q) (chart.y q)
  let all := fun n => if hn : n < N then r ⟨n,hn⟩ else fresh (n-N)
  have freshset q : (fresh q).toSet = e '' tileBox (N+1) q (chart.x q) (chart.y q) :=
    place_set host (Nat.succ_pos N) q _ _
  have hwin : 0 < host.width := by dsimp [host]; rw [rw']; positivity
  have hhin : 0 < host.height := by dsimp [host]; rw [rh]; positivity
  have into q : (fresh q).toSet ⊆ host.toSet := by
    rw [freshset]
    change e '' _ ⊆ e '' (scale host.width host.height '' unitSquare)
    rw [scaled_unit hwin hhin]
    apply Set.image_mono
    apply (chart.fits q).trans
    apply Set.prod_mono <;> apply Set.Icc_subset_Icc le_rfl
    · simpa only [host,rw'] using hW
    · simpa only [host,rh] using hH
  have fsep (i j : ℕ) (hne : i ≠ j) : interior (fresh i).toSet ∩ interior (fresh j).toSet = ∅ := by
    rw [freshset, freshset, ← e.image_interior, ← e.image_interior,
      ← Set.image_inter e.injective, chart.apart hne, Set.image_empty]
  have cast_index (n : ℕ) (hn : ¬n < N) : ((N+1 : ℕ) : ℝ) + ((n-N : ℕ) : ℝ) = (n : ℝ)+1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_add_one]
    ring
  let c : Configuration := {
    rect := all
    rect_width n := by
      by_cases hn : n < N
      · simpa [all,hn] using rw' ⟨n,hn⟩
      · simp only [all,dif_neg hn,fresh,place,cast_index n hn]
    rect_height n := by
      by_cases hn : n < N
      · simpa [all,hn] using rh ⟨n,hn⟩
      · simp only [all,dif_neg hn,fresh,place,cast_index n hn]
        ring_nf }
  refine ⟨c, ?_, ?_⟩
  · intro n _
    change (all n).toSet ⊆ _
    by_cases hn : n < N
    · simpa [all,hn] using rin ⟨n,hn⟩
    · simpa only [all,dif_neg hn] using (into (n-N)).trans (rin ⟨k,hk⟩)
  · have mixed (n q : ℕ) (hn : n < N) (hnk : n ≠ k) :
        interior (r ⟨n,hn⟩).toSet ∩ interior (fresh q).toSet = ∅ := by
      apply Set.eq_empty_of_subset_empty
      exact (Set.inter_subset_inter_right _ (interior_mono (into q))).trans
        (rapart (i := ⟨n,hn⟩) (j := ⟨k,hk⟩) (fun h => hnk (congrArg Fin.val h))).le
    intro i j hik hjk hij
    change interior (all i).toSet ∩ interior (all j).toSet = ∅
    by_cases hi : i < N <;> by_cases hj : j < N
    · simpa [all,hi,hj] using rapart (i := ⟨i,hi⟩) (j := ⟨j,hj⟩) (fun h => hij (congrArg Fin.val h))
    · simpa only [all,dif_pos hi,dif_neg hj] using mixed i (j-N) hi hik
    · rw [Set.inter_comm]
      simpa only [all,dif_neg hi,dif_pos hj] using mixed j (i-N) hj hjk
    · simpa only [all,dif_neg hi,dif_neg hj] using fsep (i-N) (j-N) (by omega)

theorem pack_iff_unbounded_omissions :
    (type_of% @Mathoverflow34145.rectangles_pack_unit_square) ↔
    ∀ N, ∃ k ≥ N, FitsExcept k := by
  constructor
  · rintro ⟨c, hc, hd⟩ N
    exact ⟨N, le_rfl, c, fun n _ => hc n, fun _ _ _ _ h => hd h⟩
  · intro h
    apply RectangleLimit.pack_of_every_prefix
    intro N
    obtain ⟨k,hk,c,hc,hd⟩ := h N
    have hne (i : Fin N) : i.val ≠ k := by omega
    exact ⟨fun i => c.rect i, fun i => c.rect_width i, fun i => c.rect_height i,
      fun i => hc i (hne i), fun i j hij => hd i j (hne i) (hne j) (fun e => hij (Fin.ext e))⟩

end RectangleRepair
