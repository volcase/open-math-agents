import Mathlib.Data.Nat.Prime.Int
import Mathlib.Tactic

/-!
The arithmetic of a generic cross-section of a finite harmonic rectangle tiling.
The list entries are the denominators of the tile sides cut by the line.
-/

namespace RectangleSlice

/-- A rational number with a representation whose denominator is prime to `p`. -/
def Regular (p : ℕ) (x : ℚ) : Prop :=
  ∃ (a : ℤ) (b : ℕ), ¬ p ∣ b ∧ x = (a : ℚ) / b

theorem regular_int {p : ℕ} (hp : p.Prime) (a : ℤ) : Regular p a :=
  ⟨a, 1, hp.not_dvd_one, by simp⟩

theorem regular_add {p : ℕ} (hp : p.Prime) {x y : ℚ}
    (hx : Regular p x) (hy : Regular p y) : Regular p (x + y) := by
  obtain ⟨a,b,hb,rfl⟩ := hx
  obtain ⟨c,d,hd,rfl⟩ := hy
  have hb' : b ≠ 0 := fun h => hb (h ▸ dvd_zero p)
  have hd' : d ≠ 0 := fun h => hd (h ▸ dvd_zero p)
  refine ⟨a * d + c * b, b * d, fun h => (hp.dvd_mul.mp h).elim hb hd, ?_⟩
  push_cast
  field_simp

theorem regular_sub {p : ℕ} (hp : p.Prime) {x y : ℚ}
    (hx : Regular p x) (hy : Regular p y) : Regular p (x - y) := by
  obtain ⟨c,d,hd,rfl⟩ := hy
  rw [sub_eq_add_neg]
  exact regular_add hp hx ⟨-c, d, hd, by simp [neg_div]⟩

/-- Removing the `1/p` contributions from a slice leaves a regular rational. -/
theorem remove_exceptional {p : ℕ} (hp : p.Prime) (ds : List ℕ)
    (h : ∀ d ∈ ds, d = p ∨ ¬ p ∣ d) :
    Regular p ((ds.map (fun d => (1 : ℚ) / d)).sum - (ds.count p : ℚ) / p) := by
  induction ds with
  | nil => simpa using regular_int hp 0
  | cons d ds ih =>
    have ht := ih (fun k hk => h k (List.mem_cons_of_mem _ hk))
    rcases h d (List.mem_cons_self ..) with rfl | hd
    · simpa [List.count_cons_self, add_div, add_sub_add_comm, add_comm, sub_eq_add_neg,
        add_left_comm, add_assoc] using ht
    · have hne : d ≠ p := fun he => hd (he ▸ dvd_refl p)
      have hreg : Regular p (1 / (d : ℚ)) := ⟨1, d, hd, by simp⟩
      simpa [List.count_cons_of_ne hne, add_sub_assoc] using regular_add hp hreg ht

theorem dvd_of_regular_div {p : ℕ} (hp : p.Prime) (z : ℤ)
    (h : Regular p ((z : ℚ) / p)) : (p : ℤ) ∣ z := by
  obtain ⟨a,b,hb,he⟩ := h
  have hb' : b ≠ 0 := fun h => hb (h ▸ dvd_zero p)
  have he' := (div_eq_div_iff (Nat.cast_ne_zero.mpr hp.ne_zero)
    (Nat.cast_ne_zero.mpr hb')).mp he
  have he'' : z * (b : ℤ) = a * (p : ℤ) := by exact_mod_cast he'
  have hmul : (p : ℤ) ∣ z * (b : ℤ) := he'' ▸ dvd_mul_left _ _
  exact ((Nat.prime_iff_prime_int.mp hp).dvd_mul.mp hmul).resolve_right
    (fun h => hb (Int.natCast_dvd_natCast.mp h))

/-- When the regular part of the difference of two slices accounts for their
whole difference, the multiplicity of the exceptional width cannot jump. -/
theorem equal_counts {p : ℕ} (hp : p.Prime) (xs ys : List ℕ)
    (hx : ∀ d ∈ xs, d = p ∨ ¬ p ∣ d) (hy : ∀ d ∈ ys, d = p ∨ ¬ p ∣ d)
    (hxs : xs.count p < p) (hys : ys.count p < p)
    (hs : Regular p ((xs.map (fun d => (1 : ℚ) / d)).sum -
                     (ys.map (fun d => (1 : ℚ) / d)).sum)) :
    xs.count p = ys.count p := by
  have h := regular_sub hp hs
    (regular_sub hp (remove_exceptional hp xs hx) (remove_exceptional hp ys hy))
  have hreg : Regular p ((((xs.count p : ℤ) - (ys.count p : ℤ) : ℤ) : ℚ) / p) := by
    convert h using 1
    push_cast
    ring
  have hd := dvd_of_regular_div hp _ hreg
  have habs : |(xs.count p : ℤ) - (ys.count p : ℤ)| < (p : ℤ) := by
    rw [abs_lt]
    omega
  have he := Int.eq_zero_of_abs_lt_dvd hd habs
  omega

/-- Net change of an interval's indicator across a coordinate, evaluated just
below and just above that coordinate. -/
noncomputable def jump (a b t : ℝ) : ℤ :=
  (if t = a then 1 else 0) - (if t = b then 1 else 0)

/-- A length occurring between two coordinates in the indicated set. -/
def HasGap (levels : Set ℝ) (length : ℝ) : Prop :=
  ∃ x ∈ levels, ∃ y ∈ levels, x < y ∧ y - x = length

theorem one_interval_gap {levels : Set ℝ} {a b : ℝ} (hab : a < b)
    (loc : ∀ t, jump a b t ≠ 0 → t ∈ levels) : HasGap levels (b - a) := by
  refine ⟨a, loc a ?_, b, loc b ?_, hab, rfl⟩ <;> simp [jump, hab.ne, hab.ne']

/-- If a second interval masks an endpoint of the first, the two intervals
touch there. The endpoints of their union then give the sum of the lengths. -/
theorem two_interval_gap {levels : Set ℝ} {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (loc : ∀ t, jump a b t + jump c d t ≠ 0 → t ∈ levels) :
    HasGap levels (b - a) ∨ HasGap levels ((b - a) + (d - c)) := by
  by_cases hbc : b = c
  · subst c
    right
    refine ⟨a, loc a ?_, d, loc d ?_, lt_trans hab hcd, by ring⟩ <;>
      simp [jump, hab.ne, hcd.ne', (lt_trans hab hcd).ne,
        (lt_trans hab hcd).ne']
  by_cases hda : d = a
  · subst d
    right
    refine ⟨c, loc c ?_, b, loc b ?_, lt_trans hcd hab, by ring⟩ <;>
      simp [jump, hab.ne', hcd.ne, (lt_trans hcd hab).ne,
        (lt_trans hcd hab).ne']
  left
  refine ⟨a, loc a ?_, b, loc b ?_, hab, rfl⟩
  · simp [jump, hab.ne, Ne.symm hda]
    split <;> decide
  · simp [jump, hab.ne', hbc]
    split <;> decide

/-- Each interval has a signed crossing number between -1 and 1. -/
theorem jump_bounds (a b t : ℝ) : -1 ≤ jump a b t ∧ jump a b t ≤ 1 := by
  unfold jump
  split_ifs <;> decide

theorem regular_sum {ι : Type*} (s : Finset ι) {p : ℕ} (hp : p.Prime) (f : ι → ℚ)
    (hf : ∀ i ∈ s, Regular p (f i)) : Regular p (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using regular_int hp 0
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact regular_add hp (hf _ (Finset.mem_insert_self ..))
      (ih (fun i hi => hf i (Finset.mem_insert_of_mem hi)))

/-- Outside the endpoints of the holes, the net signed count of exceptional
sides is zero. Ordinary tiles have a side of the form `1 / den i` on that
axis. The holes may have arbitrary real widths. -/
theorem jump_localization {ι κ : Type*} {p : ℕ} (hp : p.Prime)
    (tiles : Finset ι) (holes : Finset κ) (den : ι → ℕ)
    (lo hi : ι → ℝ) (hlo hhi width : κ → ℝ)
    (z : ℝ → ℤ) (hz : ∀ t, |z t| < p)
    (hden : ∀ i ∈ tiles, ¬ p ∣ den i)
    (balance : ∀ t : ℝ,
      (z t : ℝ) / p + (∑ i ∈ tiles, (jump (lo i) (hi i) t : ℝ) / den i) +
        (∑ i ∈ holes, (jump (hlo i) (hhi i) t : ℝ) * width i) = jump 0 1 t)
    (t : ℝ) (hn : z t ≠ 0) : ∃ j ∈ holes, t = hlo j ∨ t = hhi j := by
  classical
  by_contra! h
  have gone (j) (hj : j ∈ holes) : jump (hlo j) (hhi j) t = 0 := by
    obtain ⟨h₁,h₂⟩ := h j hj
    simp [jump, h₁, h₂]
  have zeros : (∑ i ∈ holes, (jump (hlo i) (hhi i) t : ℝ) * width i) = 0 := by
    exact Finset.sum_eq_zero (fun i hi => by simp [gone i hi])
  have eqR := balance t
  rw [zeros, add_zero] at eqR
  have eqQ : (z t : ℚ) / p + (∑ i ∈ tiles, (jump (lo i) (hi i) t : ℚ) / den i)
      = (jump 0 1 t : ℚ) := by exact_mod_cast eqR
  have hs := regular_sum tiles hp (fun i => (jump (lo i) (hi i) t : ℚ) / den i)
    (fun i hi => ⟨_, _, hden i hi, rfl⟩)
  have hreg : Regular p ((z t : ℚ) / p) := by
    rw [eq_sub_of_add_eq eqQ]
    exact regular_sub hp (regular_int hp _) hs
  exact hn (Int.eq_zero_of_abs_lt_dvd (dvd_of_regular_div hp _ hreg) (hz t))

end RectangleSlice
