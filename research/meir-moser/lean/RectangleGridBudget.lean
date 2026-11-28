import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.Tactic

/-! A sufficient grid size for the area test on a finite Meir–Moser prefix. -/

namespace RectangleGridBudget

/-- Number of grid intervals needed for a side of length `1 / k` in a unit
square whose sides have been divided into `D` intervals. -/
def cells (D k : ℕ) : ℕ := ⌈(D : ℚ) / k⌉₊

private lemma expanded_sum (d : ℚ) (N : ℕ) :
    ∑ i ∈ Finset.range N, (d / (i + 1) + 1) * (d / (i + 2) + 1) =
      d ^ 2 * (1 - 1 / (N + 1)) +
      d * (2 * harmonic (N + 1) - 1 - 1 / (N + 1)) + N := by
  induction N with
  | zero => norm_num
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, harmonic_succ (n + 1)]
    push_cast
    have h₁ : (n : ℚ) + 1 ≠ 0 := by positivity
    have h₂ : (n : ℚ) + 2 ≠ 0 := by positivity
    have hs : (n : ℚ) + 1 + 1 = n + 2 := by ring
    rw [hs]
    field_simp
    ring

private lemma one_le_harmonic_succ (N : ℕ) : 1 ≤ harmonic (N + 1) := by
  induction N with
  | zero => norm_num
  | succ n ih =>
    rw [harmonic_succ (n + 1)]
    exact le_add_of_le_of_nonneg ih (by positivity)

/-- If `D ≥ 2 (N+1) H_(N+1)`, the first `N` outward-rounded rectangles pass
the grid's total-area test. The conclusion counts cells without choosing a layout. -/
theorem rounded_prefix_area_le (N D : ℕ)
    (hgrid : 2 * ((N : ℚ) + 1) * harmonic (N + 1) ≤ D) :
    ∑ i ∈ Finset.range N, cells D (i + 1) * cells D (i + 2) ≤ D ^ 2 := by
  have hsize : (N : ℚ) ≤ D := by
    have h := mul_le_mul_of_nonneg_left (one_le_harmonic_succ N)
      (by positivity : 0 ≤ 2 * ((N : ℚ) + 1))
    linarith
  have hratio : 2 * harmonic (N + 1) ≤ (D : ℚ) / (N + 1) := by
    apply (le_div_iff₀ (by positivity)).2
    linarith only [hgrid]
  have hcost := mul_le_mul_of_nonneg_left hratio (Nat.cast_nonneg (α := ℚ) D)
  have hterm : 0 ≤ (D : ℚ) * (1 / (N + 1)) := by positivity
  have hrounded (k : ℕ) : (cells D k : ℚ) ≤ (D : ℚ) / k + 1 :=
    (Nat.ceil_lt_add_one (by positivity)).le
  have hsum :
      (∑ i ∈ Finset.range N, (cells D (i + 1) : ℚ) * cells D (i + 2)) ≤
        ∑ i ∈ Finset.range N, ((D : ℚ) / (i + 1) + 1) * (D / (i + 2) + 1) := by
    apply Finset.sum_le_sum
    intro i _
    apply mul_le_mul
    · simpa using hrounded (i + 1)
    · simpa using hrounded (i + 2)
    · positivity
    · positivity
  rw [expanded_sum] at hsum
  have hresult : (∑ i ∈ Finset.range N, (cells D (i + 1) : ℚ) * cells D (i + 2)) ≤
      (D : ℚ) ^ 2 := by
    simp only [div_eq_mul_inv] at hsum hcost hterm
    nlinarith only [hsum, hcost, hterm, hsize]
  exact_mod_cast hresult

end RectangleGridBudget
