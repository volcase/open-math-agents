import RectangleTailChart
import RectangleNextFit
import RectangleExtend65535

/-! Packing every harmonic rectangle except one in the exact unit square. -/
namespace RectangleRepair

open Set

/-- Next-fit shelves produce a chart in any rectangle meeting the stated
width and area conditions. `1/D` is the exact area of the infinite tail. -/
theorem chart_of_shelf_bound {D : ℕ} (hD : 0 < D) {W H : ℝ}
    (hw : 1/(D : ℝ) < W)
    (ha : 1/(D : ℝ) ≤ (W - 1/(D : ℝ))*(H - 1/((D : ℝ)+1))) :
    Nonempty (TailChart D W H) := by
  let w := fun q : ℕ => 1 / ((D : ℝ)+q)
  let h := fun q : ℕ => 1 / ((D : ℝ)+q+1)
  have dpos : 0 < (D : ℝ) := by exact_mod_cast hD
  have hmax (q) : w q ≤ 1/(D : ℝ) :=
    one_div_le_one_div_of_le dpos (le_add_of_nonneg_right (Nat.cast_nonneg q))
  have decrease : Antitone h := by
    intro i j hij
    apply one_div_le_one_div_of_le (by positivity)
    have hle : (i : ℝ) ≤ j := by exact_mod_cast hij
    linarith
  have area (n : ℕ) : ∑ q ∈ Finset.range n, w q * h q ≤ (W-1/(D:ℝ))*(H-h 0) := by
    dsimp [w,h]
    rw [RectangleNextFit.harmonic_sum D hD n]
    simp only [Nat.cast_zero, add_zero]
    exact (sub_le_self _ (by positivity)).trans ha
  obtain ⟨x,y,inside,sep⟩ := RectangleNextFit.pack w h W H (1/(D : ℝ))
    (fun i => by dsimp [w]; positivity) (fun i => by dsimp [h]; positivity)
    hmax hw decrease area
  refine ⟨⟨x,y,?_,?_⟩⟩
  · intro q
    obtain ⟨hx,hx',hy,hy'⟩ := inside q
    exact Set.prod_mono (Set.Icc_subset_Icc hx hx') (Set.Icc_subset_Icc hy hy')
  · have ord (i j : ℕ) (hij : i < j) :
        interior (tileBox D i (x i) (y i)) ∩ interior (tileBox D j (x j) (y j)) = ∅ := by
      apply Set.eq_empty_iff_forall_notMem.2
      intro p hp
      simp only [tileBox, interior_prod_eq, interior_Icc, Set.mem_inter_iff,
        Set.mem_prod, Set.mem_Ioo] at hp
      rcases sep i j hij with hor | vert
      · exact (hp.1.1.2.trans_le hor).not_gt hp.2.1.1
      · exact (hp.1.2.2.trans_le vert).not_gt hp.2.2.1
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact ord i j h
    · rw [Set.inter_comm]
      exact ord j i h

/-- A packing of the first N pieces suffices to pack every piece except the
one with zero-based index k, as soon as N+1 is at least (k+3)². -/
theorem omission_of_prefix {N k : ℕ} (hprefix : RectangleLimit.PrefixFits N)
    (hsize : (k+3)^2 ≤ N+1) : FitsExcept k := by
  let D := N+1
  let s : ℝ := (k : ℝ)+2
  have dpos : (0 : ℝ) < D := by dsimp [D]; positivity
  have spos : 0 < s := by dsimp [s]; positivity
  have hsize' : (s+1)^2 ≤ (D : ℝ) := by
    dsimp [s,D]
    push_cast
    have hc : ((k : ℝ)+3)^2 ≤ (N : ℝ)+1 := by exact_mod_cast hsize
    linarith
  have hprod : s*(s+1) ≤ (D : ℝ) := by nlinarith [hsize']
  have hfrac : 1/(s+1) ≤ 1/s - 1/(D : ℝ) := by
    have s1 : 0 < s+1 := by positivity
    field_simp [spos, s1, dpos]
    nlinarith [hprod]
  have hfrac' : 1/(s+1) ≤ 1/s - 1/((D : ℝ)+1) :=
    hfrac.trans (sub_le_sub_left (one_div_le_one_div_of_le dpos (by linarith)) _)
  have hw : 1/(D : ℝ) < 1/s := by
    have : 0 < 1/(s+1) := by positivity
    linarith
  have ha : 1/(D : ℝ) ≤ (1/s - 1/(D : ℝ))*(1/s - 1/((D : ℝ)+1)) := calc
    _ ≤ 1/(s+1)^2 := one_div_le_one_div_of_le (by positivity) hsize'
    _ = (1/(s+1)) * (1/(s+1)) := by rw [pow_two, one_div_mul_one_div]
    _ ≤ _ := mul_le_mul hfrac hfrac' (by positivity) ((by positivity : 0 ≤ 1/(s+1)).trans hfrac)
  obtain ⟨chart⟩ := chart_of_shelf_bound (Nat.succ_pos N) hw ha
  have hk : k < N := by nlinarith
  exact fitsExcept_of_chart hk hprefix chart
    (one_div_le_one_div_of_le (by positivity) (by dsimp [s]; linarith)) le_rfl

/-- In one-based mathematical notation, any single tile R_j for 1 ≤ j ≤ 254
can be omitted and every remaining tile then fits in the exact unit square. -/
theorem except_one_through_254 (j : ℕ) (hj : 1 ≤ j) (hmax : j ≤ 254) :
    FitsExcept (j-1) := by
  apply omission_of_prefix (RectangleExtend.prefixes_through_65535 (n := 65535) le_rfl)
  calc
    (j-1+3)^2 ≤ 256^2 := Nat.pow_le_pow_left (by omega) 2
    _ = 65535+1 := by decide

end RectangleRepair
