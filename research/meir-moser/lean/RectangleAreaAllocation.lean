import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic

/-! Assigning a decreasing-area tail to a finite family of chambers, each
with its own first eligible index. Geometric nonoverlap inside a chamber
requires a separate argument. -/

namespace RectangleAreaAllocation

open Filter Topology
open scoped BigOperators

/-- Exact area allocation with eligibility dates. If open chambers in total
have room for more than one next piece per chamber, one of them can receive
that piece. The capacity limit at infinity gives exact equality in every
chamber. Indices here count from the start of the chosen tail. -/
theorem allocate {ι : Type*} [Fintype ι] [DecidableEq ι]
    (release : ι → ℕ) (capacity : ι → ℝ) (piece rest : ℕ → ℝ)
    (hcap : ∀ i, 0 ≤ capacity i) (hpiece : ∀ n, 0 ≤ piece n)
    (hstart : ∑ i, capacity i = rest 0)
    (hstep : ∀ n, rest (n+1) = rest n - piece n)
    (hzero : Tendsto rest atTop (𝓝 0))
    (hroom : ∀ n, (∑ i : ι, if release i ≤ n then piece n else capacity i) < rest n) :
    ∃ f : ℕ → ι, (∀ n, release (f n) ≤ n) ∧
      ∀ i, HasSum (fun n => if f n = i then piece n else 0) (capacity i) := by
  classical
  let State := fun n : ℕ => {x : ι → ℝ //
    (∀ i, 0 ≤ x i) ∧ (∀ i, n < release i → x i = capacity i) ∧ ∑ i, x i = rest n}
  have available (n : ℕ) (x : State n) : ∃ i, release i ≤ n ∧ piece n ≤ x.val i := by
    by_contra! fail
    have h : ∑ i, x.val i ≤ ∑ i : ι, if release i ≤ n then piece n else capacity i := by
      apply Finset.sum_le_sum
      intro i _
      split_ifs with hi
      · exact (fail i hi).le
      · exact (x.property.2.1 i (by omega)).le
    linarith [x.property.2.2, hroom n]
  let choose (n : ℕ) (x : State n) := Classical.choose (available n x)
  have chosen (n : ℕ) (x : State n) :
      release (choose n x) ≤ n ∧ piece n ≤ x.val (choose n x) :=
    Classical.choose_spec (available n x)
  let step (n : ℕ) (x : State n) : State (n+1) := by
    refine ⟨fun i => x.val i - (if choose n x = i then piece n else 0), ?_, ?_, ?_⟩
    · intro i
      dsimp only
      split_ifs with he
      · subst i
        exact sub_nonneg.mpr (chosen n x).2
      · simpa using x.property.1 i
    · intro i h
      have hne : choose n x ≠ i := by
        intro he
        have hh := (chosen n x).1
        rw [he] at hh
        omega
      simpa [hne] using x.property.2.1 i (by omega)
    · rw [Finset.sum_sub_distrib, x.property.2.2, hstep n]
      simp
  let states : (n : ℕ) → State n := Nat.rec ⟨capacity, hcap, fun _ _ => rfl, hstart⟩ step
  let f := fun n => choose n (states n)
  refine ⟨f, fun n => (chosen n (states n)).1, ?_⟩
  intro i
  have ledger (n : ℕ) : ∑ k ∈ Finset.range n, (if f k = i then piece k else 0) =
      capacity i - (states n).val i := by
    induction n with
    | zero => simp [states]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      change _ = capacity i - ((states n).val i - (if f n = i then piece n else 0))
      ring
  have bounded (n : ℕ) : (states n).val i ≤ rest n := by
    exact (Finset.single_le_sum (fun j _ => (states n).property.1 j)
      (Finset.mem_univ i)).trans_eq (states n).property.2.2
  have tends : Tendsto (fun n => (states n).val i) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hzero
      (fun n => (states n).property.1 i) bounded
  apply (hasSum_iff_tendsto_nat_of_nonneg (fun n => by
    split_ifs
    · exact hpiece n
    · exact le_rfl) _).2
  simp_rw [ledger]
  simpa using tendsto_const_nhds.sub (a := capacity i) tends

/-- Area partition for the reciprocal rectangles. Release labels are measured
from denominator D, so a chamber released at zero can take the first tile. -/
theorem harmonic {ι : Type*} [Fintype ι] [DecidableEq ι] (D : ℕ) (hD : 0 < D)
    (release : ι → ℕ) (capacity : ι → ℝ) (hcap : ∀ i, 0 ≤ capacity i)
    (hstart : ∑ i, capacity i = 1 / (D : ℝ))
    (hroom : ∀ n : ℕ, (∑ i : ι, if release i ≤ n then
        1 / (((D:ℝ)+n)*((D:ℝ)+n+1)) else capacity i) < 1/((D:ℝ)+n)) :
    ∃ f : ℕ → ι, (∀ n, release (f n) ≤ n) ∧ ∀ i,
      HasSum (fun n : ℕ => if f n = i then 1 / (((D:ℝ)+n)*((D:ℝ)+n+1)) else 0)
        (capacity i) := by
  apply allocate release capacity _ (fun n : ℕ => 1/((D:ℝ)+n)) hcap
  · intro n
    positivity
  · simpa using hstart
  · intro n
    have hd : (0:ℝ) < D := by exact_mod_cast hD
    have hbase : 0 < (D:ℝ)+n := by positivity
    have hnext : 0 < (D:ℝ)+n+1 := by positivity
    rw [Nat.cast_add_one, ← add_assoc]
    field_simp
    ring
  · simpa [Nat.cast_add,add_comm] using
      ((tendsto_add_atTop_iff_nat D).2 (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)))
  · exact hroom

end RectangleAreaAllocation
