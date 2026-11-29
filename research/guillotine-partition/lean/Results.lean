import Witness
import ShopPlan

namespace VolCase.Witness

/-- For every finite, unrestricted real-coordinate saw plan that separates the
    37 original panels of the 16 × 16 witness, some original panel overlaps
    three or more terminal pieces in positive area. -/
theorem everyPlanHasThreePieces
    (t : SawTree (panels.map asReal) (asReal (sheet 16 16))) :
    ∃ p ∈ panels.map asReal, 3 ≤ t.count p :=
  t.exists_three (partition_of_tileCheck validTiling) noRealCuts

#print axioms everyPlanHasThreePieces

/-- An explicit complete plan attains the listed piece counts on these same
    original panels. -/
theorem attainable :
    ∃ t : SawTree (panels.map asReal) (asReal (sheet 16 16)),
      (panels.map asReal).map t.count = ShopPlan.expectedCounts :=
  ⟨ShopPlan.workingPlan, ShopPlan.exactCounts⟩

/-- The optimal worst-panel count on this layout is exactly three. -/
theorem optimalWorstPanel :
    (∀ t : SawTree (panels.map asReal) (asReal (sheet 16 16)),
      ∃ p ∈ panels.map asReal, 3 ≤ t.count p) ∧
    (∃ t : SawTree (panels.map asReal) (asReal (sheet 16 16)),
      ∀ p ∈ panels.map asReal, t.count p ≤ 3) := by
  refine ⟨everyPlanHasThreePieces, ?_⟩
  obtain ⟨t, counts⟩ := attainable
  refine ⟨t, ?_⟩
  intro p hp
  have h : t.count p ∈ ShopPlan.expectedCounts := counts ▸ List.mem_map_of_mem hp
  have all : ∀ n ∈ ShopPlan.expectedCounts, n ≤ 3 := by decide +kernel
  exact all _ h

#print axioms optimalWorstPanel

end VolCase.Witness
