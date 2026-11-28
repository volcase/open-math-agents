import Mathlib.Tactic

/-! Classify finite rectangular groups made by joining whole, equally long
edges. The indices of the leaves are distinct. All dimensions are rational
since the only operation on lengths, apart from rotation, is addition. -/
namespace RectangleExactGroups

def side (n : ℕ) : ℚ := 1 / n
def outer (n : ℕ) : ℚ := side n + side (n + 2)

private theorem side_inj {p q : ℕ} (h : side p = side q) : p = q := by
  simpa [side, one_div] using h

private theorem outer_ne_side {p : ℕ} (hp : 0 < p) (q : ℕ) : outer p ≠ side q := by
  intro he
  unfold outer side at he
  have pp : (0 : ℚ) < p := by exact_mod_cast hp
  by_cases hz : q = 0
  · subst q
    have hpos : (0 : ℚ) < 1 / p + 1 / (↑(p + 2) : ℚ) := by positivity
    exact hpos.ne' (by simpa using he)
  have qq : (q : ℚ) ≠ 0 := by exact_mod_cast hz
  push_cast at he
  field_simp at he
  have h : (p+1) * (2*q) + 1 = (p+1)*(p+1) := by
    exact_mod_cast (show ((p:ℚ)+1)*(2*q)+1 = (p+1)*(p+1) by linarith)
  have hdiv : p+1 ∣ 1 := by
    apply (Nat.dvd_add_right (dvd_mul_right (p+1) (2*q))).mp
    rw [h]
    exact dvd_mul_right _ _
  have := Nat.le_of_dvd (by decide : 0 < 1) hdiv
  omega

private theorem outer_lt {p q : ℕ} (hp : 0 < p) (hlt : p < q) : outer q < outer p := by
  unfold outer side
  apply add_lt_add
  · apply one_div_lt_one_div_of_lt <;> exact_mod_cast ‹_›
  · apply one_div_lt_one_div_of_lt
    · exact_mod_cast (show 0 < p + 2 by omega)
    · exact_mod_cast (show p + 2 < q + 2 by omega)

private theorem outer_inj {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (h : outer p = outer q) :
    p = q := by
  rcases lt_trichotomy p q with a|a|a
  · exact ((outer_lt hp a).ne h.symm).elim
  · exact a
  · exact ((outer_lt hq a).ne h).elim

abbrev Sides (x y a b : ℚ) := (x = a ∧ y = b) ∨ (x = b ∧ y = a)
def Single (s : Finset ℕ) (x y : ℚ) :=
  ∃ n, 0 < n ∧ s = {n} ∧ Sides x y (side n) (side (n+1))
def Pair (s : Finset ℕ) (x y : ℚ) :=
  ∃ n, 0 < n ∧ s = {n, n+1} ∧ Sides x y (side (n+1)) (outer n)

/-- A finite rectangle tiled by successive horizontal or vertical straight
cuts all the way across the current rectangle. Reading the tree backwards
gives a whole-edge join, with rotations supplying both cut directions. -/
inductive Tiled : Finset ℕ → ℚ → ℚ → Prop
  | tile (n : ℕ) (hn : 0 < n) : Tiled {n} (side n) (side (n+1))
  | turn {s x y} : Tiled s x y → Tiled s y x
  | join {s t x z y} : Tiled s x y → Tiled t z y → Disjoint s t → Tiled (s ∪ t) (x+z) y

private theorem pair_terminal {s t : Finset ℕ} {x y z : ℚ}
    (ha : Pair s x y) (hb : Single t z y ∨ Pair t z y) (hd : Disjoint s t) : False := by
  obtain ⟨n, hn, rfl, hs⟩ := ha
  rcases hb with ⟨m, hm, rfl, ht⟩|⟨m, hm, rfl, ht⟩
  · simp only [Finset.disjoint_insert_left, Finset.disjoint_singleton_left,
      Finset.mem_singleton] at hd
    rcases hs with ⟨_, h⟩|⟨_, h⟩ <;> rcases ht with ⟨_, k⟩|⟨_, k⟩
    · exact outer_ne_side hn _ (h.symm.trans k)
    · exact outer_ne_side hn _ (h.symm.trans k)
    · have := side_inj (h.symm.trans k)
      omega
    · have := side_inj (h.symm.trans k)
      omega
  · simp only [Finset.disjoint_insert_left, Finset.disjoint_singleton_left,
      Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hs with ⟨_, h⟩|⟨_, h⟩ <;> rcases ht with ⟨_, k⟩|⟨_, k⟩
    · have := outer_inj hn hm (h.symm.trans k)
      tauto
    · exact outer_ne_side hn _ (h.symm.trans k)
    · exact outer_ne_side hm _ (k.symm.trans h)
    · have := side_inj (h.symm.trans k)
      omega

private theorem join_singles {s t : Finset ℕ} {x z y : ℚ}
    (a : Single s x y) (b : Single t z y) (hd : Disjoint s t) : Pair (s ∪ t) (x+z) y := by
  obtain ⟨n, hn, rfl, hs⟩ := a
  obtain ⟨m, hm, rfl, ht⟩ := b
  have hne : n ≠ m := by simpa using hd
  rcases hs with ⟨rfl, h⟩|⟨rfl, h⟩ <;> rcases ht with ⟨rfl, k⟩|⟨rfl, k⟩
  all_goals have eq := side_inj (h.symm.trans k)
  · omega
  · subst m
    exact ⟨n, hn, by simp, Or.inr ⟨rfl, h⟩⟩
  · subst n
    exact ⟨m, hm, by simp [Finset.union_comm], Or.inr ⟨add_comm _ _, k⟩⟩
  · omega

theorem classify {s : Finset ℕ} {x y : ℚ} (a : Tiled s x y) : Single s x y ∨ Pair s x y := by
  induction a with
  | tile n hn => exact Or.inl ⟨n, hn, rfl, Or.inl ⟨rfl,rfl⟩⟩
  | turn _ ih =>
    rcases ih with ⟨n, hn, ids, hs⟩|⟨n, hn, ids, hs⟩
    · exact Or.inl ⟨n, hn, ids, by unfold Sides at *; tauto⟩
    · exact Or.inr ⟨n, hn, ids, by unfold Sides at *; tauto⟩
  | join _ _ hd ia ib =>
    rcases ia with ha|ha
    · rcases ib with hb|hb
      · exact Or.inr (join_singles ha hb hd)
      · exact (pair_terminal hb (Or.inl ha) hd.symm).elim
    · exact (pair_terminal ha ib hd).elim

theorem at_most_two {s : Finset ℕ} {x y : ℚ} (a : Tiled s x y) : s.card ≤ 2 := by
  rcases classify a with ⟨n, _, rfl, _⟩|⟨n, _, rfl, _⟩ <;> simp

theorem consecutive_fit (n : ℕ) (hn : 0 < n) :
    Tiled {n, n+1} (outer n) (side (n+1)) := by
  have h := Tiled.join (Tiled.tile n hn) (Tiled.turn (Tiled.tile (n+1) (by omega)))
    (by simp : Disjoint ({n} : Finset ℕ) {n+1})
  simpa [outer] using h

end RectangleExactGroups
