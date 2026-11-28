import Mathlib

/-! A partition of the harmonic rectangle indices into four-tile groups. -/

namespace RectangleStaggeredIndex

def B (n : ℕ) : ℕ := n * (2*n+1)

theorem B_gt {n : ℕ} (hn : 0 < n) : n < B n := by
  unfold B
  nlinarith [Nat.mul_pos hn hn]

theorem B_injective : Function.Injective B := by
  apply StrictMono.injective
  apply strictMono_nat_of_lt_succ
  intro n
  unfold B
  nlinarith

/-- A positive orbit root is selected, and each successive partner switches status. -/
def Selected (n : ℕ) : Prop :=
  0 < n ∧ ∀ m : ℕ, (h : m < n) → B m = n → ¬ Selected m
termination_by n

theorem selected_pos {n : ℕ} (h : Selected n) : 0 < n := by
  rw [Selected] at h
  exact h.1

theorem selected_partner_iff {n : ℕ} (hn : 0 < n) :
    Selected (B n) ↔ ¬ Selected n := by
  conv_lhs => rw [Selected]
  constructor
  · intro h
    exact h.2 n (B_gt hn) rfl
  · intro h
    exact ⟨hn.trans (B_gt hn), fun m _ hm => B_injective hm ▸ h⟩

def P : Set ℕ := {n | Selected n}

theorem disjoint_partner : Disjoint P (B '' P) := by
  rw [Set.disjoint_left]
  rintro _ hx ⟨n, hn, rfl⟩
  exact (selected_partner_iff (selected_pos hn)).mp hx hn

/-- Each positive index is selected itself or is the partner of exactly one
selected index. -/
theorem pair_owner (k : ℕ) (hk : 0 < k) :
    ∃! n, Selected n ∧ (k = n ∨ k = B n) := by
  classical
  by_cases hs : Selected k
  · refine ⟨k, ⟨hs, Or.inl rfl⟩, ?_⟩
    intro n hn
    rcases hn with ⟨sn, he | he⟩
    · exact he.symm
    · exfalso
      exact (selected_partner_iff (selected_pos sn)).mp (he ▸ hs) sn
  · obtain ⟨m, sm, hm⟩ : ∃ m, Selected m ∧ B m = k := by
      by_contra! none
      apply hs
      rw [Selected]
      exact ⟨hk, fun m _ hm sm => none m sm hm⟩
    refine ⟨m, ⟨sm, Or.inr hm.symm⟩, ?_⟩
    intro j hj
    rcases hj with ⟨sj, he | he⟩
    · exact (hs (he.symm ▸ sj)).elim
    · exact B_injective (he.symm.trans hm.symm)

theorem union_partner : P ∪ B '' P = {n | 0 < n} := by
  ext k
  constructor
  · rintro (hs | ⟨n, hs, rfl⟩)
    · exact selected_pos hs
    · exact (selected_pos hs).trans (B_gt (selected_pos hs))
  · intro hk
    obtain ⟨n, ⟨sn, h | h⟩, _⟩ := pair_owner k hk
    · exact Or.inl (h.symm ▸ sn)
    · exact Or.inr ⟨n, sn, h.symm⟩

def quadruple (n : ℕ) : Finset ℕ := {2*n, 2*n+1, 2*(B n), 2*(B n)+1}

theorem mem_quadruple_iff {k n : ℕ} :
    k ∈ quadruple n ↔ k / 2 = n ∨ k / 2 = B n := by
  simp only [quadruple, Finset.mem_insert, Finset.mem_singleton]
  omega

/-- Every harmonic rectangle after the first has exactly one selected group. -/
theorem tile_owner (k : ℕ) (hk : 2 ≤ k) :
    ∃! n, n ∈ P ∧ k ∈ quadruple n := by
  simpa only [P, Set.mem_ofPred_eq, mem_quadruple_iff] using
    pair_owner (k/2) (by omega)

theorem quadruple_card {n : ℕ} (hn : 0 < n) : (quadruple n).card = 4 := by
  have h := B_gt hn
  simp [quadruple, show 2*n ≠ 2*(B n) by omega,
    show 2*n ≠ 2*(B n)+1 by omega, show 2*n+1 ≠ 2*(B n) by omega]

end RectangleStaggeredIndex
