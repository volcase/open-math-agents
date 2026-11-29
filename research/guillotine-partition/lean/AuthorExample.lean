import LeafCounts

/-! Erel Segal-Halevi's five-panel example in MathOverflow question 379390.
Coordinates match ../author_example.json. In this file rectangle fields are
left, right, bottom, top. Cuts are labelled in the order used by the author. -/

namespace VolCase.AuthorExample

def cyan : Rect ℕ := ⟨0, 10, 8, 11⟩
def green : Rect ℕ := ⟨10, 13, 3, 11⟩
def yellow : Rect ℕ := ⟨3, 13, 0, 3⟩
def orange : Rect ℕ := ⟨0, 3, 0, 8⟩
def magenta : Rect ℕ := ⟨3, 10, 3, 8⟩
def panels : List (Rect ℕ) := [cyan, green, yellow, orange, magenta]

theorem properTiling : TileCheck 13 11 panels := by decide +kernel

theorem illustratedCuts : Cuts panels (sheet 13 11) := by
  apply Cuts.vertical 3 (by decide) (by decide) (by decide) -- c1
  · apply Cuts.horizontal 8 (by decide) (by decide) (by decide) -- c3
    · exact .leaf (p := orange) (by decide) (by decide)
    · exact .leaf (p := cyan) (by decide) (by decide)
  · apply Cuts.horizontal 3 (by decide) (by decide) (by decide) -- c2
    · exact .leaf (p := yellow) (by decide) (by decide)
    · apply Cuts.vertical 10 (by decide) (by decide) (by decide) -- c4
      · apply Cuts.horizontal 8 (by decide) (by decide) (by decide) -- c5
        · exact .leaf (p := magenta) (by decide) (by decide)
        · exact .leaf (p := cyan) (by decide) (by decide)
      · exact .leaf (p := green) (by decide) (by decide)

local macro "example_arith" : tactic =>
  `(tactic| norm_num [panels, cyan, green, yellow, orange, magenta, sheet, asReal,
       Rect.map, Rect.leftOf, Rect.rightOf, Rect.below, Rect.above, Rect.contains])

/-- The drawing's actual unrestricted tree, with real saw coordinates. -/
def illustratedPlan : SawTree (panels.map asReal) (asReal (sheet 13 11)) := by
  apply SawTree.vertical 3 (by example_arith) (by example_arith)
  · apply SawTree.horizontal 8 (by example_arith) (by example_arith)
    · exact .leaf (p := asReal orange) (by example_arith) (by example_arith)
    · exact .leaf (p := asReal cyan) (by example_arith) (by example_arith)
  · apply SawTree.horizontal 3 (by example_arith) (by example_arith)
    · exact .leaf (p := asReal yellow) (by example_arith) (by example_arith)
    · apply SawTree.vertical 10 (by example_arith) (by example_arith)
      · apply SawTree.horizontal 8 (by example_arith) (by example_arith)
        · exact .leaf (p := asReal magenta) (by example_arith) (by example_arith)
        · exact .leaf (p := asReal cyan) (by example_arith) (by example_arith)
      · exact .leaf (p := asReal green) (by example_arith) (by example_arith)

/-- Panel order is cyan, green, yellow, orange, magenta. -/
theorem illustratedPieceCounts :
    (panels.map asReal).map illustratedPlan.count = [2, 1, 1, 1, 1] := by
  norm_num [panels, cyan, green, yellow, orange, magenta, sheet, asReal,
    Rect.map, Rect.leftOf, Rect.rightOf, Rect.below, Rect.above, Rect.overlaps,
    illustratedPlan, SawTree.count]

end VolCase.AuthorExample
