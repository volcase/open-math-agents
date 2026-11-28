import RectangleGapCount
import Mathlib.Data.Rat.Floor

/-! Counting ordered denominator obstructions by merging fractional parts. -/

namespace RectangleGapForest

open RectangleGapCount RectangleSlice

private noncomputable def residue (m : ℕ) (x : ℝ) : ℝ := Int.fract (x * m)

private theorem residue_mul (m k : ℕ) (x : ℝ) :
    residue k (residue m x) = residue (m*k) x := by
  apply Int.fract_eq_fract.mpr
  refine ⟨-⌊x * m⌋ * k, ?_⟩
  simp only [residue, Int.fract, Nat.cast_mul, Int.cast_mul, Int.cast_neg, Int.cast_natCast]
  ring

private theorem equal_residue (m : ℕ) (x y : ℝ) :
    residue m y = residue m x ↔ ∃ z : ℤ, (y-x) * m = z := by
  simpa only [residue, sub_mul] using (Int.fract_eq_fract (a := y*m) (b := x*m))

/-- When multiplication makes one previously nonintegral gap integral, the
    number of distinct fractional parts strictly decreases. -/
private theorem drop (s : Finset ℝ) {m n : ℕ} (hmn : m ∣ n) (x y : ℝ)
    (hx : x ∈ s) (hy : y ∈ s) (hn : ∃ z : ℤ, (y-x) * n = z)
    (hm : ¬ ∃ z : ℤ, (y-x) * m = z) :
    (s.image (residue n)).card < (s.image (residue m)).card := by
  classical
  obtain ⟨k, rfl⟩ := hmn
  have images : (s.image (residue m)).image (residue k) = s.image (residue (m*k)) := by
    rw [Finset.image_image]
    simp only [Function.comp_def, residue_mul]
  rw [← images]
  apply lt_of_le_of_ne Finset.card_image_le
  intro he
  have inj := Finset.card_image_iff.mp he
  apply hm
  apply (equal_residue m x y).mp
  apply inj (Finset.mem_image_of_mem _ hy) (Finset.mem_image_of_mem _ hx)
  simpa only [residue_mul] using (equal_residue (m*k) x y).mpr hn

private def a (p : ℕ) : ℚ := 1 / ((p : ℚ) - 1)
private def b (p : ℕ) : ℚ := a p + 1 / ((p : ℚ) + 1)
private def next (m p : ℕ) := m.lcm ((p*p-1)/2)

/-- Each step checks the exact denominators of both possible gap lengths before
    and after the change of scale. -/
private def permitted (m p : ℕ) : Prop :=
  2048 < p ∧ p < 4096 ∧ p.gcd (Nat.factorial 64) = 1 ∧
  (a p * m).den ≠ 1 ∧ (b p * m).den ≠ 1 ∧
  (a p * next m p).den = 1 ∧ (b p * next m p).den = 1

private instance (m p : ℕ) : Decidable (permitted m p) := by
  unfold permitted
  infer_instance

private def test (m : ℕ) : List ℕ → Bool
  | [] => true
  | p :: ps => decide (permitted m p) && test (next m p) ps

private theorem integral_iff (q : ℚ) (m : ℕ) :
    (∃ z : ℤ, (q : ℝ) * m = z) ↔ (q * m).den = 1 := by
  constructor
  · rintro ⟨z, hz⟩
    have hq : q * m = (z : ℚ) := by exact_mod_cast hz
    simp [hq]
  · intro h
    refine ⟨(q * m).num, ?_⟩
    exact_mod_cast ((Rat.den_eq_one_iff _).mp h).symm

private theorem drop_prime {s : Finset ℝ} {m p : ℕ} (h : permitted m p)
    (hw : ∃ d, GapLength p d ∧ HasGap (s : Set ℝ) d) :
    (s.image (residue (next m p))).card < (s.image (residue m)).card := by
  obtain ⟨_, _, _, ha, hb, hna, hnb⟩ := h
  obtain ⟨d, hd, x, hx, y, hy, _, hxy⟩ := hw
  have step (q : ℚ) (eq : y-x = (q : ℝ)) (bad : (q*m).den ≠ 1)
      (good : (q*next m p).den = 1) :
      (s.image (residue (next m p))).card < (s.image (residue m)).card := by
    apply drop s (Nat.dvd_lcm_left ..) x y hx hy <;> rw [eq, integral_iff]
    · exact good
    · exact bad
  rcases hd with hd | hd
  · exact step (a p) (by simpa [a] using hxy.trans hd) ha hna
  · exact step (b p) (by simpa [a, b] using hxy.trans hd) hb hnb

private theorem count_steps (s : Finset ℝ)
    (hw : ∀ p ∈ largeOddPrimes 4096, ∃ d, GapLength p d ∧ HasGap (s : Set ℝ) d)
    (ps : List ℕ) (m : ℕ) (h : test m ps = true) :
    ps.length ≤ (s.image (residue m)).card := by
  induction ps generalizing m with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨hp, ht⟩ : permitted m p ∧ test (next m p) ps = true := by simpa [test] using h
    have ⟨hlo, hhi, hcop, _⟩ := hp
    have prime : p.Prime := by
      by_contra hn
      have hf := (Nat.coprime_factorial_iff (m := p) (n := 64) (by omega)).mp hcop
      have hs := Nat.minFac_sq_le_self (n := p) (by omega) hn
      nlinarith [Nat.pow_le_pow_left (le_of_lt hf) 2]
    have mem : p ∈ largeOddPrimes 4096 := by
      simp only [largeOddPrimes, Finset.mem_filter, Finset.mem_range]
      exact ⟨hhi, prime, by omega, by omega⟩
    exact lt_of_le_of_lt (ih _ ht) (drop_prime hp (hw p mem))

private def selected : List ℕ := [
  2053, 3457, 2687, 2393, 3041, 3001, 2549, 2843, 3191, 3079, 2729,
  2591, 3329, 2789, 2753, 2069, 2969, 2243, 2441, 2131, 3067, 3739,
  3299, 2267, 2141, 3637, 2399, 2179, 2663, 2713, 2287, 2621, 2087,
  2417, 3769, 2609, 2339, 2423, 2897, 2293, 3089, 2111, 2677, 2749,
  3347, 2389, 3581, 3229, 2711, 3491, 2203, 2239, 2383, 3209, 4091,
  3449, 2659, 2657, 2767, 3833, 3929, 3019, 4073, 3343, 2309, 3559,
  3607, 2477, 3847, 3919, 3967, 2837, 2909, 2957, 3533, 3989, 2063,
  2099, 2207, 3889, 2447, 2459, 2579, 2819, 2879, 2903, 2963, 2999,
  3023, 3119, 3167, 3203, 3623, 3779, 3863, 3947, 4007, 4079, 2917,
  3469, 3467, 2411, 3373, 3371, 2503, 2741, 3547, 3593, 2693, 2797,
  2803, 3413, 3517, 3643, 3677, 3733, 3803]

/-- 117 ordered gap witnesses require at least 30 rectangular holes. -/
theorem thirty_le_holes (K : ℕ) (X Y : Finset ℝ)
    (hX : X.card ≤ 2*K) (hY : Y.card ≤ 2*K)
    (hw : ∀ p ∈ largeOddPrimes 4096, ∃ d, GapLength p d ∧
      (HasGap (X : Set ℝ) d ∨ HasGap (Y : Set ℝ) d)) : 30 ≤ K := by
  classical
  have lift (p : ℕ) (hp : p ∈ largeOddPrimes 4096) :
      ∃ d, GapLength p d ∧ HasGap ((X ∪ Y : Finset ℝ) : Set ℝ) d := by
    obtain ⟨d, h, hX | hY⟩ := hw p hp
    · obtain ⟨a, ha, b, hb, rest⟩ := hX
      exact ⟨d, h, a, Finset.mem_union_left _ ha, b, Finset.mem_union_left _ hb, rest⟩
    · obtain ⟨a, ha, b, hb, rest⟩ := hY
      exact ⟨d, h, a, Finset.mem_union_right _ ha, b, Finset.mem_union_right _ hb, rest⟩
  have enough : 117 ≤ (X ∪ Y).card := (count_steps _ lift selected 1 (by decide +kernel)).trans
    Finset.card_image_le
  have bounds := Finset.card_union_le X Y
  omega

theorem same_primes_4097 : largeOddPrimes 4097 = largeOddPrimes 4096 := by
  ext p
  simp only [largeOddPrimes, Finset.mem_filter, Finset.mem_range]
  constructor
  · rintro ⟨hlt, hp, hodd, hhalf⟩
    have hne : p ≠ 4096 := fun h => (by norm_num : ¬ Nat.Prime 4096) (h ▸ hp)
    exact ⟨by omega, hp, hodd, by omega⟩
  · rintro ⟨hlt, hp, hodd, hhalf⟩
    exact ⟨by omega, hp, hodd, by omega⟩

/-- The same count holds directly after placing exactly 4096 rectangles. -/
theorem thirty_le_holes_4097 (K : ℕ) (X Y : Finset ℝ)
    (hX : X.card ≤ 2*K) (hY : Y.card ≤ 2*K)
    (hw : ∀ p ∈ largeOddPrimes 4097, ∃ d, GapLength p d ∧
      (HasGap (X : Set ℝ) d ∨ HasGap (Y : Set ℝ) d)) : 30 ≤ K := by
  rw [same_primes_4097] at hw
  exact thirty_le_holes K X Y hX hY hw

end RectangleGapForest
