import RectangleChamber
import Mathlib.NumberTheory.SumPrimeReciprocals

/-! Unbounded chamber complexity from divergence of prime reciprocals. -/

namespace RectangleChamberGrowth

open RectangleGapCount Finset
open scoped BigOperators

private noncomputable def primeSum (n : ℕ) : ℝ :=
  ∑ p ∈ n.primesBelow, (1 / p : ℝ)

private theorem primes_subset {a b : ℕ} (h : a ≤ b) : a.primesBelow ⊆ b.primesBelow := by
  intro p hp
  obtain ⟨hpa,hp'⟩ := Nat.mem_primesBelow.mp hp
  exact Nat.mem_primesBelow.mpr ⟨lt_of_lt_of_le hpa h,hp'⟩

private theorem diff_sum {a b : ℕ} (h : a ≤ b) :
    ∑ p ∈ b.primesBelow \ a.primesBelow, (1 / p : ℝ) = primeSum b - primeSum a := by
  exact eq_sub_of_add_eq (Finset.sum_sdiff (f := fun p : ℕ => (1 / p : ℝ)) (primes_subset h))

/-- A single doubling step under a bound on its strict upper-half prime count. -/
private theorem dyadic_step (a C : ℕ) (ha : 2 ≤ a)
    (hc : (largeOddPrimes (2*a)).card ≤ C) :
    primeSum (2*a) - primeSum a ≤ ((C : ℝ)+1)/a := by
  let d := (2*a).primesBelow \ a.primesBelow
  have low {p} (hp : p ∈ d) : a ≤ p := by
    obtain ⟨hbig,hsmall⟩ := Finset.mem_sdiff.mp hp
    have hprime := Nat.prime_of_mem_primesBelow hbig
    exact le_of_not_gt (fun hlt => hsmall (Nat.mem_primesBelow.mpr ⟨hlt,hprime⟩))
  have hs : d ⊆ insert a (largeOddPrimes (2*a)) := by
    intro p hp
    obtain ⟨hbig,_⟩ := Finset.mem_sdiff.mp hp
    obtain ⟨hlt,hprime⟩ := Nat.mem_primesBelow.mp hbig
    by_cases he : p = a
    · exact Finset.mem_insert.mpr (Or.inl he)
    · have hap := low hp
      exact Finset.mem_insert.mpr (Or.inr (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr hlt,hprime,by omega,by omega⟩))
  have hcard : d.card ≤ C+1 :=
    (Finset.card_le_card hs).trans ((Finset.card_insert_le ..).trans (by omega))
  have apos : (0:ℝ) < a := by exact_mod_cast (by omega : 0 < a)
  rw [← diff_sum (by omega : a ≤ 2*a)]
  change ∑ p ∈ d, (1 / p : ℝ) ≤ _
  calc
    _ ≤ ∑ _p ∈ d, (1 / a : ℝ) := by
      apply Finset.sum_le_sum
      intro p hp
      exact one_div_le_one_div_of_le apos (by exact_mod_cast low hp)
    _ = (d.card : ℝ) / a := by simp [div_eq_mul_inv]
    _ ≤ _ := by
      apply div_le_div_of_nonneg_right _ apos.le
      exact_mod_cast hcard

/-- Beyond any prescribed cutoff, some dyadic prime window has more than C members. -/
theorem many_large_primes (M C : ℕ) : ∃ m ≥ M, C < (largeOddPrimes m).card := by
  by_contra! hc
  let k := M + 4*(C+1) + 3
  have hk : 2 ≤ k := by dsimp [k]; omega
  have hMk : M ≤ k := by dsimp [k]; omega
  have hbig : (4:ℝ)*((C:ℝ)+1) < k := by
    exact_mod_cast (show 4*(C+1) < k by dsimp [k]; omega)
  have hbase (t : ℕ) : k ≤ 2^t*k := Nat.le_mul_of_pos_left _ (by positivity)
  have bound (t : ℕ) :
      primeSum (2^t*k) + (2*((C:ℝ)+1))/(2^t*k) ≤ primeSum k + (2*((C:ℝ)+1))/k := by
    induction t with
    | zero => simp
    | succ t ih =>
      let a := 2^t*k
      have hka : k ≤ a := hbase t
      have hstep := dyadic_step a C (hk.trans hka) (hc _ (by omega))
      have ht : 2^(t+1)*k = 2*a := by dsimp [a]; ring
      have hs : (2:ℝ)^(t+1)*k = 2*(a:ℝ) := by exact_mod_cast ht
      rw [ht,hs]
      have he : 2*((C:ℝ)+1)/(2*(a:ℝ)) = ((C:ℝ)+1)/a := by ring
      have he' : 2*((C:ℝ)+1)/(a:ℝ) = ((C:ℝ)+1)/a + ((C:ℝ)+1)/a := by ring
      have hcast : ((a:ℕ):ℝ) = (2:ℝ)^t*k := by dsimp [a]; push_cast; rfl
      rw [← hcast] at ih
      rw [he'] at ih
      rw [he]
      change primeSum a + _ ≤ _ at ih
      linarith
  let b := (4 ^ (k.primesBelow.card + 1)).succ
  have hkb : k ≤ 2^b*k := hbase b
  have hbb : b ≤ 2^b*k := by
    calc
      b ≤ 2^b := Nat.le_of_lt (Nat.lt_two_pow_self)
      _ ≤ _ := Nat.le_mul_of_pos_right _ (by omega)
  have lower := one_half_le_sum_primes_ge_one_div k
  have contain : b.primesBelow \ k.primesBelow ⊆ (2^b*k).primesBelow \ k.primesBelow := by
    exact Finset.sdiff_subset_sdiff (primes_subset hbb) (by rfl)
  have hhalf : 1/2 ≤ primeSum (2^b*k) - primeSum k := by
    rw [← diff_sum hkb]
    exact lower.trans (Finset.sum_le_sum_of_subset_of_nonneg contain (by intros; positivity))
  have nonneg : 0 ≤ (2*((C:ℝ)+1))/((2:ℝ)^b*k) := by positivity
  have lim : 2*((C:ℝ)+1)/(k:ℝ) < 1/2 := by
    rw [div_lt_iff₀ (show (0:ℝ)<k by exact_mod_cast (by omega : 0 < k))]
    linarith
  linarith [bound b]

open RectangleChamber

/-- For any starting cutoff and any chamber budget, a later prefix forces
more chambers in every exact axis-parallel rectangular dissection. -/
theorem no_uniform_chamber_bound (M K : ℕ) :
    ∃ m ≥ M, ∀ {κ : Type*} (holes : Finset κ) (b : ℕ → Box) (h : κ → Box),
      Partitions ((Finset.Ico 1 m).disjSum holes) (Sum.elim b h) →
      (∀ i ∈ Finset.Ico 1 m, HarmonicSides (b i) i) → K < holes.card := by
  obtain ⟨m,hm,hlarge⟩ := many_large_primes M (2*(2*K).choose 2)
  refine ⟨m,hm,?_⟩
  intro κ holes b h hp hs
  have hbound := chamber_bound m holes b h hp hs
  by_contra! hK
  have hmon := Nat.choose_le_choose 2 (Nat.mul_le_mul_left 2 hK)
  omega

end RectangleChamberGrowth
