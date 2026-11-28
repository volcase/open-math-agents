import RectangleChamber
import Mathlib.NumberTheory.Bertrand

/-! An effective bound valid at every sufficiently large cutoff. The small-prime
and medium-prime product bounds follow Mathlib's proof of Bertrand's postulate.
The upper-half prime factors are retained and counted. -/

namespace RectangleChamberGrowth

open Finset Nat RectangleGapCount
open scoped BigOperators

/-- Retain the contribution of primes in the upper half of Bertrand's product. -/
private theorem central_upper (n : ℕ) (hn : 2 < n) :
    centralBinom n ≤ ((2*n)^(sqrt (2*n)) * 4^(2*n/3)) *
      (2*n)^(largeOddPrimes (2*n)).card := by
  let lo := (Finset.range (2*n/3 + 1)).filter Nat.Prime
  let hi := largeOddPrimes (2*n)
  let f p := p ^ (centralBinom n).factorization p
  have hn0 : 0 < 2*n := by omega
  have dis : Disjoint lo hi := by
    apply Finset.disjoint_left.mpr
    intro p hpl hph
    have h₁ := Finset.mem_range.mp (Finset.mem_filter.mp hpl).1
    have h₂ := (Finset.mem_filter.mp hph).2.2.2
    omega
  have sub : lo ∪ hi ⊆ range (2*n+1) := by
    intro p hp
    rcases Finset.mem_union.mp hp with h|h
    · have hh := Finset.mem_range.mp (Finset.mem_filter.mp h).1
      exact Finset.mem_range.mpr (by omega)
    · have hh := Finset.mem_range.mp (Finset.mem_filter.mp h).1
      exact Finset.mem_range.mpr (by omega)
  have prod_eq : centralBinom n = (∏ p ∈ lo, f p) * ∏ p ∈ hi, f p := by
    rw [← Finset.prod_union dis, ← prod_pow_factorization_centralBinom]
    symm
    apply Finset.prod_subset sub
    intro p hp hout
    have hpmax := Finset.mem_range.mp hp
    by_cases hpp : p.Prime
    · have mp : 2*n ≠ p := by
        rintro rfl
        exact (Nat.not_prime_mul (by decide : 2 ≠ 1) (by omega : n ≠ 1)) hpp
      have hnle : p ≤ n := by
        by_contra! hl
        exact hout (Finset.mem_union_right _ (Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr (by omega),hpp,by omega,by omega⟩))
      have hbig : 2*n < 3*p := by
        by_contra! hl
        exact hout (Finset.mem_union_left _ (Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr (by omega),hpp⟩))
      simp [f, Nat.factorization_centralBinom_of_two_mul_self_lt_three_mul hn hnle hbig]
    · simp [f, factorization_eq_zero_of_not_prime _ hpp]
  rw [prod_eq]
  apply Nat.mul_le_mul
  · rw [← Finset.prod_filter_mul_prod_filter_not lo (· ≤ sqrt (2*n))]
    apply Nat.mul_le_mul
    · refine (Finset.prod_le_prod' fun p _ => (pow_factorization_choose_le hn0 :
          f p ≤ 2*n)).trans ?_
      rw [Finset.prod_const]
      apply pow_right_mono₀ (by omega)
      calc
        _ ≤ (Finset.Icc 1 (sqrt (2*n))).card := Finset.card_le_card (by
          intro p hp
          obtain ⟨hlo,hs⟩ := Finset.mem_filter.mp hp
          exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.mp hlo).2.one_lt.le,hs⟩)
        _ = _ := by simp
    · apply le_trans _ (primorial_le_four_pow (2*n/3))
      refine (Finset.prod_le_prod' fun p hp => (?_ : f p ≤ p)).trans ?_
      · obtain ⟨hlo,hs⟩ := Finset.mem_filter.mp hp
        exact (pow_right_mono₀ (Finset.mem_filter.mp hlo).2.one_lt.le
          (Nat.factorization_choose_le_one (Nat.sqrt_lt'.mp (not_le.mp hs)))).trans (pow_one p).le
      exact Finset.prod_le_prod_of_subset_of_one_le' (Finset.filter_subset _ _)
        (fun p hp _ => (Finset.mem_filter.mp hp).2.one_lt.le)
  · refine (Finset.prod_le_prod' fun p _ => (pow_factorization_choose_le hn0 :
        f p ≤ 2*n)).trans ?_
    simp [hi]

private theorem numerical (C n : ℕ) (ha : 17*4^32 + 512 + (C+8)^2 ≤ n/16) :
    n * (((2*n)^(sqrt (2*n)) * 4^(2*n/3)) * (2*n)^C) ≤ 4^n := by
  let a := n/16
  change _ ≤ a at ha
  have h₀ : 512 ≤ a := by omega
  have hna : n ≤ 17*a := by dsimp [a] at *; omega
  have h16 : 16*a ≤ n := by dsimp [a]; omega
  let t := sqrt (2*a)
  have ht : C+8 ≤ t := by
    apply Nat.le_sqrt'.mpr
    omega
  have hroot : sqrt (2*n) < 5*(t+1) := by
    apply Nat.sqrt_lt'.mpr
    have hs := Nat.lt_succ_sqrt' (2*a)
    change 2*a < (t+1)^2 at hs
    nlinarith
  have hbase : 2*n ≤ (2*a)^2 := by nlinarith
  have hx : (2*n)^(sqrt (2*n)+C) ≤ (2*a)^(16*t) := by
    calc
      _ ≤ ((2*a)^2)^(sqrt (2*n)+C) := Nat.pow_le_pow_left hbase _
      _ = (2*a)^(2*(sqrt (2*n)+C)) := (pow_mul ..).symm
      _ ≤ _ := pow_right_mono₀ (by omega) (by omega)
  have hf : n * 4^32 ≤ a^16 := by
    calc
      n * 4^32 ≤ (17*a) * 4^32 := Nat.mul_le_mul_right _ hna
      _ = a * (17*4^32) := by ring
      _ ≤ a*a := Nat.mul_le_mul_left _ (by omega)
      _ = a^2 := (sq a).symm
      _ ≤ _ := pow_right_mono₀ (by omega) (by decide)
  have hex : 2*n/3 ≤ 32+16*(2*a/3) := by dsimp [a]; omega
  have hfour : 4^(2*n/3) ≤ 4^32 * 4^(16*(2*a/3)) := by
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) hex
  calc
    _ = n * ((2*n)^(sqrt (2*n)+C) * 4^(2*n/3)) := by rw [pow_add]; ring
    _ ≤ n * ((2*a)^(16*t) * (4^32 * 4^(16*(2*a/3)))) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul hx hfour)
    _ = (n*4^32) * ((2*a)^(16*t) * 4^(16*(2*a/3))) := by ring
    _ ≤ a^16 * ((2*a)^(16*t) * 4^(16*(2*a/3))) := Nat.mul_le_mul_right _ hf
    _ = (a*(2*a)^t*4^(2*a/3))^16 := by
      simp only [mul_pow, ← pow_mul]
      rw [Nat.mul_comm t 16, Nat.mul_comm (2*a/3) 16]
      ring
    _ ≤ (4^a)^16 := Nat.pow_le_pow_left (bertrand_main_inequality h₀) _
    _ ≤ 4^n := by
      rw [← pow_mul]
      exact Nat.pow_le_pow_right (by decide) (by omega)

/-- An explicit threshold beyond which every upper-half interval has more than
C odd primes. The deliberately coarse threshold grows quadratically with C. -/
def threshold (C : ℕ) := 32*(17*4^32 + 512 + (C+8)^2)

theorem large_primes_of_threshold (C m : ℕ) (h : threshold C ≤ m) :
    C < (largeOddPrimes m).card := by
  let n := m/2
  have ha : 17*4^32 + 512 + (C+8)^2 ≤ n/16 := by
    dsimp [threshold] at h
    dsimp [n]
    omega
  have hn : 4 ≤ n := by omega
  have sub : largeOddPrimes (2*n) ⊆ largeOddPrimes m := by
    intro p hp
    obtain ⟨hpr,hp',h₂,h₃⟩ := Finset.mem_filter.mp hp
    have h₁ := Finset.mem_range.mp hpr
    dsimp [n] at h₁ h₃
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),hp',h₂,by omega⟩
  by_contra! hlow
  have hc := (Finset.card_le_card sub).trans hlow
  have upper := central_upper n (by omega)
  have hmono : (2*n)^(largeOddPrimes (2*n)).card ≤ (2*n)^C :=
    pow_right_mono₀ (by omega) hc
  have hprod := Nat.mul_le_mul_left ((2*n)^sqrt (2*n) * 4^(2*n/3)) hmono
  have hup := (Nat.mul_le_mul_left n (upper.trans hprod)).trans (numerical C n ha)
  exact (Nat.four_pow_lt_mul_centralBinom n hn).not_ge hup

open RectangleChamber

/-- Every exact axis-parallel rectangular dissection requires more than K
chambers at every cutoff beyond the explicit threshold. -/
theorem chamber_count_of_threshold (m K : ℕ) (hm : threshold (2*(2*K).choose 2) ≤ m)
    {κ : Type*} (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (hp : Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h))
    (hs : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) : K < holes.card := by
  have hlarge := large_primes_of_threshold _ m hm
  have hbound := chamber_bound m holes b h hp hs
  by_contra! hK
  have hmon := Nat.choose_le_choose 2 (Nat.mul_le_mul_left 2 hK)
  omega

set_option exponentiation.threshold 1100 in
/-- At Jiang's explicit tail threshold, every such prefix dissection already
requires more than 10^249 rectangular chambers. -/
theorem chambers_at_jiang_threshold (m : ℕ) (hm : 10^1000 ≤ m)
    {κ : Type*} (holes : Finset κ) (b : ℕ → Box) (h : κ → Box)
    (hp : Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h))
    (hs : ∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) : 10^249 < holes.card := by
  apply chamber_count_of_threshold m _ _ holes b h hp hs
  apply le_trans _ hm
  rw [threshold, Nat.choose_two_right]
  norm_num

end RectangleChamberGrowth
