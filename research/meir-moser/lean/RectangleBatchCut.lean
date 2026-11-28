import Mathlib.Tactic

/-! Axis-parallel harmonic rectangles in two rectangular children of a corner cut. -/

namespace RectangleBatchCut

noncomputable def long (i : ℕ) : ℝ := 1 / (i : ℝ)
noncomputable def short (i : ℕ) : ℝ := 1 / ((i : ℝ) + 1)

structure Tile where
  x : ℝ
  y : ℝ
  w : ℝ
  h : ℝ

def Shape (i : ℕ) (t : Tile) : Prop :=
  (t.w = long i ∧ t.h = short i) ∨ (t.w = short i ∧ t.h = long i)

def Inside (W H : ℝ) (t : Tile) : Prop :=
  0 ≤ t.x ∧ 0 ≤ t.y ∧ t.x + t.w ≤ W ∧ t.y + t.h ≤ H

def Apart (s t : Tile) : Prop :=
  s.x + s.w ≤ t.x ∨ t.x + t.w ≤ s.x ∨ s.y + s.h ≤ t.y ∨ t.y + t.h ≤ s.y

def Packs (s : Finset ℕ) (W H : ℝ) : Prop :=
  ∃ f : ℕ → Tile, (∀ i ∈ s, Shape i (f i) ∧ Inside W H (f i)) ∧
    ∀ i ∈ s, ∀ j ∈ s, i ≠ j → Apart (f i) (f j)

private theorem small_le_large {i : ℕ} (hi : 0 < i) : short i ≤ long i := by
  unfold short long
  exact one_div_le_one_div_of_le (by exact_mod_cast hi) (by linarith)

private theorem nested {i j : ℕ} (hij : i < j) : long j ≤ short i := by
  unfold long short
  apply one_div_le_one_div_of_le (by positivity)
  exact_mod_cast (show i+1 ≤ j by omega)

private theorem empty (W H : ℝ) : Packs ∅ W H := by
  exact ⟨fun _ => ⟨0,0,0,0⟩, by simp, by simp⟩

private theorem single {i : ℕ} {W H : ℝ}
    (h : (long i ≤ W ∧ short i ≤ H) ∨ (short i ≤ W ∧ long i ≤ H)) :
    Packs {i} W H := by
  rcases h with h | h
  · exact ⟨fun _ => ⟨0,0,long i,short i⟩, by simp [Shape, Inside, h.1, h.2], by simp⟩
  · exact ⟨fun _ => ⟨0,0,short i,long i⟩, by simp [Shape, Inside, h.1, h.2], by simp⟩

private theorem width_mono {s : Finset ℕ} {W V H : ℝ} (hp : Packs s W H) (hw : W ≤ V) :
    Packs s V H := by
  obtain ⟨f,hf,hs⟩ := hp
  refine ⟨f, ?_, hs⟩
  intro i hi
  obtain ⟨sh, hx, hy, wx, wy⟩ := hf i hi
  exact ⟨sh, hx, hy, wx.trans hw, wy⟩

private theorem short_le_width {s : Finset ℕ} {i : ℕ} {W H : ℝ}
    (hp : Packs s W H) (hi : i ∈ s) (hpos : 0 < i) : short i ≤ W := by
  obtain ⟨f, hf, _⟩ := hp
  obtain ⟨sh, hx, _, hw, _⟩ := hf i hi
  rcases sh with h | h
  · linarith [h.1, small_le_large hpos]
  · linarith [h.1]

/-- Append one piece at the left edge of the strip of width V adjoining a packed room. -/
private theorem append_one {s : Finset ℕ} {i : ℕ} {W V H : ℝ}
    (hp : Packs s W H) (hne : i ∉ s) (hW : 0 ≤ W) (hV : 0 ≤ V)
    (hw : long i ≤ V) (hh : short i ≤ H) : Packs (insert i s) (W+V) H := by
  classical
  obtain ⟨f, hf, hs⟩ := hp
  let t : Tile := ⟨W,0,long i,short i⟩
  let g := fun j => if j = i then t else f j
  refine ⟨g, ?_, ?_⟩
  · intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hjOld
    · simp [g,t,Shape,Inside,hW,hw,hh]
    · have hji : j ≠ i := by rintro rfl; contradiction
      obtain ⟨sh,hx,hy,wx,wy⟩ := hf j hjOld
      simp only [g, if_neg hji]
      exact ⟨sh,hx,hy,by linarith,wy⟩
  · intro j hj k hk hjk
    rcases Finset.mem_insert.mp hj with rfl | hjOld
    · have hk' := (Finset.mem_insert.mp hk).resolve_left (Ne.symm hjk)
      obtain ⟨_,_,_,wx,_⟩ := hf k hk'
      exact Or.inr (Or.inl (by simpa [g,t, Ne.symm hjk] using wx))
    · have hji : j ≠ i := by rintro rfl; contradiction
      rcases Finset.mem_insert.mp hk with rfl | hkOld
      · obtain ⟨_,_,_,wx,_⟩ := hf j hjOld
        exact Or.inl (by simpa [g,t,hji] using wx)
      · have hki : k ≠ i := by rintro rfl; contradiction
        simpa [g,hji,hki] using hs j hjOld k hkOld hjk

/-- The old rooms are x × (b+y) and a × y. The new rooms are x × b and
(a+x) × y. Both partitions come from the same corner cut of an (a+x) × (b+y)
box by an a × b tile. When x ≤ y, a batch of at most three later harmonic
tiles accepted by the old partition is also accepted by the new partition. -/
theorem three_tile_transfer {donor receiver : Finset ℕ} {x y a b : ℝ}
    (hdis : Disjoint donor receiver) (count : donor.card + receiver.card ≤ 3)
    (hx : 0 ≤ x) (ha : 0 ≤ a) (hxy : x ≤ y)
    (future : ∀ i ∈ donor, 0 < i ∧ long i ≤ a ∧ long i ≤ b)
    (pd : Packs donor x (b+y)) (pr : Packs receiver a y) :
    ∃ u v : Finset ℕ, Disjoint u v ∧ u ∪ v = donor ∪ receiver ∧
      Packs u x b ∧ Packs v (a+x) y := by
  classical
  by_cases hd : donor.Nonempty
  · let i := donor.min' hd
    have hi : i ∈ donor := Finset.min'_mem _ _
    have hout : i ∉ receiver := Finset.disjoint_left.mp hdis hi
    have cap := future i hi
    have narrow := short_le_width pd hi cap.1
    have pi : Packs {i} x b := single (Or.inr ⟨narrow,cap.2.2⟩)
    let rest := donor.erase i
    have cover : insert i rest = donor := Finset.insert_erase hi
    have nex : i ∉ rest := Finset.notMem_erase _ _
    have size : rest.card + 1 = donor.card := Finset.card_erase_add_one hi
    have small (j : ℕ) (hj : j ∈ rest) : long j ≤ x ∧ short j ≤ y := by
      obtain ⟨hn,hm⟩ := Finset.mem_erase.mp hj
      have hij : i < j := lt_of_le_of_ne (Finset.min'_le _ _ hm) (Ne.symm hn)
      have adj := (nested hij).trans narrow
      exact ⟨adj, (small_le_large (future j hm).1).trans (adj.trans hxy)⟩
    have dis : Disjoint ({i} : Finset ℕ) (rest ∪ receiver) := by simp [nex,hout]
    have un : ({i} : Finset ℕ) ∪ (rest ∪ receiver) = donor ∪ receiver := by
      rw [← Finset.union_assoc, Finset.singleton_union, cover]
    refine ⟨{i},rest ∪ receiver,dis,un,pi,?_⟩
    have cases : rest.card = 0 ∨ rest.card = 1 ∨ rest.card = 2 := by omega
    rcases cases with h | h | h
    · have hr := Finset.card_eq_zero.mp h
      simpa [hr] using width_mono pr (by linarith : a ≤ a+x)
    · obtain ⟨j,hj⟩ := Finset.card_eq_one.mp h
      have hm : j ∈ rest := by simp [hj]
      have houtj := Finset.disjoint_left.mp hdis (Finset.mem_erase.mp hm).2
      have fit := small j hm
      simpa [hj] using append_one pr houtj ha hx fit.1 fit.2
    · have hr : receiver = ∅ := Finset.card_eq_zero.mp (by omega)
      obtain ⟨j,k,hjk,hpair⟩ := Finset.card_eq_two.mp h
      have hmj : j ∈ rest := by simp [hpair]
      have hmk : k ∈ rest := by simp [hpair]
      have fj : Packs {j} a y :=
        single (Or.inl ⟨(future j (Finset.mem_erase.mp hmj).2).2.1, (small j hmj).2⟩)
      have hk : k ∉ ({j} : Finset ℕ) := by simp [Ne.symm hjk]
      have fk := append_one fj hk ha hx (small k hmk).1 (small k hmk).2
      simpa [hr,hpair,Finset.pair_comm] using fk
  · have he := Finset.not_nonempty_iff_eq_empty.mp hd
    exact ⟨∅,receiver,by simp,by simp [he],empty _ _,width_mono pr (by linarith)⟩

/-- Packings in an undivided L-shaped gap. The removed tile covers the lower
left a × b corner of the parent; a future tile may cross a proposed cut line. -/
def PacksGap (s : Finset ℕ) (a b x y : ℝ) : Prop :=
  ∃ f : ℕ → Tile, (∀ i ∈ s, Shape i (f i) ∧ Inside (a+x) (b+y) (f i) ∧
      (a ≤ (f i).x ∨ b ≤ (f i).y)) ∧
    ∀ i ∈ s, ∀ j ∈ s, i ≠ j → Apart (f i) (f j)

private def move (dx dy : ℝ) (p : Tile) : Tile := ⟨p.x+dx,p.y+dy,p.w,p.h⟩

private theorem apart_move {p q : Tile} (dx dy : ℝ) (h : Apart p q) :
    Apart (move dx dy p) (move dx dy q) := by
  unfold Apart move at *
  rcases h with h | h | h | h
  · exact Or.inl (by dsimp; linarith)
  · exact Or.inr (Or.inl (by dsimp; linarith))
  · exact Or.inr (Or.inr (Or.inl (by dsimp; linarith)))
  · exact Or.inr (Or.inr (Or.inr (by dsimp; linarith)))

/-- With at most three future tiles the larger-clearance cut also preserves
feasibility in the whole undivided L. This includes layouts conforming to
neither of the two original rectangular partitions. -/
theorem three_in_uncut_gap {s : Finset ℕ} {a b x y : ℝ} (count : s.card ≤ 3)
    (hx : 0 ≤ x) (ha : 0 ≤ a) (hxy : x ≤ y)
    (future : ∀ i ∈ s, 0 < i ∧ long i ≤ a ∧ long i ≤ b)
    (hp : PacksGap s a b x y) :
    ∃ u v : Finset ℕ, Disjoint u v ∧ u ∪ v = s ∧
      Packs u x b ∧ Packs v (a+x) y := by
  classical
  obtain ⟨f,hf,hs⟩ := hp
  let d := s.filter (fun i => a ≤ (f i).x)
  let r := s \ d
  have ds : d ⊆ s := Finset.filter_subset _ _
  have rs : r ⊆ s := Finset.sdiff_subset
  have dis : Disjoint d r := Finset.disjoint_sdiff
  have cover : d ∪ r = s := Finset.union_sdiff_of_subset ds
  have sum : d.card + r.card = s.card := by
    rw [← Finset.card_union_of_disjoint dis, cover]
  have pd : Packs d x (b+y) := by
    refine ⟨fun i => move (-a) 0 (f i),?_,?_⟩
    · intro i hi
      obtain ⟨sh,⟨_,hy,wx,wy⟩,_⟩ := hf i (ds hi)
      have ex := (Finset.mem_filter.mp hi).2
      refine ⟨sh,?_,?_,?_,?_⟩ <;> dsimp [move] <;> linarith
    · intro i hi j hj ne
      exact apart_move _ _ (hs i (ds hi) j (ds hj) ne)
  have pr : Packs r (a+x) y := by
    refine ⟨fun i => move 0 (-b) (f i),?_,?_⟩
    · intro i hi
      obtain ⟨sh,⟨hx',_,wx,wy⟩,side⟩ := hf i (rs hi)
      have notRight : ¬ a ≤ (f i).x := fun h =>
        (Finset.mem_sdiff.mp hi).2 (Finset.mem_filter.mpr ⟨rs hi,h⟩)
      have ey := side.resolve_left notRight
      refine ⟨sh,?_,?_,?_,?_⟩ <;> dsimp [move] <;> linarith
    · intro i hi j hj ne
      exact apart_move _ _ (hs i (rs hi) j (rs hj) ne)
  by_cases few : d.card ≤ 1
  · refine ⟨d,r,dis,cover,?_,pr⟩
    by_cases hd : d.card = 0
    · simpa [Finset.card_eq_zero.mp hd] using empty x b
    · obtain ⟨i,hi⟩ := Finset.card_eq_one.mp (show d.card = 1 by omega)
      have hm : i ∈ d := by simp [hi]
      have fi := future i (ds hm)
      rw [hi]
      exact single (Or.inr ⟨short_le_width pd hm fi.1,fi.2.2⟩)
  · have pr' : Packs r a y := by
      by_cases hr : r.card = 0
      · simpa [Finset.card_eq_zero.mp hr] using empty a y
      · obtain ⟨j,hj⟩ := Finset.card_eq_one.mp (show r.card = 1 by omega)
        have hm : j ∈ r := by simp [hj]
        have fj := future j (rs hm)
        obtain ⟨g,hg,_⟩ := pr
        obtain ⟨sh,_,hy,_,ht⟩ := hg j hm
        have hshort : short j ≤ y := by
          rcases sh with h | h
          · linarith [h.2]
          · linarith [h.2,small_le_large fj.1]
        rw [hj]
        exact single (Or.inl ⟨fj.2.1,hshort⟩)
    simpa [cover] using three_tile_transfer dis (by omega) hx ha hxy
      (fun i hi => future i (ds hi)) pd pr'

private def four : Finset ℕ := {10,11,12,13}

private theorem four_sides {i : ℕ} {t : Tile} (hi : i ∈ four) (hs : Shape i t) :
    (1:ℝ)/14 ≤ t.w ∧ (1:ℝ)/14 ≤ t.h := by
  simp only [four, Finset.mem_insert, Finset.mem_singleton] at hi
  rcases hi with rfl | rfl | rfl | rfl <;> rcases hs with h | h <;>
    norm_num [h.1,h.2,short,long]

private theorem horizontal {p q : Tile} {W H : ℝ}
    (pbox : Inside W H p) (qbox : Inside W H q)
    (ph : (1:ℝ)/14 ≤ p.h) (qh : (1:ℝ)/14 ≤ q.h) (thin : H < 2/14)
    (sep : Apart p q) : p.x+p.w ≤ q.x ∨ q.x+q.w ≤ p.x := by
  obtain ⟨_,py,_,pH⟩ := pbox
  obtain ⟨_,qy,_,qH⟩ := qbox
  rcases sep with h | h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · exfalso; linarith
  · exfalso; linarith

private theorem small_room {s : Finset ℕ} (sub : s ⊆ four) (fit : Packs s (1/10) (1/9)) :
    s.card ≤ 1 := by
  by_contra! fail
  obtain ⟨t,ht,hc⟩ := Finset.exists_subset_card_eq (show 2 ≤ s.card by omega)
  obtain ⟨i,j,ne,rfl⟩ := Finset.card_eq_two.mp hc
  have hi := ht (show i ∈ ({i,j}:Finset ℕ) by simp)
  have hj := ht (show j ∈ ({i,j}:Finset ℕ) by simp)
  obtain ⟨f, h, ps⟩ := fit
  obtain ⟨si,bi⟩ := h i hi
  obtain ⟨sj,bj⟩ := h j hj
  obtain ⟨wi,hi'⟩ := four_sides (sub hi) si
  obtain ⟨wj,hj'⟩ := four_sides (sub hj) sj
  have sep := horizontal bi bj hi' hj' (by norm_num) (ps i hi j hj ne)
  rcases bi with ⟨xi,_,ui,_⟩
  rcases bj with ⟨xj,_,uj,_⟩
  rcases sep with h | h <;> linarith

private theorem wide_room {s : Finset ℕ} (sub : s ⊆ four) (fit : Packs s (1/5) (5/36)) :
    s.card ≤ 2 := by
  by_contra! fail
  obtain ⟨t,ht,hc⟩ := Finset.exists_subset_card_eq (show 3 ≤ s.card by omega)
  obtain ⟨i,j,k,nij,nik,njk,rfl⟩ := Finset.card_eq_three.mp hc
  have hi := ht (show i ∈ ({i,j,k}:Finset ℕ) by simp)
  have hj := ht (show j ∈ ({i,j,k}:Finset ℕ) by simp)
  have hk := ht (show k ∈ ({i,j,k}:Finset ℕ) by simp)
  obtain ⟨f,h,ps⟩ := fit
  obtain ⟨si,bi⟩ := h i hi
  obtain ⟨sj,bj⟩ := h j hj
  obtain ⟨sk,bk⟩ := h k hk
  obtain ⟨wi,hi'⟩ := four_sides (sub hi) si
  obtain ⟨wj,hj'⟩ := four_sides (sub hj) sj
  obtain ⟨wk,hk'⟩ := four_sides (sub hk) sk
  have ij := horizontal bi bj hi' hj' (by norm_num) (ps i hi j hj nij)
  have ik := horizontal bi bk hi' hk' (by norm_num) (ps i hi k hk nik)
  have jk := horizontal bj bk hj' hk' (by norm_num) (ps j hj k hk njk)
  rcases bi with ⟨xi,_,ui,_⟩
  rcases bj with ⟨xj,_,uj,_⟩
  rcases bk with ⟨xk,_,uk,_⟩
  rcases ij with h | h <;> rcases ik with g | g <;> rcases jk with e | e <;> linarith

/-- After the indicated cut of the 1/5 × 1/4 chamber, no partition of
R10 through R13 between the preferred children can pack. -/
theorem four_blocked :
    ¬ ∃ u v : Finset ℕ, Disjoint u v ∧ u ∪ v = {10,11,12,13} ∧
      Packs u (1/10) (1/9) ∧ Packs v (1/5) (5/36) := by
  rintro ⟨u,v,dis,eq,pu,pv⟩
  change u ∪ v = four at eq
  have cu := small_room (eq ▸ Finset.subset_union_left (s₂ := v)) pu
  have cv := wide_room (eq ▸ Finset.subset_union_right (s₁ := u)) pv
  have card := Finset.card_union_of_disjoint dis
  rw [eq] at card
  have hn : four.card = 4 := by decide
  omega

/-- The other cut of the same chamber accepts all four. Stack R11, R12
and R13, and place R10 in the second room. -/
theorem four_fit :
    Packs {11,12,13} (1/10) (1/4) ∧ Packs {10} (1/10) (5/36) := by
  constructor
  · let f : ℕ → Tile := fun i =>
      ⟨0, if i = 11 then 0 else if i = 12 then 1/12 else 1/12+1/13, long i, short i⟩
    refine ⟨f,?_,?_⟩
    · intro i hi
      simp only [Finset.mem_insert,Finset.mem_singleton] at hi
      rcases hi with rfl | rfl | rfl <;> norm_num [f,Shape,Inside,short,long]
    · intro i hi j hj ne
      simp only [Finset.mem_insert,Finset.mem_singleton] at hi hj
      rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
        norm_num [f,Apart,short,long] at *
  · apply single
    norm_num [short,long]

namespace PrefixExample

/-- Exact rational coordinates for the eight tiles and seven empty chambers. -/
structure Box where
  x : ℚ
  y : ℚ
  w : ℚ
  h : ℚ
  deriving DecidableEq

private def head : List (ℕ × Box) :=
  [(1,⟨0,0,1,1/2⟩), (2,⟨0,1/2,1/2,1/3⟩), (3,⟨1/2,1/2,1/3,1/4⟩),
   (4,⟨1/2,3/4,1/4,1/5⟩), (5,⟨5/6,1/2,1/6,1/5⟩), (6,⟨0,5/6,1/6,1/7⟩),
   (7,⟨1/6,5/6,1/7,1/8⟩), (8,⟨13/42,5/6,1/8,1/9⟩)]

private def mainRoom : Box := ⟨3/4,3/4,1/4,1/5⟩

private def otherRooms : List Box :=
  [⟨1/2,19/20,1/2,1/20⟩, ⟨5/6,7/10,1/6,1/20⟩, ⟨73/168,5/6,11/168,1/6⟩,
   ⟨13/42,17/18,1/8,1/18⟩, ⟨1/6,23/24,1/7,1/24⟩, ⟨0,41/42,1/6,1/42⟩]

private def boxes := head.map Prod.snd ++ mainRoom :: otherRooms

private abbrev separates (p q : Box) : Prop :=
  p.x+p.w ≤ q.x ∨ q.x+q.w ≤ p.x ∨ p.y+p.h ≤ q.y ∨ q.y+q.h ≤ p.y

/-- The displayed boxes lie in the unit square, have disjoint interiors and total
area one. Each of the six other rooms is too narrow for even R13. In mainRoom
the unturned R9 leaves clearances 5/36 horizontally and 1/10 vertically,
giving the transposes of the two partitions in four_blocked and four_fit. -/
theorem prefix_certificate :
    head.map Prod.fst = [1,2,3,4,5,6,7,8] ∧
    (∀ p ∈ head, (p.2.w = 1/(p.1:ℚ) ∧ p.2.h = 1/((p.1:ℚ)+1)) ∨
      (p.2.h = 1/(p.1:ℚ) ∧ p.2.w = 1/((p.1:ℚ)+1))) ∧
    (∀ q ∈ boxes, 0 ≤ q.x ∧ 0 ≤ q.y ∧ 0 < q.w ∧ 0 < q.h ∧
      q.x+q.w ≤ 1 ∧ q.y+q.h ≤ 1) ∧
    boxes.Pairwise separates ∧ (boxes.map (fun q => q.w*q.h)).sum = 1 ∧
    (∀ q ∈ otherRooms, min q.w q.h < 1/14) ∧
    mainRoom.w - 1/9 = 5/36 ∧ mainRoom.h - 1/10 = 1/10 := by
  decide +kernel

end PrefixExample

end RectangleBatchCut
