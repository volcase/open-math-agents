import LeafCounts

/-! Verification of the three-piece shop plan, including its real-coordinate
interpretation in the same unrestricted `SawTree` as the lower bound. -/

namespace VolCase.ShopPlan

inductive Plan where
  | leaf
  | vertical (x : ℕ) (low high : Plan)
  | horizontal (y : ℕ) (low high : Plan)

/-- Check each strict cut and every final piece's containment. -/
def Plan.valid (ps : List (Rect ℕ)) (r : Rect ℕ) : Plan → Bool
  | .leaf => ps.any (fun p => decide (p.contains r))
  | .vertical x a b => decide (r.left < x ∧ x < r.right) &&
      a.valid ps (r.leftOf x) && b.valid ps (r.rightOf x)
  | .horizontal y a b => decide (r.bottom < y ∧ y < r.top) &&
      a.valid ps (r.below y) && b.valid ps (r.above y)

def Plan.pieces (r p : Rect ℕ) : Plan → ℕ
  | .leaf => if p.overlaps r then 1 else 0
  | .vertical x a b => a.pieces (r.leftOf x) p + b.pieces (r.rightOf x) p
  | .horizontal y a b => a.pieces (r.below y) p + b.pieces (r.above y) p

noncomputable def Plan.realize {ps : List (Rect ℕ)} (t : Plan) (r : Rect ℕ)
    (h : t.valid ps r = true) : SawTree (ps.map asReal) (asReal r) := by
  induction t generalizing r with
  | leaf =>
    have owns := List.any_eq_true.mp h
    exact .leaf (p := asReal owns.choose) (List.mem_map_of_mem owns.choose_spec.1)
      (Rect.map_contains (fun _ _ z => Nat.cast_le.mpr z)
        (fun _ _ z => Nat.cast_le.mpr z) (of_decide_eq_true owns.choose_spec.2))
  | vertical x a b ia ib =>
    simp only [Plan.valid, Bool.and_eq_true, decide_eq_true_eq] at h
    exact .vertical (x : ℝ) (Nat.cast_lt.mpr h.1.1.1) (Nat.cast_lt.mpr h.1.1.2)
      (ia _ h.1.2) (ib _ h.2)
  | horizontal y a b ia ib =>
    simp only [Plan.valid, Bool.and_eq_true, decide_eq_true_eq] at h
    exact .horizontal (y : ℝ) (Nat.cast_lt.mpr h.1.1.1) (Nat.cast_lt.mpr h.1.1.2)
      (ia _ h.1.2) (ib _ h.2)

theorem Plan.pieces_eq_real {ps : List (Rect ℕ)} (t : Plan) (r p : Rect ℕ)
    (h : t.valid ps r = true) : (t.realize r h).count (asReal p) = t.pieces r p := by
  induction t generalizing r with
  | leaf =>
    have same : (asReal p).overlaps (asReal r) ↔ p.overlaps r := by
      simp [asReal, Rect.map, Rect.overlaps]
    change (if (asReal p).overlaps (asReal r) then 1 else 0) =
      (if p.overlaps r then 1 else 0)
    by_cases overlap : p.overlaps r
    · rw [if_pos (same.mpr overlap), if_pos overlap]
    · rw [if_neg (fun z => overlap (same.mp z)), if_neg overlap]
  | vertical x a b ia ib =>
    have ok := h
    simp only [Plan.valid, Bool.and_eq_true] at ok
    exact congrArg₂ Nat.add (ia (r.leftOf x) ok.1.2) (ib (r.rightOf x) ok.2)
  | horizontal y a b ia ib =>
    have ok := h
    simp only [Plan.valid, Bool.and_eq_true] at ok
    exact congrArg₂ Nat.add (ia (r.below y) ok.1.2) (ib (r.above y) ok.2)

-- BEGIN SHOP DATA

def shopPanels : List (Rect ℕ) :=
  [⟨0, 7, 0, 2⟩,
   ⟨7, 14, 0, 1⟩,
   ⟨14, 16, 0, 7⟩,
   ⟨7, 8, 1, 2⟩,
   ⟨8, 14, 1, 3⟩,
   ⟨0, 1, 2, 9⟩,
   ⟨1, 3, 2, 8⟩,
   ⟨3, 5, 2, 7⟩,
   ⟨5, 8, 2, 4⟩,
   ⟨8, 9, 3, 4⟩,
   ⟨9, 14, 3, 5⟩,
   ⟨5, 9, 4, 6⟩,
   ⟨9, 10, 5, 6⟩,
   ⟨10, 12, 5, 9⟩,
   ⟨12, 14, 5, 8⟩,
   ⟨5, 6, 6, 7⟩,
   ⟨6, 10, 6, 10⟩,
   ⟨3, 4, 7, 8⟩,
   ⟨4, 6, 7, 11⟩,
   ⟨14, 15, 7, 8⟩,
   ⟨15, 16, 7, 14⟩,
   ⟨1, 2, 8, 9⟩,
   ⟨2, 4, 8, 11⟩,
   ⟨12, 13, 8, 9⟩,
   ⟨13, 15, 8, 14⟩,
   ⟨0, 2, 9, 16⟩,
   ⟨10, 11, 9, 10⟩,
   ⟨11, 13, 9, 14⟩,
   ⟨6, 7, 10, 11⟩,
   ⟨7, 11, 10, 12⟩,
   ⟨2, 7, 11, 13⟩,
   ⟨7, 8, 12, 13⟩,
   ⟨8, 11, 12, 14⟩,
   ⟨2, 8, 13, 15⟩,
   ⟨8, 9, 14, 15⟩,
   ⟨9, 16, 14, 16⟩,
   ⟨2, 9, 15, 16⟩]

def shopCuts : Plan :=
  (.vertical 14
    (.horizontal 1
      (.vertical 7
        .leaf
        .leaf)
      (.vertical 9
        (.horizontal 10
          (.vertical 6
            (.horizontal 2
              .leaf
              (.vertical 2
                (.horizontal 9
                  (.vertical 1
                    .leaf
                    (.horizontal 8
                      .leaf
                      .leaf))
                  .leaf)
                (.vertical 4
                  (.horizontal 8
                    (.vertical 3
                      .leaf
                      (.horizontal 7
                        .leaf
                        .leaf))
                    .leaf)
                  (.horizontal 7
                    (.vertical 5
                      .leaf
                      (.horizontal 4
                        .leaf
                        (.horizontal 6
                          .leaf
                          .leaf)))
                    .leaf))))
            (.horizontal 4
              (.vertical 8
                (.horizontal 2
                  (.vertical 7
                    .leaf
                    .leaf)
                  .leaf)
                (.horizontal 3
                  .leaf
                  .leaf))
              (.horizontal 6
                .leaf
                .leaf)))
          (.vertical 2
            .leaf
            (.horizontal 15
              (.vertical 7
                (.horizontal 11
                  (.vertical 4
                    .leaf
                    (.vertical 6
                      .leaf
                      .leaf))
                  (.horizontal 13
                    .leaf
                    .leaf))
                (.horizontal 12
                  .leaf
                  (.vertical 8
                    (.horizontal 13
                      .leaf
                      .leaf)
                    (.horizontal 14
                      .leaf
                      .leaf))))
              .leaf)))
        (.horizontal 3
          .leaf
          (.horizontal 5
            .leaf
            (.horizontal 14
              (.vertical 11
                (.horizontal 10
                  (.vertical 10
                    (.horizontal 6
                      .leaf
                      .leaf)
                    (.horizontal 9
                      .leaf
                      .leaf))
                  (.horizontal 12
                    .leaf
                    .leaf))
                (.vertical 12
                  (.horizontal 9
                    .leaf
                    .leaf)
                  (.horizontal 8
                    .leaf
                    (.vertical 13
                      (.horizontal 9
                        .leaf
                        .leaf)
                      .leaf))))
              .leaf)))))
    (.horizontal 7
      .leaf
      (.horizontal 14
        (.vertical 15
          (.horizontal 8
            .leaf
            .leaf)
          .leaf)
        .leaf)))

def expectedCounts : List ℕ :=
  [3, 1, 1, 1, 2, 1, 2, 2, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 1, 2, 2, 1, 2, 1]

-- END SHOP DATA

def Plan.numberOfCuts : Plan → ℕ
  | .leaf => 0
  | .vertical _ a b | .horizontal _ a b => 1 + a.numberOfCuts + b.numberOfCuts

theorem cutTotal : shopCuts.numberOfCuts = 54 := by decide +kernel

theorem validPlan : shopCuts.valid shopPanels (sheet 16 16) = true := by decide +kernel

noncomputable def workingPlan : SawTree (shopPanels.map asReal) (asReal (sheet 16 16)) :=
  shopCuts.realize _ validPlan

/-- The actual final-piece count for each original panel in the real saw plan. -/
theorem exactCounts : (shopPanels.map asReal).map workingPlan.count = expectedCounts := by
  calc
    _ = shopPanels.map (fun p => shopCuts.pieces (sheet 16 16) p) := by
      rw [List.map_map]
      apply List.map_congr_left
      intro p _
      exact shopCuts.pieces_eq_real (sheet 16 16) p validPlan
    _ = _ := by decide +kernel

theorem summary : expectedCounts.length = 37 ∧ expectedCounts[0]? = some 3 ∧
    expectedCounts.count 1 = 20 ∧ expectedCounts.count 2 = 16 ∧ expectedCounts.count 3 = 1 := by
  decide +kernel

#print axioms exactCounts

end VolCase.ShopPlan
