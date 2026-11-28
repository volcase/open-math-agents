import RectangleRowBalance
import RectangleGapForest

/-! Necessary conditions on rectangular remainders in axis-aligned harmonic
rectangle dissections. All coordinates, including the holes, are real. -/

namespace RectangleChamber

open RectangleSlice

structure Box where
  x : ℝ
  y : ℝ
  w : ℝ
  h : ℝ
  w_pos : 0 < w
  h_pos : 0 < h

def Partitions {ι : Type*} (s : Finset ι) (boxes : ι → Box) : Prop :=
  RectangleRowBalance.PartitionsUnitSquare s
    (fun i => (boxes i).x) (fun i => (boxes i).x + (boxes i).w)
    (fun i => (boxes i).y) (fun i => (boxes i).y + (boxes i).h)

noncomputable def yjump (b : Box) (t : ℝ) : ℤ := jump b.y (b.y + b.h) t

private theorem signed_width (a b t w : ℝ) :
    ((if a = t then w else 0) - (if b = t then w else 0)) = (jump a b t : ℝ) * w := by
  unfold jump
  split_ifs <;> first | (exfalso; tauto) | norm_num

theorem partition_jumps {ι : Type*} {s : Finset ι} {boxes : ι → Box}
    (hs : Partitions s boxes) (t : ℝ) :
    ∑ i ∈ s, (yjump (boxes i) t : ℝ) * (boxes i).w = (jump 0 1 t : ℝ) := by
  have he := RectangleRowBalance.width_jump hs
    (fun i _ => le_add_of_nonneg_right (boxes i).w_pos.le)
    (fun i _ => lt_add_of_pos_right _ (boxes i).h_pos) t
  simp_rw [signed_width] at he
  simpa [yjump] using he

/-- Outside this set the hole widths cancel from a row comparison. -/
def Levels {κ : Type*} (s : Finset κ) (holes : κ → Box) : Set ℝ :=
  {t | ∃ i ∈ s, t = (holes i).y ∨ t = (holes i).y + (holes i).h}

theorem exceptional_jump {ι κ : Type*} (s : Finset ι) (holes : Finset κ)
    (b : ι → Box) (h : κ → Box) (hpac : Partitions (s.disjSum holes) (Sum.elim b h))
    (p : ℕ) (hp : p.Prime) (d : ι → ℕ) (hw : ∀ i ∈ s, (b i).w = 1 / (d i : ℝ))
    (hd : ∀ i ∈ s, d i = p ∨ ¬p ∣ d i) (hc : (s.filter (fun i => d i = p)).card < p)
    (t : ℝ) (hn : ∑ i ∈ s.filter (fun i => d i = p), yjump (b i) t ≠ 0) :
    t ∈ Levels holes h := by
  classical
  let exc := s.filter (fun i => d i = p)
  let ordinary := s.filter (fun i => d i ≠ p)
  let z := fun t => ∑ i ∈ exc, yjump (b i) t
  have hz (t) : |z t| < (p : ℤ) := by
    have lower := Finset.sum_le_sum (s := exc) (fun i _ =>
      (jump_bounds (b i).y ((b i).y + (b i).h) t).1)
    have upper := Finset.sum_le_sum (s := exc) (fun i _ =>
      (jump_bounds (b i).y ((b i).y + (b i).h) t).2)
    change exc.card < p at hc
    change |∑ i ∈ exc, jump (b i).y ((b i).y + (b i).h) t| < (p : ℤ)
    simp only [Finset.sum_const, nsmul_eq_mul, mul_one, mul_neg] at lower upper
    rw [abs_lt]
    omega
  apply jump_localization hp ordinary holes d (fun i => (b i).y)
    (fun i => (b i).y + (b i).h) (fun i => (h i).y) (fun i => (h i).y + (h i).h)
    (fun i => (h i).w) z hz _ _ t hn
  · intro i hi
    obtain ⟨his,hne⟩ := Finset.mem_filter.mp hi
    exact (hd i his).resolve_left hne
  · intro t
    have he := partition_jumps hpac t
    rw [Finset.sum_disjSum] at he
    have split := Finset.sum_filter_add_sum_filter_not s (fun i => d i = p)
      (fun i => (yjump (b i) t : ℝ) * (b i).w)
    change (∑ i ∈ s, (yjump (b i) t : ℝ) * (b i).w) + _ = _ at he
    rw [← split] at he
    have es : (∑ i ∈ exc, (yjump (b i) t : ℝ) * (b i).w) = (z t : ℝ) / p := by
      simp only [z, Int.cast_sum, Finset.sum_div]
      apply Finset.sum_congr rfl
      intro i hi
      obtain ⟨his, hdi⟩ := Finset.mem_filter.mp hi
      simp [hw i his, hdi, div_eq_mul_inv]
    have os : (∑ i ∈ ordinary, (yjump (b i) t : ℝ) * (b i).w) =
        ∑ i ∈ ordinary, (yjump (b i) t : ℝ) / d i := by
      apply Finset.sum_congr rfl
      intro i hi
      simp [hw i (Finset.mem_filter.mp hi).1, div_eq_mul_inv]
    rw [es, os] at he
    exact he

def HarmonicSides (b : Box) (i : ℕ) : Prop :=
  (b.w = 1 / (i : ℝ) ∧ b.h = 1 / ((i : ℝ) + 1)) ∨
  (b.w = 1 / ((i : ℝ) + 1) ∧ b.h = 1 / (i : ℝ))

noncomputable def denominator (b : Box) (i : ℕ) : ℕ :=
  if b.w = 1 / (i : ℝ) then i else i + 1

private theorem width_eq {b : Box} {i : ℕ} (hi : HarmonicSides b i) :
    b.w = 1 / ((denominator b i : ℕ) : ℝ) := by
  unfold denominator
  split_ifs with h
  · exact h
  · obtain h' | h' := hi
    · exact (h h'.1).elim
    · simpa using h'.1

private theorem denominator_cases (b : Box) (i : ℕ) :
    denominator b i = i ∨ denominator b i = i + 1 := by
  unfold denominator
  split_ifs <;> simp

private theorem eq_of_short_multiple {p d : ℕ} (hd : 0 < d)
    (hlt : d < 2*p) (hdiv : p ∣ d) : d = p := by
  obtain ⟨k,rfl⟩ := hdiv
  have h1 : 1 ≤ k := by by_contra! hk; interval_cases k; simp_all
  have h2 : k < 2 := by
    by_contra! hk
    have := Nat.mul_le_mul_left p hk
    omega
  have : k = 1 := by omega
  simp [this]

def mirror (b : Box) : Box := ⟨b.y,b.x,b.h,b.w,b.h_pos,b.w_pos⟩

private theorem mirrored_partition {ι : Type*} {s : Finset ι} {b : ι → Box}
    (h : Partitions s b) : Partitions s (fun i => mirror (b i)) := by
  intro x y
  convert h y x using 1 <;> simp [mirror, and_comm, and_left_comm, and_assoc]

noncomputable def levelSet {κ : Type*} (s : Finset κ) (hs : κ → Box) : Finset ℝ :=
  s.image (fun i => (hs i).y) ∪ s.image (fun i => (hs i).y + (hs i).h)

private theorem coe_levelSet {κ : Type*} (s : Finset κ) (hs : κ → Box) :
    (levelSet s hs : Set ℝ) = Levels s hs := by
  ext t
  simp only [levelSet, Finset.mem_coe, Finset.mem_union, Finset.mem_image, Levels, Set.mem_ofPred_eq]
  grind

private theorem levelSet_card {κ : Type*} (s : Finset κ) (hs : κ → Box) :
    (levelSet s hs).card ≤ 2*s.card := by
  unfold levelSet
  have h := Finset.card_union_le (s.image (fun i => (hs i).y))
    (s.image (fun i => (hs i).y + (hs i).h))
  have h₁ := Finset.card_image_le (f := fun i => (hs i).y) (s := s)
  have h₂ := Finset.card_image_le (f := fun i => (hs i).y + (hs i).h) (s := s)
  omega

private theorem horizontal_witness {κ : Type*} {m p : ℕ} (hp : p.Prime)
    (hodd : 2 < p) (hlo : m < 2*p) (hhi : p < m)
    (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (pack : Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h))
    (sides : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i)
    (ha : denominator (b (p-1)) (p-1) = p) :
    ∃ d, RectangleGapCount.GapLength p d ∧ HasGap (levelSet holes h : Set ℝ) d := by
  classical
  let s := Finset.Ico 1 m
  let den := fun i => denominator (b i) i
  let exc := s.filter (fun i => den i = p)
  have h₁ : p-1 ∈ s := Finset.mem_Ico.mpr (by omega)
  have h₂ : p ∈ s := Finset.mem_Ico.mpr (by omega)
  have hpred : ((p-1 : ℕ) : ℝ) = (p : ℝ) - 1 := by
    rw [Nat.cast_sub (by omega : 1 ≤ p)]
    simp
  have unequal : (1 : ℝ) / ((p : ℝ)-1) ≠ 1 / (p : ℝ) := by
    intro he
    have := inv_injective (by simpa only [one_div] using he)
    linarith
  have unequal' : (1 : ℝ) / (p : ℝ) ≠ 1 / ((p : ℝ)+1) := by
    intro he
    have := inv_injective (by simpa only [one_div] using he)
    linarith
  have ama : (b (p-1)).h = 1 / ((p : ℝ)-1) := by
    have hw := width_eq (sides _ h₁)
    rw [ha] at hw
    obtain hv | hv := sides _ h₁
    · exact (unequal (by rw [← hpred, ← hv.1, hw])).elim
    · simpa only [hpred] using hv.2
  have hd (i) (hi : i ∈ s) : den i = p ∨ ¬p ∣ den i := by
    by_cases he : p ∣ den i
    · left
      obtain ⟨hil,hih⟩ := Finset.mem_Ico.mp hi
      obtain hc | hc := denominator_cases (b i) i <;>
        apply eq_of_short_multiple _ _ he <;>
        dsimp [den] <;> rw [hc] <;> omega
    · exact Or.inr he
  have exc_mem (i) (hi : i ∈ exc) : i = p-1 ∨ i = p := by
    obtain ⟨_,he⟩ := Finset.mem_filter.mp hi
    change denominator (b i) i = p at he
    rcases denominator_cases (b i) i with hh | hh <;> omega
  have separated : p-1 ≠ p := by omega
  have at_a : p-1 ∈ exc := Finset.mem_filter.mpr ⟨h₁,ha⟩
  have hh i : (b i).y < (b i).y + (b i).h := lt_add_of_pos_right _ (b i).h_pos
  rw [coe_levelSet]
  by_cases hb : den p = p
  · have at_b : p ∈ exc := Finset.mem_filter.mpr ⟨h₂,hb⟩
    have eq : exc = {p-1,p} := by ext i; simp only [Finset.mem_insert, Finset.mem_singleton]; grind
    have card : exc.card < p := by rw [eq]; simp [separated]; omega
    have loc := exceptional_jump s holes b h pack p hp den (fun i hi => width_eq (sides i hi)) hd card
    have hbheight : (b p).h = 1 / ((p : ℝ)+1) := by
      have hw := width_eq (sides _ h₂)
      change denominator (b p) p = p at hb
      rw [hb] at hw
      obtain hv | hv := sides _ h₂
      · exact hv.2
      · exact (unequal' (hw.symm.trans hv.1)).elim
    have ends := two_interval_gap (hh (p-1)) (hh p) (levels := Levels holes h)
      (fun t ht => loc t (by change (∑ i ∈ exc, _) ≠ 0; simpa [eq, separated, yjump] using ht))
    simp only [add_sub_cancel_left, ama, hbheight] at ends
    exact ends.elim (fun he => ⟨_, Or.inl rfl, he⟩) (fun he => ⟨_, Or.inr rfl, he⟩)
  · have eq : exc = {p-1} := by
      ext i
      simp only [Finset.mem_singleton]
      constructor
      · intro hi
        exact (exc_mem i hi).resolve_right (fun he => hb (he ▸ (Finset.mem_filter.mp hi).2))
      · rintro rfl
        exact at_a
    have card : exc.card < p := by rw [eq]; simp; omega
    have loc := exceptional_jump s holes b h pack p hp den (fun i hi => width_eq (sides i hi)) hd card
    have ends := one_interval_gap (hh (p-1)) (levels := Levels holes h)
      (fun t ht => loc t (by change (∑ i ∈ exc, _) ≠ 0; simpa [eq,yjump] using ht))
    simp only [add_sub_cancel_left, ama] at ends
    exact ⟨_, Or.inl rfl, ends⟩

/-- Each large prime forces a particular spacing between hole edges on one of
the two axes, regardless of the widths and heights of the holes. -/
theorem gap_witnesses {κ : Type*} (m : ℕ) (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (pack : Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h))
    (sides : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) :
    ∀ p ∈ RectangleGapCount.largeOddPrimes m, ∃ d, RectangleGapCount.GapLength p d ∧
      (HasGap (levelSet holes h : Set ℝ) d ∨
       HasGap (levelSet holes (fun j => mirror (h j)) : Set ℝ) d) := by
  intro p hmem
  obtain ⟨hm,hp,hodd,hlo⟩ := Finset.mem_filter.mp hmem
  have hhi := Finset.mem_range.mp hm
  have h₁ : p-1 ∈ Finset.Ico 1 m := Finset.mem_Ico.mpr (by omega)
  have hpred : ((p-1 : ℕ) : ℝ) = (p : ℝ)-1 := by
    rw [Nat.cast_sub (by omega : 1 ≤ p)]
    simp
  have ident (bb : Box) (hw : bb.w = 1 / (p : ℝ)) : denominator bb (p-1) = p := by
    have hne : bb.w ≠ 1 / ((p-1 : ℕ) : ℝ) := by
      rw [hw, hpred]
      intro he
      have := inv_injective (by simpa only [one_div] using he)
      linarith
    simp only [denominator, if_neg hne, Nat.sub_add_cancel (by omega : 1 ≤ p)]
  obtain hv | hv := sides (p-1) h₁
  · have hm' := mirrored_partition pack
    have swap : (fun i => mirror (Sum.elim b h i)) =
        Sum.elim (fun i => mirror (b i)) (fun i => mirror (h i)) := by
      funext i
      cases i <;> rfl
    rw [swap] at hm'
    have sd (i) (hi : i ∈ Finset.Ico 1 m) : HarmonicSides (mirror (b i)) i := by
      rcases sides i hi with hw | hw
      · exact Or.inr ⟨hw.2,hw.1⟩
      · exact Or.inl ⟨hw.2,hw.1⟩
    have hd := ident (mirror (b (p-1))) (by simpa [mirror, hpred] using hv.2)
    obtain ⟨d,hd',he⟩ := horizontal_witness hp hodd hlo hhi holes _ _ hm' sd hd
    exact ⟨d,hd',Or.inr he⟩
  · have hd := ident (b (p-1)) (by simpa [hpred] using hv.1)
    obtain ⟨d,hd',he⟩ := horizontal_witness hp hodd hlo hhi holes b h pack sides hd
    exact ⟨d,hd',Or.inl he⟩

/-- In any finite axis-aligned dissection by the first `m-1` pieces and
arbitrary rectangular holes, the primes strictly between `m/2` and `m`
(apart from 2) impose a lower bound on the number of holes. -/
theorem chamber_bound {κ : Type*} (m : ℕ) (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (pack : Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h))
    (sides : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) :
    (RectangleGapCount.largeOddPrimes m).card ≤ 2 * (2*holes.card).choose 2 :=
  RectangleGapCount.large_prime_count m holes.card _ _ (levelSet_card ..) (levelSet_card ..)
    (gap_witnesses m holes b h pack sides)

def closedBox (b : Box) : Set (ℝ × ℝ) :=
  Set.Icc b.x (b.x+b.w) ×ˢ Set.Icc b.y (b.y+b.h)

def openBox (b : Box) : Set (ℝ × ℝ) :=
  Set.Ioo b.x (b.x+b.w) ×ˢ Set.Ioo b.y (b.y+b.h)

private theorem prefix_area (m : ℕ) (hm : 1 ≤ m) (b : ℕ → Box)
    (sides : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) :
    ∑ i ∈ Finset.Ico 1 m, (b i).w * (b i).h = 1 - 1 / (m : ℝ) := by
  calc
    _ = ∑ i ∈ Finset.Ico 1 m, (1 / (i : ℝ) - 1 / ((i : ℝ)+1)) := by
      apply Finset.sum_congr rfl
      intro i hi
      have hpos : (0 : ℝ) < i := Nat.cast_pos.mpr (Finset.mem_Ico.mp hi).1
      have hpos' : (0 : ℝ) < (i : ℝ)+1 := by positivity
      rcases sides i hi with ⟨hw,hh⟩ | ⟨hw,hh⟩ <;> rw [hw,hh] <;>
        field_simp [hpos.ne',hpos'.ne'] <;> ring
    _ = _ := by
      clear sides
      induction m, hm using Nat.le_induction with
      | base => norm_num
      | succ m hm ih =>
        rw [Finset.sum_Ico_succ_top hm, ih, Nat.cast_add_one]
        ring

/-- A form for closed rectangle packings. The area hypothesis concerns only
the holes. The harmonic prefix supplies all the other area automatically. -/
theorem packing_chamber_bound {κ : Type*} (m : ℕ) (hm : 1 ≤ m)
    (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (sides : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i)
    (inside : ∀ i ∈ (Finset.Ico 1 m).disjSum holes, closedBox (Sum.elim b h i) ⊆
      Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1)
    (apart : ∀ i ∈ (Finset.Ico 1 m).disjSum holes, ∀ j ∈ (Finset.Ico 1 m).disjSum holes,
      i ≠ j → Disjoint (openBox (Sum.elim b h i)) (openBox (Sum.elim b h j)))
    (area : ∑ j ∈ holes, (h j).w * (h j).h = 1 / (m : ℝ)) :
    (RectangleGapCount.largeOddPrimes m).card ≤ 2 * (2*holes.card).choose 2 := by
  apply chamber_bound m holes b h _ sides
  apply RectangleRowBalance.partition_of_closed_tiling _ apart
  apply RectangleRowBalance.closed_cover_of_area
    (fun i _ => le_add_of_nonneg_right (Sum.elim b h i).w_pos.le)
    (fun i _ => le_add_of_nonneg_right (Sum.elim b h i).h_pos.le) inside apart
  simp only [add_sub_cancel_left, Finset.sum_disjSum, Sum.elim_inl, Sum.elim_inr]
  rw [prefix_area m hm b sides, area]
  ring

/-- In particular, eight or fewer rectangular gaps cannot account for the
complement of any axis-aligned layout of the first 4,095 tiles. -/
theorem nine_holes_at_4096 {κ : Type*} (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (pack : Partitions ((Finset.Ico 1 4096).disjSum holes) (Sum.elim b h))
    (sides : ∀ i ∈ Finset.Ico 1 4096, HarmonicSides (b i) i) : 9 ≤ holes.card := by
  have bound := chamber_bound 4096 holes b h pack sides
  rw [RectangleGapCount.card_largeOddPrimes_4096] at bound
  by_contra! hh
  have := Nat.choose_le_choose 2 (show 2 * holes.card ≤ 16 by omega)
  norm_num [Nat.choose] at this
  omega

/-- The ordered denominator certificate strengthens the geometric lower bound
at this cutoff to 30 rectangular holes. -/
theorem thirty_holes_at_4096 {κ : Type*} (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (pack : Partitions ((Finset.Ico 1 4096).disjSum holes) (Sum.elim b h))
    (sides : ∀ i ∈ Finset.Ico 1 4096, HarmonicSides (b i) i) : 30 ≤ holes.card :=
  RectangleGapForest.thirty_le_holes holes.card _ _ (levelSet_card ..) (levelSet_card ..)
    (gap_witnesses 4096 holes b h pack sides)

end RectangleChamber
