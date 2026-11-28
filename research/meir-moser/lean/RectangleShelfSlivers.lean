import Mathlib

/-! Place the rectangles with indices `j²` through `(j+1)²-1` on a shelf,
with horizontal sides `1/i` and common top height `1/(j²+1)`. This file
estimates the empty rectangles between the tile tops and that shelf height.
-/

namespace RectangleShelfSlivers

open Finset

noncomputable def height (j s : ℕ) : ℝ :=
  1 / ((j : ℝ)^2 + 1) - 1 / ((j : ℝ)^2 + s + 1)

noncomputable def area (j s : ℕ) : ℝ := height j s / ((j : ℝ)^2 + s)

noncomputable def thinArea (j : ℕ) (t : ℝ) : ℝ :=
  ∑ s ∈ (range (2*j+1)).filter (fun s => height j s ≤ t), area j s

theorem height_formula (j s : ℕ) :
    height j s = (s : ℝ) / (((j : ℝ)^2+1)*((j : ℝ)^2+s+1)) := by
  unfold height
  field_simp
  ring

private theorem area_upper {j : ℕ} (hj : 1 ≤ j) (s : ℕ) :
    area j s ≤ (s : ℝ) / (j : ℝ)^6 := by
  have jp : (0 : ℝ) < j := by exact_mod_cast hj
  rw [area, height_formula, div_div]
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  calc
    (j : ℝ)^6 = (j:ℝ)^2 * (j:ℝ)^2 * (j:ℝ)^2 := by ring
    _ ≤ _ := by gcongr <;> linarith

private theorem triangle (k : ℕ) : (∑ i ∈ range (k+1), (i:ℝ)) = k*(k+1)/2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, ih]
    push_cast
    ring

private theorem triangular_bound {j : ℕ} (hj : 1 ≤ j) (t R : ℝ) (hR : 0 ≤ R)
    (hbound : ∀ s < 2*j+1, height j s ≤ t → (s : ℝ) ≤ R) :
    thinArea j t ≤ R*(R+1)/(2*(j:ℝ)^6) := by
  classical
  let S := (range (2*j+1)).filter (fun s => height j s ≤ t)
  have incl : S ⊆ range (⌊R⌋₊+1) := by
    intro s hs
    obtain ⟨hs,ht⟩ := mem_filter.mp hs
    exact mem_range.mpr (Nat.lt_succ_of_le ((Nat.le_floor_iff hR).2
      (hbound s (mem_range.mp hs) ht)))
  calc
    thinArea j t ≤ ∑ s ∈ S, ((s:ℝ)/(j:ℝ)^6) := sum_le_sum fun s _ => area_upper hj s
    _ ≤ ∑ s ∈ range (⌊R⌋₊+1), ((s:ℝ)/(j:ℝ)^6) :=
      sum_le_sum_of_subset_of_nonneg incl (fun i _ _ => by positivity)
    _ = (⌊R⌋₊:ℝ)*((⌊R⌋₊:ℝ)+1)/(2*(j:ℝ)^6) := by rw [← sum_div, triangle]; ring
    _ ≤ _ := by gcongr <;> exact Nat.floor_le hR

private theorem early_offset {j s : ℕ} {n : ℝ} (hj : 64 ≤ j) (hs : s < 2*j+1)
    (hn : 0 < n) (ht : height j s ≤ 1/n) :
    (s : ℝ) ≤ (11/10:ℝ)*(j:ℝ)^4/n := by
  have j64 : (64:ℝ) ≤ j := by exact_mod_cast hj
  have pos : (0:ℝ) < j := by linarith
  have s2 : (s:ℝ) ≤ 2*j := by exact_mod_cast (show s ≤ 2*j by omega)
  rw [height_formula, div_le_div_iff₀ (by positivity) hn, one_mul] at ht
  apply (le_div_iff₀ hn).2
  calc
    (s:ℝ)*n ≤ ((j:ℝ)^2+1)*((j:ℝ)^2+s+1) := ht
    _ ≤ ((j:ℝ)^2+1)*((j:ℝ)^2+2*j+1) := by gcongr
    _ ≤ (11/10:ℝ)*(j:ℝ)^4 := by
      have h1 : (j:ℝ)^2+1 ≤ (101/100:ℝ)*(j:ℝ)^2 := by nlinarith [sq_nonneg ((j:ℝ)-64)]
      have h2 : (j:ℝ)^2+2*j+1 ≤ (108/100:ℝ)*(j:ℝ)^2 := by nlinarith [sq_nonneg ((j:ℝ)-64)]
      calc
        _ ≤ ((101/100:ℝ)*(j:ℝ)^2)*((108/100:ℝ)*(j:ℝ)^2) := by gcongr
        _ ≤ _ := by nlinarith [show (0:ℝ) ≤ (j:ℝ)^4 by positivity]

private theorem early {j : ℕ} {n : ℝ} (hj : 64 ≤ j) (hn : 0 < n) :
    thinArea j (1/n) ≤ (121/200:ℝ)*(j:ℝ)^2/n^2 + (11/20:ℝ)/(n*(j:ℝ)^2) := by
  have h := triangular_bound (j:=j) (by omega) (1/n) ((11/10:ℝ)*(j:ℝ)^4/n)
    (by positivity) (fun s hs ht => early_offset hj hs hn ht)
  have jp : (0:ℝ) < j := by exact_mod_cast (show 0 < j by omega)
  convert h using 1
  field_simp
  ring

private theorem late {j : ℕ} (hj : 64 ≤ j) (t : ℝ) :
    thinArea j t ≤ (202/100:ℝ)/(j:ℝ)^4 := by
  have j64 : (64:ℝ) ≤ j := by exact_mod_cast hj
  have jp : (0:ℝ) < j := by linarith
  have h := triangular_bound (j:=j) (by omega) t (2*(j:ℝ)) (by positivity)
    (fun s hs _ => by exact_mod_cast (show s ≤ 2*j by omega))
  apply h.trans
  field_simp
  nlinarith [mul_nonneg (show (0:ℝ) ≤ (j:ℝ)^5 by positivity) (show 0 ≤ (j:ℝ)-50 by linarith)]

private theorem nonneg (j : ℕ) (t : ℝ) : 0 ≤ thinArea j t := by
  apply sum_nonneg
  intro s _
  rw [area, height_formula]
  positivity

private theorem telesc (f u : ℕ → ℝ) (a b : ℕ) (hab : a ≤ b)
    (h : ∀ j ≥ a, j < b → f j ≤ u (j+1)-u j) :
    ∑ j ∈ Ico a b, f j ≤ u b-u a := by
  induction b, hab using Nat.le_induction with
  | base => simp
  | succ b hab ih =>
    rw [sum_Ico_succ_top hab]
    linarith [ih (fun j hj h' => h j hj (by omega)), h b hab (by omega)]

private theorem early_sum_precise (f : ℕ → ℝ) (b : ℕ) (hb : 64 ≤ b) {n A B : ℝ}
    (hn : 0 < n) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hrow : ∀ j ≥ 64, f j ≤ A*(j:ℝ)^2/n^2 + B/(n*(j:ℝ)^2)) :
    ∑ j ∈ Ico 64 b, f j ≤ (A/3)*(b:ℝ)^3/n^2 + (B/63)/n - (A/3)*64^3/n^2 := by
  let u := fun (j : ℕ) => (A/3)*(j:ℝ)^3/n^2 - B/n/((j:ℝ)-1)
  have h := telesc f u 64 b hb (by
    intro j hj _
    have j64 : (64:ℝ) ≤ j := by exact_mod_cast hj
    have jp : (0:ℝ) < j := by linarith
    have jm : 0 < (j:ℝ)-1 := by linarith
    apply (hrow j hj).trans
    dsimp [u]
    have a : (j:ℝ)^2 ≤ (((j:ℝ)+1)^3-(j:ℝ)^3)/3 := by nlinarith
    have z : 1/(j:ℝ)^2 ≤ 1/((j:ℝ)-1)-1/(j:ℝ) := by field_simp; nlinarith
    have aa := mul_le_mul_of_nonneg_left a (show 0 ≤ A/n^2 by positivity)
    have zz := mul_le_mul_of_nonneg_left z (show 0 ≤ B/n by positivity)
    push_cast
    convert add_le_add aa zz using 1 <;> ring)
  apply h.trans
  dsimp [u]
  have j1 : 0 < (b:ℝ)-1 := sub_pos.mpr (by exact_mod_cast (show 1 < b by omega))
  have q : 0 ≤ B/n/((b:ℝ)-1) := by positivity
  have eq : B/n/(64-1) = (B/63)/n := by ring
  linarith only [q,eq]

private theorem early_sum_of (f : ℕ → ℝ) (b : ℕ) (hb : 64 ≤ b) {n A B : ℝ}
    (hn : 0 < n) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hrow : ∀ j ≥ 64, f j ≤ A*(j:ℝ)^2/n^2 + B/(n*(j:ℝ)^2)) :
    ∑ j ∈ Ico 64 b, f j ≤ (A/3)*(b:ℝ)^3/n^2 + (B/63)/n := by
  apply (early_sum_precise f b hb hn hA hB hrow).trans
  exact sub_le_self _ (by positivity)

private theorem late_sum_of (f : ℕ → ℝ) (a b : ℕ) (ha : 64 ≤ a) (hb : a ≤ b)
    {C : ℝ} (hC : 0 ≤ C) (hrow : ∀ j ≥ a, f j ≤ C/(j:ℝ)^4) :
    ∑ j ∈ Ico a b, f j ≤ (C/3)/((a:ℝ)-1)^3 := by
  let u := fun (j : ℕ) => -(C/3)/((j:ℝ)-1)^3
  have h := telesc f u a b hb (by
    intro j hj _
    have j64 : (64:ℝ) ≤ j := by exact_mod_cast ha.trans hj
    have jp : 0 < (j:ℝ) := by linarith
    have jm : 0 < (j:ℝ)-1 := by linarith
    apply (hrow j hj).trans
    dsimp [u]
    simp only [Nat.cast_add, Nat.cast_one, add_sub_cancel_right]
    have a : 1/(j:ℝ)^4 ≤ ((1/((j:ℝ)-1)^3)-(1/(j:ℝ)^3))/3 := by
      field_simp [jp.ne',jm.ne']
      nlinarith [sq_nonneg ((j:ℝ)-1)]
    convert mul_le_mul_of_nonneg_left a hC using 1 <;> ring)
  apply h.trans
  dsimp [u]
  have bp : 0 < (b:ℝ)-1 := by
    have : (64:ℝ) ≤ b := by exact_mod_cast ha.trans hb
    linarith
  simp only [neg_div]
  linarith [show 0 ≤ (C/3)/((b:ℝ)-1)^3 by positivity]

private theorem early_sum (b : ℕ) (hb : 64 ≤ b) {n : ℝ} (hn : 0 < n) :
    ∑ j ∈ Ico 64 b, thinArea j (1/n) ≤
    (121/600:ℝ)*(b:ℝ)^3/n^2 + (11/1260:ℝ)/n := by
  convert early_sum_of (fun j => thinArea j (1/n)) b hb hn
    (show 0 ≤ (121/200:ℝ) by norm_num) (show 0 ≤ (11/20:ℝ) by norm_num)
    (fun _ hj => early hj hn) using 1
  ring

private theorem late_sum (a b : ℕ) (ha : 64 ≤ a) (hb : a ≤ b) (t : ℝ) :
    ∑ j ∈ Ico a b, thinArea j t ≤ (101/150:ℝ)/((a:ℝ)-1)^3 := by
  convert late_sum_of (fun j => thinArea j t) a b ha hb (show 0 ≤ (202/100:ℝ) by norm_num)
    (fun _ hj => late (ha.trans hj) t) using 1
  ring
private theorem nearby_cube (n : ℕ) : ∃ J : ℕ, J^3 ≤ n ∧ n < (J+1)^3 := by
  have big : ∃ j : ℕ, n < j^3 := by
    refine ⟨2*n+1, ?_⟩
    nlinarith [Nat.zero_le (n^2), Nat.zero_le (n^3)]
  have h := Nat.find_spec big
  cases eq : Nat.find big with
  | zero => simp [eq] at h
  | succ J =>
    have hm := Nat.find_min big (show J < Nat.find big by omega)
    exact ⟨J, by omega, by simpa [eq] using h⟩

/-- Uniform geometric budget at every future resolution. The sum includes all
staircase remnants no taller than `1/n` up to any chosen finite horizon. -/
theorem thin_area_budget (n b : ℕ) (hn : 0 < n) :
    ∑ j ∈ Ico 64 b, thinArea j (1/(n:ℝ)) ≤ 4/(5*(n:ℝ)) := by
  have np : (0:ℝ) < n := by exact_mod_cast hn
  by_cases hb : 64 ≤ b
  · obtain ⟨J, lo, hi⟩ := nearby_cube (2*n)
    by_cases hj : 64 ≤ J
    · let B := max (J+1) b
      have ext : ∑ j ∈ Ico 64 b, thinArea j (1/(n:ℝ)) ≤
          ∑ j ∈ Ico 64 B, thinArea j (1/(n:ℝ)) :=
        sum_le_sum_of_subset_of_nonneg (Ico_subset_Ico_right (le_max_right ..))
          (fun i _ _ => nonneg i _)
      apply ext.trans
      rw [← sum_Ico_consecutive _ (show 64 ≤ J+1 by omega) (show J+1 ≤ B from le_max_left ..)]
      have e := early_sum (J+1) (by omega) np
      have l := late_sum (J+1) B (by omega) (le_max_left ..) (1/(n:ℝ))
      apply (add_le_add e l).trans
      push_cast
      have jr : (64:ℝ) ≤ J := by exact_mod_cast hj
      have jp : (0:ℝ) < J := by linarith
      have lo' : (J:ℝ)^3 ≤ 2*n := by exact_mod_cast lo
      have hi' : 2*(n:ℝ) < ((J:ℝ)+1)^3 := by exact_mod_cast hi
      have ratio : ((J:ℝ)+1)^3 ≤ (21/20:ℝ)*(J:ℝ)^3 := by
        have hfac : (J:ℝ)+1 ≤ (65/64:ℝ)*J := by linarith
        have hc := pow_le_pow_left₀ (show 0 ≤ (J:ℝ)+1 by positivity) hfac 3
        nlinarith [show (0:ℝ) ≤ (J:ℝ)^3 by positivity]
      have e' : (121/600:ℝ)*((J:ℝ)+1)^3/(n:ℝ)^2 ≤ (121/600*21/10:ℝ)/n := by
        field_simp
        nlinarith [ratio, lo',
          mul_nonneg (show 0 ≤ 2*(n:ℝ) - (J:ℝ)^3 by linarith) np.le,
          mul_nonneg (show 0 ≤ (21/20:ℝ)*(J:ℝ)^3-((J:ℝ)+1)^3 by linarith) np.le]
      have l' : (101/150:ℝ)/(J:ℝ)^3 ≤ (101/150*21/40:ℝ)/n := by
        field_simp
        linarith
      simp only [add_sub_cancel_right]
      calc
        _ ≤ (121/600*21/10:ℝ)/n + (11/1260:ℝ)/n + (101/150*21/40:ℝ)/n := by linarith
        _ ≤ _ := by field_simp; norm_num
    · apply (late_sum 64 b le_rfl hb (1/(n:ℝ))).trans
      have upper : J+1 ≤ 64 := by omega
      have nmax := hi.trans_le (Nat.pow_le_pow_left upper 3)
      norm_num at nmax ⊢
      field_simp
      exact_mod_cast (by omega : 101*5*n ≤ 37507050*4)
  · rw [Ico_eq_empty_of_le (by omega : b ≤ 64)]
    simp
    positivity

/-! Splitting each square-index block into four shorter shelves makes the
initial shelf narrow enough for an approximately 0.009 by 0.009 chamber. -/

def rowStart (j b : ℕ) := j^2 + b * (j/2+1)

noncomputable def rise (j b s : ℕ) : ℝ :=
  1 / ((rowStart j b : ℝ)+1) - 1 / ((rowStart j b : ℝ)+s+1)

private theorem rise_eq (j b s : ℕ) : rise j b s =
    (s:ℝ)/(((rowStart j b : ℝ)+1)*((rowStart j b : ℝ)+s+1)) := by
  unfold rise
  field_simp
  ring

noncomputable def shortRow (j b : ℕ) (t : ℝ) : ℝ :=
  ∑ s ∈ (range (j/2+1)).filter (fun s =>
    rowStart j b + s < (j+1)^2 ∧ rise j b s ≤ t),
    rise j b s / ((rowStart j b : ℝ)+s)

noncomputable def fourRows (j : ℕ) (t : ℝ) : ℝ := ∑ b ∈ range 4, shortRow j b t

/-- The four blocks account for each original tile once. -/
theorem unique_short_row (j i : ℕ) (lo : j^2 ≤ i) (hi : i < (j+1)^2) :
    ∃! p : ℕ × ℕ, p.1 < 4 ∧ p.2 < j/2+1 ∧ rowStart j p.1 + p.2 = i := by
  let w := j/2+1
  have wp : 0 < w := by dsimp [w]; omega
  have hspan : i-j^2 < 4*w := by dsimp [w]; ring_nf at hi; omega
  refine ⟨((i-j^2)/w,(i-j^2)%w), ⟨(Nat.div_lt_iff_lt_mul wp).2 hspan,
    Nat.mod_lt _ wp, ?_⟩, ?_⟩
  · dsimp [rowStart]
    change j^2 + (i-j^2)/w*w + (i-j^2)%w = i
    have := Nat.div_add_mod (i-j^2) w
    rw [Nat.mul_comm w] at this
    omega
  · rintro ⟨b,s⟩ ⟨_,hs,h⟩
    change s < w at hs
    change j^2+b*w+s=i at h
    have eq : i-j^2 = s+w*b := by rw [Nat.mul_comm w]; omega
    rw [eq]
    simp [Nat.add_mul_div_left _ _ wp, Nat.div_eq_of_lt hs,Nat.mod_eq_of_lt hs]

private theorem short_bound (j b : ℕ) (hj : 64 ≤ j) (t R : ℝ) (hR : 0 ≤ R)
    (hc : ∀ s < j/2+1, rowStart j b+s < (j+1)^2 → rise j b s ≤ t → (s:ℝ) ≤ R) :
    shortRow j b t ≤ R*(R+1)/(2*(j:ℝ)^6) := by
  classical
  have js : (j:ℝ)^2 ≤ rowStart j b := by
    dsimp [rowStart]; push_cast; exact le_add_of_nonneg_right (by positivity)
  let S := (range (j/2+1)).filter (fun s =>
    rowStart j b+s < (j+1)^2 ∧ rise j b s ≤ t)
  have incl : S ⊆ range (⌊R⌋₊+1) := by
    intro s hs
    obtain ⟨hs, hk, ht⟩ := mem_filter.mp hs
    exact mem_range.mpr (Nat.lt_succ_of_le ((Nat.le_floor_iff hR).2 (hc s (mem_range.mp hs) hk ht)))
  have jp : (0:ℝ) < j := by exact_mod_cast (show 0 < j by omega)
  calc
    shortRow j b t ≤ ∑ s ∈ S, ((s:ℝ)/(j:ℝ)^6) := by
      apply sum_le_sum
      intro s _
      rw [rise_eq,div_div]
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      calc
        (j:ℝ)^6 = (j:ℝ)^2*(j:ℝ)^2*(j:ℝ)^2 := by ring
        _ ≤ _ := by gcongr <;> linarith
    _ ≤ ∑ s ∈ range (⌊R⌋₊+1), ((s:ℝ)/(j:ℝ)^6) :=
      sum_le_sum_of_subset_of_nonneg incl (fun i _ _ => by positivity)
    _ = (⌊R⌋₊:ℝ)*((⌊R⌋₊:ℝ)+1)/(2*(j:ℝ)^6) := by rw [← sum_div, triangle]; ring
    _ ≤ _ := by gcongr <;> exact Nat.floor_le hR

private theorem four_early {j : ℕ} (hj : 64 ≤ j) {n : ℝ} (hn : 0 < n) :
    fourRows j (1/n) ≤ (512/225:ℝ)*(j:ℝ)^2/n^2 + (32/15:ℝ)/(n*(j:ℝ)^2) := by
  have jr : (64:ℝ) ≤ j := by exact_mod_cast hj
  have jp : (0:ℝ) < j := by linarith
  let R := (16/15:ℝ)*(j:ℝ)^4/n
  have hr b := short_bound j b hj (1/n) R (by dsimp [R]; positivity) (by
    intro s _ hk ht
    rw [rise_eq, div_le_div_iff₀ (by positivity) hn, one_mul] at ht
    have bound : (rowStart j b : ℝ) + s + 1 ≤ ((j:ℝ)+1)^2 := by
      exact_mod_cast (show rowStart j b+s+1 ≤ (j+1)^2 by omega)
    apply (le_div_iff₀ hn).2
    calc
      (s:ℝ)*n ≤ _ := ht
      _ ≤ (((j:ℝ)+1)^2)*(((j:ℝ)+1)^2) := by gcongr; linarith
      _ ≤ (16/15:ℝ)*(j:ℝ)^4 := by
        have z := pow_le_pow_left₀ (show 0 ≤ (j:ℝ)+1 by positivity)
          (show (j:ℝ)+1 ≤ (65/64:ℝ)*j by linarith) 4
        nlinarith [show (0:ℝ) ≤ (j:ℝ)^4 by positivity])
  apply (sum_le_sum (fun b (_ : b ∈ range 4) => hr b)).trans
  simp [R]
  field_simp
  ring_nf
  norm_num

private theorem four_late {j : ℕ} (hj : 64 ≤ j) (t : ℝ) :
    fourRows j t ≤ (33/64:ℝ)/(j:ℝ)^4 := by
  have jr : (64:ℝ) ≤ j := by exact_mod_cast hj
  have jp : (0:ℝ) < j := by linarith
  have hr b := short_bound j b hj t ((j:ℝ)/2) (by positivity) (by
    intro s hs _ _
    apply (le_div_iff₀ (by norm_num)).2
    exact_mod_cast (show s*2 ≤ j by omega))
  apply (sum_le_sum (fun b (_ : b ∈ range 4) => hr b)).trans
  simp
  field_simp
  nlinarith [mul_nonneg (show 0 ≤ (j:ℝ)^5 by positivity) (show 0 ≤ (j:ℝ)-64 by linarith)]

private theorem four_nonneg (j : ℕ) (t : ℝ) : 0 ≤ fourRows j t := by
  apply sum_nonneg
  intro b _
  apply sum_nonneg
  intro s _
  rw [rise_eq]
  positivity

theorem short_shelf_budget_precise (n b : ℕ) (hn : 0 < n) :
    ∑ j ∈ Ico 64 b, fourRows j (1/(n:ℝ)) ≤ 4/(5*(n:ℝ)) -
      (if 524288 ≤ n then (512/675:ℝ)*64^3/(n:ℝ)^2 else 0) := by
  have np : (0:ℝ) < n := by exact_mod_cast hn
  by_cases hb : 64 ≤ b
  · obtain ⟨J, lo, hi⟩ := nearby_cube (n/2)
    by_cases hj : 64 ≤ J
    · let B := max (J+1) b
      apply (sum_le_sum_of_subset_of_nonneg (Ico_subset_Ico_right (le_max_right (J+1) b))
        (fun i _ _ => four_nonneg i (1/(n:ℝ)))).trans
      rw [← sum_Ico_consecutive _ (show 64 ≤ J+1 by omega) (show J+1 ≤ B from le_max_left ..)]
      have e := early_sum_precise (fun j => fourRows j (1/(n:ℝ))) (J+1) (by omega) np
        (show 0 ≤ (512/225:ℝ) by norm_num) (show 0 ≤ (32/15:ℝ) by norm_num)
        (fun _ hj => four_early hj np)
      have l := late_sum_of (fun j => fourRows j (1/(n:ℝ))) (J+1) B (by omega) (le_max_left ..)
        (show 0 ≤ (33/64:ℝ) by norm_num) (fun _ h => four_late (by omega) _)
      apply (add_le_add e l).trans
      push_cast
      have jr : (64:ℝ) ≤ J := by exact_mod_cast hj
      have jp : (0:ℝ) < J := by linarith
      have lo' : 2*(J:ℝ)^3 ≤ n := by exact_mod_cast (show 2*J^3 ≤ n by omega)
      have hi' : (n:ℝ) < 2*((J:ℝ)+1)^3 := by exact_mod_cast (show n < 2*(J+1)^3 by omega)
      have ratio : ((J:ℝ)+1)^3 ≤ (21/20:ℝ)*(J:ℝ)^3 := by
        have hc := pow_le_pow_left₀ (show 0 ≤ (J:ℝ)+1 by positivity)
          (show (J:ℝ)+1 ≤ (65/64:ℝ)*J by linarith) 3
        nlinarith [show (0:ℝ) ≤ (J:ℝ)^3 by positivity]
      have e' : (512/225/3:ℝ)*((J:ℝ)+1)^3/(n:ℝ)^2 ≤ (512/225/3*21/40:ℝ)/n := by
        field_simp
        nlinarith [mul_nonneg (show 0 ≤ (n:ℝ)-2*(J:ℝ)^3 by linarith) np.le,
          mul_nonneg (show 0 ≤ (21/20:ℝ)*(J:ℝ)^3-((J:ℝ)+1)^3 by linarith) np.le]
      have l' : (33/64/3:ℝ)/(J:ℝ)^3 ≤ (33/64/3*21/10:ℝ)/n := by field_simp; linarith
      simp only [add_sub_cancel_right]
      have small : (512/225/3*21/40:ℝ)/n + (32/15/63:ℝ)/n + (33/64/3*21/10:ℝ)/n ≤
          4/(5*(n:ℝ)) := by field_simp; norm_num
      have hstart : 524288 ≤ n := by
        have hJ := Nat.pow_le_pow_left hj 3
        norm_num at hJ
        omega
      rw [if_pos hstart]
      linarith only [e', l', small]
    · apply (late_sum_of (fun j => fourRows j (1/(n:ℝ))) 64 b le_rfl hb
        (show 0 ≤ (33/64:ℝ) by norm_num) (fun _ h => four_late h _)).trans
      have upper : J+1 ≤ 64 := by omega
      have nmax := hi.trans_le (Nat.pow_le_pow_left upper 3)
      have hstart : ¬524288 ≤ n := by norm_num at nmax; omega
      rw [if_neg hstart, sub_zero]
      norm_num at nmax ⊢
      field_simp
      have hh : (n:ℝ) ≤ 524288 := by exact_mod_cast (show n ≤ 524288 by omega)
      linarith
  · rw [Ico_eq_empty_of_le (by omega : b ≤ 64)]
    simp only [sum_empty]
    split_ifs with h
    · have hm : (524288:ℝ) ≤ n := by exact_mod_cast h
      field_simp
      linarith
    · simp
      positivity

theorem short_shelf_budget (n b : ℕ) (hn : 0 < n) :
    ∑ j ∈ Ico 64 b, fourRows j (1/(n:ℝ)) ≤ 4/(5*(n:ℝ)) := by
  apply (short_shelf_budget_precise n b hn).trans
  apply sub_le_self
  split_ifs <;> positivity

/-- Bounding all of the slivers without imposing a scale is stronger at small n. -/
theorem short_shelf_total (b : ℕ) (t : ℝ) :
    ∑ j ∈ Ico 64 b, fourRows j t ≤ 11/(64*63^3:ℝ) := by
  by_cases h : 64 ≤ b
  · convert late_sum_of (fun j => fourRows j t) 64 b le_rfl h
      (show 0 ≤ (33/64:ℝ) by norm_num) (fun _ h => four_late h _) using 1
    norm_num
  · rw [Ico_eq_empty_of_le (by omega : b ≤ 64)]
    norm_num

end RectangleShelfSlivers
