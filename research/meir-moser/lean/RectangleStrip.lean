import RectangleFinite

/-! The entire harmonic sequence fits in a rectangle of width one and height
1 + 1/2048, or in a square of side 1 + 1/4096. The shelf proof adapts the construction by
@steveDOTdigital in the repository's 501/500 proof. -/

namespace RectangleStrip

open Mathoverflow34145 Set

private def level (n : ℕ) := (n+1).log2
private def base (n : ℕ) : ℝ := 2 ^ level n
private noncomputable def left (n : ℕ) : ℝ := ((n : ℝ) + 1 - base n) / base n
private noncomputable def bottom (k n : ℕ) : ℝ := 1 + 2 / (2 : ℝ)^k - 2/base n

private theorem pos (n : ℕ) : 0 < base n := pow_pos (by norm_num) _

private theorem extent (n : ℕ) : base n ≤ (n : ℝ)+1 ∧ (n : ℝ)+2 ≤ 2*base n := by
  have lo := Nat.log2_self_le (Nat.succ_ne_zero n)
  have hi := Nat.lt_log2_self (n := n+1)
  rw [pow_succ] at hi
  have hi' : n+2 ≤ 2 * 2^(level n) := by
    unfold level
    rw [Nat.mul_comm]
    omega
  unfold base level at *
  constructor
  · exact_mod_cast lo
  · exact_mod_cast hi'

private noncomputable def cfg (k : ℕ) : Configuration where
  rect n := ⟨1/(n+1), 1/(n+2), (left n, bottom k n), 0⟩
  rect_width _ := rfl
  rect_height _ := rfl

-- Every rectangle in a shelf fits inside its own square cell.
private theorem cell_at (n : ℕ) (x y : ℝ) :
    (Rectangle.mk (1/(n+1)) (1/(n+2)) (x,y) 0).toSet ⊆
    Icc x (x + 1/base n) ×ˢ Icc y (y + 1/base n) := by
  have coord {z w t : ℝ} (w0 : 0 ≤ w) (hw : w ≤ 1/base n) (ht : t ∈ Icc 0 1) :
      z + w*t ∈ Icc z (z+1/base n) :=
    ⟨le_add_of_nonneg_right (mul_nonneg w0 ht.1),
      add_le_add_right ((mul_le_of_le_one_right w0 ht.2).trans hw) z⟩
  rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
  change 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1 at hp
  simp only [rigidMotion, scale, Real.Angle.cos_zero, Real.Angle.sin_zero,
    mul_one, mul_zero, sub_zero, add_zero]
  exact ⟨coord (by positivity) (one_div_le_one_div_of_le (pos n) (extent n).1) ⟨hp.1,hp.2.1⟩,
    coord (by positivity) (one_div_le_one_div_of_le (pos n) (by linarith [(extent n).1])) hp.2.2⟩

private theorem cell (k n : ℕ) : ((cfg k).rect n).toSet ⊆
    Icc (left n) (left n + 1/base n) ×ˢ Icc (bottom k n) (bottom k n + 1/base n) :=
  cell_at n _ _

private theorem left_bounds (n : ℕ) : 0 ≤ left n ∧ left n+1/base n ≤ 1 := by
  refine ⟨div_nonneg (sub_nonneg.2 (extent n).1) (pos n).le, ?_⟩
  rw [left, ← add_div, div_le_one (pos n)]
  linarith [(extent n).2]

private theorem left_separated {m n : ℕ} (hmn : m < n) (eq : level m = level n) :
    left m + 1/base m ≤ left n := by
  have same : base m = base n := by simp [base,eq]
  have dx : (m : ℝ)+1 ≤ n := by exact_mod_cast hmn
  rw [left, left, same, ← add_div]
  apply div_le_div_of_nonneg_right _ (pos n).le
  linarith

private theorem whole (k n : ℕ) (hn : 2^k ≤ n+1) :
    ((cfg k).rect n).toSet ⊆ Icc 0 1 ×ˢ Icc 1 (1+2/(2 : ℝ)^k) := by
  have bpos := pos n
  have lev : k ≤ level n := (Nat.le_log2 (Nat.succ_ne_zero n)).2 hn
  have large : (2 : ℝ)^k ≤ base n := pow_le_pow_right₀ (by norm_num) lev
  obtain ⟨x0,x1⟩ := left_bounds n
  have y0 : 1 ≤ bottom k n := by
    have : 2/base n ≤ 2/(2 : ℝ)^k := div_le_div_of_nonneg_left (by norm_num) (by positivity) large
    unfold bottom
    linarith
  have y1 : bottom k n + 1/base n ≤ 1+2/(2 : ℝ)^k := by
    unfold bottom
    linarith [show 0 < 1/base n from one_div_pos.2 bpos, show 2/base n = 2*(1/base n) by ring]
  intro p hp
  obtain ⟨hx,hy⟩ := cell k n hp
  exact ⟨⟨x0.trans hx.1, hx.2.trans x1⟩, ⟨y0.trans hy.1, hy.2.trans y1⟩⟩

private theorem separate (k : ℕ) {m n : ℕ} (hmn : m < n) :
    interior ((cfg k).rect m).toSet ∩ interior ((cfg k).rect n).toSet = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.2
  intro p hp
  have hm := interior_mono (cell k m) hp.1
  have hn := interior_mono (cell k n) hp.2
  simp only [interior_prod_eq, interior_Icc] at hm hn
  have order : level m ≤ level n := (Nat.le_log2 (Nat.succ_ne_zero n)).2
    ((Nat.log2_self_le (Nat.succ_ne_zero m)).trans (by omega))
  rcases order.eq_or_lt with eq | lt
  · exact hn.1.1.not_ge (hm.1.2.le.trans (left_separated hmn eq))
  · have twice : 2*base m ≤ base n := calc
      2*base m = 2^(level m + 1) := by simp [base,pow_succ,mul_comm]
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) lt
    have inv : 2/base n ≤ 1/base m := (div_le_div_iff₀ (pos n) (pos m)).2 (by linarith)
    have sep : bottom k m + 1/base m ≤ bottom k n := by
      unfold bottom
      linarith [show 2/base m = 2*(1/base m) by ring]
    exact hn.2.1.not_ge (hm.2.2.le.trans sep)

private def PrefixIn (N : ℕ) (W : ℝ) : Prop :=
  ∃ r : Fin N → Rectangle,
    (∀ i, (r i).width = 1 / ((i.val : ℝ)+1)) ∧
    (∀ i, (r i).height = 1 / ((i.val : ℝ)+2)) ∧
    (∀ i, (r i).toSet ⊆ Icc (0 : ℝ) W ×ˢ Icc (0 : ℝ) 1) ∧
    Pairwise (fun i j => interior (r i).toSet ∩ interior (r j).toSet = ∅)

private theorem stack (k : ℕ) (W : ℝ) (hW : 1 ≤ W) (hprefix : PrefixIn (2^k-1) W) :
    ∃ c : Configuration, (∀ n, (c.rect n).toSet ⊆
      Icc (0 : ℝ) W ×ˢ Icc (0 : ℝ) (1+2/(2 : ℝ)^k)) ∧ c.IsPacking := by
  obtain ⟨r, rwid, rhei, rin, rsep⟩ := hprefix
  let N : ℕ := 2^k-1
  let placement (n : ℕ) := if hn : n < N then r ⟨n,hn⟩ else (cfg k).rect n
  let c : Configuration := {
    rect := placement
    rect_width n := by
      by_cases hn : n < N
      · simpa only [placement, dif_pos hn] using rwid ⟨n,hn⟩
      · simpa only [placement, dif_neg hn] using (cfg k).rect_width n
    rect_height n := by
      by_cases hn : n < N
      · simpa only [placement, dif_pos hn] using rhei ⟨n,hn⟩
      · simpa only [placement, dif_neg hn] using (cfg k).rect_height n }
  have old (n : ℕ) (hn : n < N) : c.rect n = r ⟨n,hn⟩ := dif_pos hn
  have fresh (n : ℕ) (hn : ¬ n < N) : c.rect n = (cfg k).rect n := dif_neg hn
  have lower (n : ℕ) (hn : n < N) :
      (c.rect n).toSet ⊆ Icc (0 : ℝ) W ×ˢ Icc (0 : ℝ) 1 := by
    rw [old n hn]
    exact rin ⟨n,hn⟩
  have upper (n : ℕ) (hn : ¬ n < N) :
      (c.rect n).toSet ⊆ Icc (0 : ℝ) 1 ×ˢ Icc 1 (1+2/(2 : ℝ)^k) := by
    rw [fresh n hn]
    apply whole
    dsimp [N] at hn
    omega
  refine ⟨c, ?_, ?_⟩
  · intro n p hp
    by_cases hn : n < N
    · obtain ⟨hx,lo,hi⟩ := lower n hn hp
      exact ⟨hx,lo,hi.trans (le_add_of_nonneg_right (by positivity))⟩
    · obtain ⟨hx,lo,hi⟩ := upper n hn hp
      exact ⟨⟨hx.1,hx.2.trans hW⟩,zero_le_one.trans lo,hi⟩
  · have ordered (m n : ℕ) (hmn : m < n) :
        interior (c.rect m).toSet ∩ interior (c.rect n).toSet = ∅ := by
      by_cases hn : n < N
      · have hm := hmn.trans hn
        rw [old m hm, old n hn]
        exact rsep (fun h => hmn.ne (congrArg Fin.val h))
      by_cases hm : m < N
      · apply Set.eq_empty_iff_forall_notMem.2
        intro p hp
        have lo := interior_mono (lower m hm) hp.1
        have hi := interior_mono (upper n hn) hp.2
        simp only [interior_prod_eq, interior_Icc] at lo hi
        exact lo.2.2.not_gt hi.2.1
      · rw [fresh m hm, fresh n hn]
        exact separate k hmn
    intro m n hne
    rcases lt_or_gt_of_ne hne with lt | gt
    · exact ordered m n lt
    · rw [inter_comm]
      exact ordered n m gt

/-- A unit-square packing through denominator `2^k - 1` extends to a packing
of the whole sequence by stacking shelves of heights `1/2^k, 1/2^(k+1), …`. -/
theorem packing_of_dyadic_prefix (k : ℕ) (hprefix : RectangleLimit.PrefixFits (2^k-1)) :
    ∃ c : Configuration, (∀ n, (c.rect n).toSet ⊆
      Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) (1+2/(2 : ℝ)^k)) ∧ c.IsPacking := by
  apply stack k 1 le_rfl
  simpa only [RectangleLimit.PrefixFits, RectangleLimit.square_as_product, PrefixIn] using hprefix

/-- The entire reciprocal rectangle sequence packs into a rectangle of width
one and height `2049/2048`, or equivalently `1 + 1/2048`. -/
theorem infinite_packing :
    ∃ c : Configuration, (∀ n, (c.rect n).toSet ⊆
      Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) (1+1/2048)) ∧ c.IsPacking := by
  have hprefix : RectangleLimit.PrefixFits (2^12-1) := RectangleFinite.all_prefixes_le (by decide)
  convert packing_of_dyadic_prefix 12 hprefix using 1
  norm_num

private noncomputable def column (n : ℕ) : Rectangle :=
  ⟨1/(n+1), 1/(n+2), (1,left n), 0⟩

private theorem column_cell (n : ℕ) : (column n).toSet ⊆
    Icc 1 (1+1/base n) ×ˢ Icc (left n) (left n+1/base n) :=
  cell_at n _ _

private theorem extend_right (k : ℕ) (hprefix : RectangleLimit.PrefixFits (2^k-1)) :
    PrefixIn (2^(k+1)-1) (1+1/(2 : ℝ)^k) := by
  obtain ⟨r,rwid,rhei,rin,rsep⟩ := hprefix
  let N : ℕ := 2^k-1
  let M : ℕ := 2^(k+1)-1
  let pick (i : Fin M) := if h : i.val < N then r ⟨i.val,h⟩ else column i.val
  have old (i : Fin M) (hi : i.val < N) : pick i = r ⟨i.val,hi⟩ := dif_pos hi
  have newBox (i : Fin M) (hi : ¬i.val < N) : pick i = column i.val := dif_neg hi
  have oldInside (i : Fin M) (hi : i.val < N) :
      (pick i).toSet ⊆ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 := by
    rw [old i hi, ← RectangleLimit.square_as_product]
    exact rin ⟨i.val,hi⟩
  have onColumn (i : Fin M) (hi : ¬i.val < N) : level i.val = k := by
    have lo : k ≤ level i.val := (Nat.le_log2 (Nat.succ_ne_zero i.val)).2 (by dsimp [N] at hi; omega)
    have upper : i.val < 2^(k+1)-1 := i.isLt
    have ub : ¬k+1 ≤ level i.val := fun h => by
      have := (Nat.le_log2 (Nat.succ_ne_zero i.val)).1 h
      omega
    omega
  have newCell (i : Fin M) (hi : ¬i.val < N) :
      (pick i).toSet ⊆ Icc 1 (1+1/base i.val) ×ˢ Icc (left i.val) (left i.val+1/base i.val) := by
    rw [newBox i hi]
    exact column_cell _
  refine ⟨pick, ?_, ?_, ?_, ?_⟩
  · intro i
    by_cases h : i.val < N
    · rw [old i h]
      exact rwid _
    · rw [newBox i h]
      rfl
  · intro i
    by_cases h : i.val < N
    · rw [old i h]
      exact rhei _
    · rw [newBox i h]
      rfl
  · intro i p hp
    by_cases h : i.val < N
    · obtain ⟨hx,hy⟩ := oldInside i h hp
      exact ⟨⟨hx.1,hx.2.trans (le_add_of_nonneg_right (by positivity))⟩,hy⟩
    · obtain ⟨hx,hy⟩ := newCell i h hp
      have baseEq : base i.val = (2 : ℝ)^k := by rw [base, onColumn i h]
      obtain ⟨y₀,y₁⟩ := left_bounds i.val
      exact ⟨⟨zero_le_one.trans hx.1,baseEq ▸ hx.2⟩,y₀.trans hy.1,hy.2.trans y₁⟩
  · have ord (i j : Fin M) (ij : i < j) :
        interior (pick i).toSet ∩ interior (pick j).toSet = ∅ := by
      by_cases hj : j.val < N
      · have hi := lt_trans (show i.val < j.val from ij) hj
        rw [old i hi, old j hj]
        exact rsep (fun h => (ne_of_lt (show i.val < j.val from ij))
          (congrArg (fun v : Fin N => v.val) h))
      apply Set.eq_empty_iff_forall_notMem.2
      intro p hp
      have h₂ := interior_mono (newCell j hj) hp.2
      simp only [interior_prod_eq, interior_Icc] at h₂
      by_cases hi : i.val < N
      · have h₁ := interior_mono (oldInside i hi) hp.1
        simp only [interior_prod_eq, interior_Icc] at h₁
        exact h₁.1.2.not_gt h₂.1.1
      · have h₁ := interior_mono (newCell i hi) hp.1
        simp only [interior_prod_eq, interior_Icc] at h₁
        have sep := left_separated (show i.val < j.val from ij) ((onColumn i hi).trans (onColumn j hj).symm)
        exact h₂.2.1.not_ge (h₁.2.2.le.trans sep)
    intro i j hne
    rcases lt_or_gt_of_ne hne with lt | gt
    · exact ord i j lt
    · rw [inter_comm]
      exact ord j i gt

/-- The first remaining dyadic row runs up the right side of the square.
Only the rows from the next level onward need space above the square. -/
theorem square_of_dyadic_prefix (k : ℕ) (hprefix : RectangleLimit.PrefixFits (2^k-1)) :
    ∃ c : Configuration, (∀ n, (c.rect n).toSet ⊆
      Icc (0 : ℝ) (1+1/(2 : ℝ)^k) ×ˢ Icc (0 : ℝ) (1+1/(2 : ℝ)^k)) ∧ c.IsPacking := by
  have h := stack (k+1) (1+1/(2 : ℝ)^k) (le_add_of_nonneg_right (by positivity))
    (extend_right k hprefix)
  have eq : 2/(2 : ℝ)^(k+1) = 1/(2 : ℝ)^k := by rw [pow_succ]; ring
  simpa only [eq] using h

/-- All harmonic rectangles have disjoint interiors in the square of side `4097/4096`. -/
theorem infinite_square_packing :
    ∃ c : Configuration, (∀ n, (c.rect n).toSet ⊆
      Icc (0 : ℝ) (4097/4096) ×ˢ Icc (0 : ℝ) (4097/4096)) ∧ c.IsPacking := by
  have hprefix : RectangleLimit.PrefixFits (2^12-1) := RectangleFinite.all_prefixes_le (by decide)
  convert square_of_dyadic_prefix 12 hprefix using 1
  norm_num

end RectangleStrip

