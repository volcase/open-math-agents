import FormalConjectures.Mathoverflow.«34145»

/-!
Finite-prefix compactness for the harmonic rectangles in MathOverflow 34145.
The finite witnesses may be unrelated and may use arbitrary real angles.
The geometric compactness argument follows Greg Martin, "Compactness theorems
for geometric packings" (2002), Section 5.
-/

namespace RectangleLimit

open Set Mathoverflow34145

private noncomputable def undo (a : ℝ × ℝ) (u : Real.Angle) (p : ℝ × ℝ) : ℝ × ℝ :=
  ((p.1 - a.1)*u.cos + (p.2 - a.2)*u.sin,
   -(p.1 - a.1)*u.sin + (p.2 - a.2)*u.cos)

/-- The rigid motion used to place a rectangle, as a homeomorphism. -/
noncomputable def placementMap (a : ℝ × ℝ) (u : Real.Angle) :
    (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun := rigidMotion a u
  invFun := undo a u
  left_inv := by
    rintro ⟨x,y⟩
    have h := u.cos_sq_add_sin_sq
    apply Prod.ext
    · simp only [undo, rigidMotion]; linear_combination x*h
    · simp only [undo, rigidMotion]; linear_combination y*h
  right_inv := by
    rintro ⟨x,y⟩
    have h := u.cos_sq_add_sin_sq
    apply Prod.ext
    · simp only [undo, rigidMotion]; linear_combination (x-a.1)*h
    · simp only [undo, rigidMotion]; linear_combination (y-a.2)*h
  continuous_toFun := by unfold rigidMotion; fun_prop
  continuous_invFun := by unfold undo; fun_prop

private lemma inside_iff (w h : ℝ) (a : ℝ × ℝ) (u : Real.Angle) (p : ℝ × ℝ) :
    p ∈ interior (Rectangle.toSet ⟨w,h,a,u⟩) ↔
      undo a u p ∈ interior (scale w h '' unitSquare) := by
  let e := placementMap a u
  change p ∈ interior (e '' (scale w h '' unitSquare)) ↔ e.symm p ∈ _
  rw [← e.image_interior, e.image_eq_preimage_symm]
  rfl

private lemma inside_open {X : Type*} [TopologicalSpace X]
    (a : X → ℝ × ℝ) (u : X → Real.Angle) (ha : Continuous a) (hu : Continuous u)
    (w h : ℝ) (p : ℝ × ℝ) :
    IsOpen {x : X | p ∈ interior (Rectangle.toSet ⟨w,h,a x,u x⟩)} := by
  simp only [inside_iff]
  have hc : Continuous (fun x => undo (a x) (u x) p) := by
    have hcos := Real.Angle.continuous_cos.comp hu
    have hsin := Real.Angle.continuous_sin.comp hu
    unfold undo
    fun_prop
  exact isOpen_interior.preimage hc

theorem closed_pair {X : Type*} [TopologicalSpace X]
    (a b : X → ℝ × ℝ) (u v : X → Real.Angle)
    (ha : Continuous a) (hb : Continuous b) (hu : Continuous u) (hv : Continuous v)
    (w h W H : ℝ) :
    IsClosed {x : X | interior (Rectangle.toSet ⟨w,h,a x,u x⟩) ∩
      interior (Rectangle.toSet ⟨W,H,b x,v x⟩) = ∅} := by
  rw [← isOpen_compl_iff]
  have he : {x : X | interior (Rectangle.toSet ⟨w,h,a x,u x⟩) ∩
      interior (Rectangle.toSet ⟨W,H,b x,v x⟩) = ∅}ᶜ =
      ⋃ p : ℝ × ℝ, {x : X | p ∈ interior (Rectangle.toSet ⟨w,h,a x,u x⟩)} ∩
        {x : X | p ∈ interior (Rectangle.toSet ⟨W,H,b x,v x⟩)} := by
    ext x
    simp [← Set.nonempty_iff_ne_empty, Set.Nonempty]
  rw [he]
  exact isOpen_iUnion fun p => (inside_open a u ha hu w h p).inter (inside_open b v hb hv W H p)

end RectangleLimit

namespace RectangleLimit

open Mathoverflow34145 Set

lemma square_as_product :
    unitSquare = (Icc (0 : ℝ) 1) ×ˢ (Icc (0 : ℝ) 1) := by
  ext p
  change (_ ∧ _ ∧ _ ∧ _) ↔ (_ ∧ _) ∧ _ ∧ _
  tauto

lemma compact_square : IsCompact unitSquare := by
  rw [square_as_product]
  exact isCompact_Icc.prod isCompact_Icc

instance squareCompactSpace : CompactSpace unitSquare :=
  isCompact_iff_compactSpace.mp compact_square

lemma anchor_mem (r : Rectangle) : r.start ∈ r.toSet := by
  refine ⟨(0,0), ⟨(0,0), ?_, ?_⟩, ?_⟩
  · norm_num [unitSquare]
  · simp [scale]
  · simp [rigidMotion]

lemma closed_inside {X : Type*} [TopologicalSpace X] (a : X → ℝ × ℝ) (u : X → Real.Angle)
    (ha : Continuous a) (hu : Continuous u) (w h : ℝ) :
    IsClosed {x : X | (Rectangle.toSet ⟨w,h,a x,u x⟩) ⊆ unitSquare} := by
  have eqn : {x : X | (Rectangle.toSet ⟨w,h,a x,u x⟩) ⊆ unitSquare} =
      ⋂ p : unitSquare, (fun x => rigidMotion (a x) (u x) (scale w h p.val)) ⁻¹' unitSquare := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage]
    constructor
    · intro inside p
      exact inside ⟨_, ⟨p.val, p.property, rfl⟩, rfl⟩
    · rintro hp q ⟨_, ⟨p,hp',rfl⟩,rfl⟩
      exact hp ⟨p,hp'⟩
  rw [eqn]
  apply isClosed_iInter
  intro p
  apply compact_square.isClosed.preimage
  unfold rigidMotion
  have hcos : Continuous (fun x => (u x).cos) := Real.Angle.continuous_cos.comp hu
  have hsin : Continuous (fun x => (u x).sin) := Real.Angle.continuous_sin.comp hu
  fun_prop

end RectangleLimit

namespace RectangleLimit

open Mathoverflow34145 Set

/-- Independent positions and rotations for the first N rectangles. -/
def PrefixFits (N : ℕ) : Prop :=
  ∃ r : Fin N → Rectangle,
    (∀ i, (r i).width = 1 / ((i.val : ℝ) + 1)) ∧
    (∀ i, (r i).height = 1 / ((i.val : ℝ) + 2)) ∧
    (∀ i, (r i).toSet ⊆ unitSquare) ∧
    Pairwise (fun i j => interior (r i).toSet ∩ interior (r j).toSet = ∅)

private abbrev Poses := ℕ → (unitSquare × Real.Angle)

private noncomputable def placed (p : Poses) (n : ℕ) : Rectangle :=
  ⟨1 / ((n : ℝ) + 1), 1 / ((n : ℝ) + 2), (p n).1.val, (p n).2⟩

private def valid (N : ℕ) : Set Poses := {p |
  (∀ i < N, (placed p i).toSet ⊆ unitSquare) ∧
  (∀ i < N, ∀ j < N, i ≠ j →
    interior (placed p i).toSet ∩ interior (placed p j).toSet = ∅)}

private lemma anchor_cont (i : ℕ) : Continuous (fun p : Poses => (p i).1.val) :=
  continuous_subtype_val.comp (continuous_fst.comp (continuous_apply i))

private lemma angle_cont (i : ℕ) : Continuous (fun p : Poses => (p i).2) :=
  continuous_snd.comp (continuous_apply i)

private lemma valid_closed (N : ℕ) : IsClosed (valid N) := by
  simp only [valid, ofPred_and, ofPred_forall]
  apply IsClosed.inter
  · exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      closed_inside _ _ (anchor_cont i) (angle_cont i) _ _
  · exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_iInter fun j => isClosed_iInter fun _ => isClosed_iInter fun _ =>
        closed_pair _ _ _ _ (anchor_cont i) (anchor_cont j) (angle_cont i) (angle_cont j) _ _ _ _

private lemma valid_nonempty {N : ℕ} (h : PrefixFits N) : (valid N).Nonempty := by
  classical
  obtain ⟨r,hw,hh,hin,hd⟩ := h
  let p : Poses := fun i => if hi : i < N then
    (⟨(r ⟨i,hi⟩).start, hin _ (anchor_mem _)⟩, (r ⟨i,hi⟩).rotation)
    else (⟨(0,0), by norm_num [unitSquare]⟩, 0)
  have he (i : ℕ) (hi : i < N) : placed p i = r ⟨i,hi⟩ := by
    let t : Fin N := ⟨i,hi⟩
    have eta : Rectangle.mk (r t).width (r t).height (r t).start (r t).rotation = r t := rfl
    simpa only [placed,p,dif_pos hi, hw,hh,t] using eta
  refine ⟨p, fun i hi => ?_, fun i hi j hj hij => ?_⟩
  · rw [he i hi]; exact hin _
  · rw [he i hi,he j hj]; exact hd (fun eq => hij (congrArg Fin.val eq))

/-- It suffices to pack each finite prefix, even with a new placement at every length. -/
theorem pack_of_every_prefix (h : ∀ N, PrefixFits N) :
    type_of% @Mathoverflow34145.rectangles_pack_unit_square := by
  let : Fact (0 < 2 * Real.pi) := ⟨Real.two_pi_pos⟩
  let : CompactSpace Real.Angle := (inferInstance : CompactSpace (AddCircle (2 * Real.pi)))
  have decreasing (i : ℕ) : valid (i+1) ⊆ valid i := by
    rintro p ⟨hp,hd⟩
    exact ⟨fun _ hi => hp _ (by omega),fun _ hi _ hj => hd _ (by omega) _ (by omega)⟩
  obtain ⟨p,hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    valid decreasing (fun N => valid_nonempty (h N)) (valid_closed 0).isCompact valid_closed
  have all := Set.mem_iInter.mp hp
  refine ⟨⟨placed p, fun _ => rfl, fun _ => rfl⟩, fun n => (all (n+1)).1 n (by omega), ?_⟩
  intro i j hij
  exact (all (max i j+1)).2 i (by omega) j (by omega) hij

theorem pack_iff_every_prefix :
    (type_of% @Mathoverflow34145.rectangles_pack_unit_square) ↔ ∀ N, PrefixFits N := by
  refine ⟨?_, pack_of_every_prefix⟩
  rintro ⟨c,hin,hd⟩ N
  exact ⟨fun i => c.rect i, fun i => c.rect_width i, fun i => c.rect_height i,
    fun i => hin i, fun _ _ h => hd (fun e => h (Fin.ext e))⟩

end RectangleLimit
