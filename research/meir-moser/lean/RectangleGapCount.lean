import RectangleSlice
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Topology.MetricSpace.Bounded

/-! Counting the endpoint pairs forced by the two-interval slice argument. -/

namespace RectangleGapCount

open RectangleSlice

/-- Possible lengths forced by the two rectangles having a side of length `1/p`. -/
def GapLength (p : ℕ) (d : ℝ) : Prop :=
  d = 1 / ((p : ℝ) - 1) ∨ d = 1 / ((p : ℝ) - 1) + 1 / ((p : ℝ) + 1)

private theorem single_ne_double {p q : ℕ} (hp : 1 < p) (hq : 1 < q) :
    (1 : ℝ) / (p - 1) ≠ 1 / (q - 1) + 1 / (q + 1) := by
  have hpR : (1 : ℝ) < p := by exact_mod_cast hp
  have hqR : (1 : ℝ) < q := by exact_mod_cast hq
  intro h
  field_simp [ne_of_gt (sub_pos.mpr hpR), ne_of_gt (sub_pos.mpr hqR)] at h
  have hR : (q : ℝ) * (q - 2 * p + 2) = 1 := by nlinarith
  have hZ : (q : ℤ) * (q - 2 * p + 2) = 1 := by exact_mod_cast hR
  have hd : (q : ℤ) ∣ (1 : ℕ) := ⟨_, hZ.symm⟩
  have he := Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp hd)
  omega

private theorem single_strict {p q : ℕ} (hp : 1 < p) (hpq : p < q) :
    (1 : ℝ) / (q - 1) < 1 / (p - 1) := by
  have hpR : (1 : ℝ) < p := by exact_mod_cast hp
  have hpqR : (p : ℝ) < q := by exact_mod_cast hpq
  exact one_div_lt_one_div_of_lt (by linarith) (by linarith)

private theorem double_strict {p q : ℕ} (hp : 1 < p) (hpq : p < q) :
    (1 : ℝ) / (q - 1) + 1 / (q + 1) < 1 / (p - 1) + 1 / (p + 1) := by
  have hpqR : (p : ℝ) < q := by exact_mod_cast hpq
  exact add_lt_add (single_strict hp hpq) (one_div_lt_one_div_of_lt (by positivity) (by linarith))

/-- Either possible length identifies its integer index uniquely, even without primality. -/
theorem index_of_gap {p q : ℕ} {d : ℝ} (hp : 1 < p) (hq : 1 < q)
    (hpd : GapLength p d) (hqd : GapLength q d) : p = q := by
  rcases hpd with h | h <;> rcases hqd with k | k
  · by_contra! hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · linarith [single_strict hp hlt]
    · linarith [single_strict hq hlt]
  · exact (single_ne_double hp hq (h.symm.trans k)).elim
  · exact (single_ne_double hq hp (k.symm.trans h)).elim
  · by_contra! hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · linarith [double_strict hp hlt]
    · linarith [double_strict hq hlt]

private noncomputable def distances (X : Finset ℝ) : Finset ℝ :=
  (X.powersetCard 2).image (fun s : Finset ℝ => Metric.diam (s : Set ℝ))

private theorem gap_mem {X : Finset ℝ} {d : ℝ} (h : HasGap (X : Set ℝ) d) :
    d ∈ distances X := by
  classical
  obtain ⟨x, hx, y, hy, hxy, rfl⟩ := h
  apply Finset.mem_image.mpr
  refine ⟨{x,y}, Finset.mem_powersetCard.mpr ⟨?_, by simp [hxy.ne]⟩, ?_⟩
  · rw [Finset.insert_subset_iff, Finset.singleton_subset_iff]
    exact ⟨hx, hy⟩
  · simp [Metric.diam_pair, Real.dist_eq, abs_of_neg (sub_neg.mpr hxy)]

private theorem card_distances (X : Finset ℝ) : (distances X).card ≤ X.card.choose 2 := by
  classical
  simpa [distances, Finset.card_powersetCard] using
    (Finset.card_image_le (f := fun s : Finset ℝ => Metric.diam (s : Set ℝ))
      (s := X.powersetCard 2))

/-- At most two copies of the pair count for `2*K` levels, one on each axis.
    In particular `P` may be the odd primes strictly between `m/2` and `m`. -/
theorem count_of_gaps (P : Finset ℕ) (X Y : Finset ℝ) (K : ℕ)
    (hX : X.card ≤ 2*K) (hY : Y.card ≤ 2*K) (hP : ∀ p ∈ P, 1 < p)
    (hw : ∀ p ∈ P, ∃ d, GapLength p d ∧ (HasGap (X : Set ℝ) d ∨ HasGap (Y : Set ℝ) d)) :
    P.card ≤ 2 * (2*K).choose 2 := by
  classical
  let d (p : ℕ) := if h : p ∈ P then (hw p h).choose else 0
  have spec (p : ℕ) (hp : p ∈ P) :
      GapLength p (d p) ∧ (HasGap (X : Set ℝ) (d p) ∨ HasGap (Y : Set ℝ) (d p)) := by
    simpa [d, hp] using (hw p hp).choose_spec
  have card : P.card ≤ (distances X ∪ distances Y).card := by
    apply Finset.card_le_card_of_injOn d
    · intro p hp
      exact Finset.mem_union.mpr ((spec p hp).2.imp gap_mem gap_mem)
    · intro p hp q hq h
      exact index_of_gap (hP p hp) (hP q hq) (h ▸ (spec p hp).1) (spec q hq).1
  calc
    P.card ≤ (distances X ∪ distances Y).card := card
    _ ≤ (distances X).card + (distances Y).card := Finset.card_union_le ..
    _ ≤ X.card.choose 2 + Y.card.choose 2 := Nat.add_le_add (card_distances X) (card_distances Y)
    _ ≤ (2*K).choose 2 + (2*K).choose 2 :=
      Nat.add_le_add (Nat.choose_le_choose 2 hX) (Nat.choose_le_choose 2 hY)
    _ = 2 * (2*K).choose 2 := (two_mul _).symm

/-- The odd primes strictly between `m / 2` (in ℝ) and `m`. -/
def largeOddPrimes (m : ℕ) : Finset ℕ :=
  (Finset.range m).filter (fun p => p.Prime ∧ 2 < p ∧ m < 2*p)

theorem large_prime_count (m K : ℕ) (X Y : Finset ℝ)
    (hX : X.card ≤ 2*K) (hY : Y.card ≤ 2*K)
    (hw : ∀ p ∈ largeOddPrimes m, ∃ d, GapLength p d ∧
      (HasGap (X : Set ℝ) d ∨ HasGap (Y : Set ℝ) d)) :
    (largeOddPrimes m).card ≤ 2 * (2*K).choose 2 := by
  apply count_of_gaps _ X Y K hX hY _ hw
  intro p hp
  exact lt_trans (by decide : 1 < 2) (Finset.mem_filter.mp hp).2.2.1

set_option maxRecDepth 10000 in
/-- Testing coprimality with `64!` sieves the interval (2048, 4096).
    A composite in this interval has a prime factor below 64. -/
theorem card_largeOddPrimes_4096 : (largeOddPrimes 4096).card = 255 := by
  let xs := (List.range' 2049 2047).filter (fun p => p.gcd (Nat.factorial 64) == 1)
  have same : largeOddPrimes 4096 = xs.toFinset := by
    ext p
    simp only [largeOddPrimes, Finset.mem_filter, Finset.mem_range, xs,
      List.mem_toFinset, List.mem_filter, List.mem_range', one_mul, beq_iff_eq]
    constructor
    · rintro ⟨hlt, prime, _, hlo⟩
      exact ⟨⟨p-2049, by omega, by omega⟩, prime.coprime_factorial_of_lt (by omega)⟩
    · rintro ⟨⟨i, hi, he⟩, hcop⟩
      have small : p < 4096 := by omega
      have prime : p.Prime := by
        by_contra hn
        have hfac := (Nat.coprime_factorial_iff (m := p) (n := 64) (by omega)).mp hcop
        have sq := Nat.minFac_sq_le_self (n := p) (by omega) hn
        nlinarith [Nat.pow_le_pow_left (le_of_lt hfac) 2]
      exact ⟨small, prime, by omega, by omega⟩
  have hnd : xs.Nodup := (List.nodup_range' (s := 2049) (n := 2047) 1).filter _
  rw [same, List.toFinset_card_of_nodup hnd]
  rfl

/-- At the cutoff 4096, the 255 forced distances exceed what eight holes supply. -/
theorem nine_le_holes (K : ℕ) (X Y : Finset ℝ)
    (hX : X.card ≤ 2*K) (hY : Y.card ≤ 2*K)
    (hw : ∀ p ∈ largeOddPrimes 4096, ∃ d, GapLength p d ∧
      (HasGap (X : Set ℝ) d ∨ HasGap (Y : Set ℝ) d)) : 9 ≤ K := by
  have h := large_prime_count 4096 K X Y hX hY hw
  rw [card_largeOddPrimes_4096] at h
  by_contra! hsmall
  have hc := Nat.choose_le_choose 2 (by omega : 2*K ≤ 16)
  have h16 : Nat.choose 16 2 = 120 := by decide
  omega

end RectangleGapCount
