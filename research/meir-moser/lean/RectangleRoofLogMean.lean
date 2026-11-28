import Mathlib

/-! A harmonic tile with index `i` can leave a roof of width `1/i` and
height `g i`. We bound the logarithmically weighted mean, over resolutions
`1/n`, of the thin-roof area as a fraction of `1/n`. The estimate does
not require a positive lower bound on roof heights. -/

namespace RectangleRoofLogMean

open Finset

noncomputable def thinArea (g : ℕ → ℝ) (L n : ℕ) : ℝ :=
  ∑ i ∈ Icc 1 L, if (n : ℝ) * g i ≤ 1 then g i / i else 0

private noncomputable def work (T i : ℕ) (h : ℝ) : ℝ :=
  ∑ n ∈ Icc 1 T, if (n : ℝ) * h ≤ 1 then h / i else 0

private theorem work_le_width (T i : ℕ) {h : ℝ} (hh : 0 ≤ h) :
    work T i h ≤ 1/(i:ℝ) := by
  classical
  by_cases hz : h = 0
  · simp [work, hz]
  have hp : 0 < h := lt_of_le_of_ne hh (Ne.symm hz)
  let S : Finset ℕ := (Icc 1 T).filter fun (n : ℕ) => (n:ℝ)*h ≤ 1
  have sub : S ⊆ Icc 1 ⌊1/h⌋₊ := by
    intro n hn
    obtain ⟨hmem, hthin⟩ := mem_filter.mp hn
    exact mem_Icc.mpr ⟨(mem_Icc.mp hmem).1, Nat.le_floor ((le_div_iff₀ hp).2 hthin)⟩
  have num : S.card ≤ ⌊1/h⌋₊ := by simpa using card_le_card sub
  have upper : (S.card : ℝ) ≤ 1/h :=
    (show (S.card:ℝ) ≤ ⌊1/h⌋₊ from by exact_mod_cast num).trans (Nat.floor_le (by positivity))
  have product := (le_div_iff₀ hp).1 upper
  calc
    work T i h = (S.card:ℝ)*h/i := by
      simp [work, S, ← sum_filter, mul_div_assoc]
    _ ≤ 1/(i:ℝ) := by gcongr

private theorem work_le_time (T i : ℕ) {h : ℝ} (hh : 0 ≤ h) :
    work T i h ≤ (T:ℝ)*h/i := by
  calc
    work T i h ≤ ∑ _n ∈ Icc 1 T, h/(i:ℝ) := by
      apply sum_le_sum
      intro n hn
      split_ifs
      · rfl
      · positivity
    _ = _ := by simp [mul_div_assoc]

private theorem late (M j : ℕ) {B h : ℝ} (hm : 0 < M) (hj : M^4 ≤ j)
    (hB : 0 ≤ B) (hh : 0 ≤ h) (hband : ((j:ℝ)+1)^5*h^4 ≤ B^4) :
    work (M^5) (j+1) h ≤
      B*(M:ℝ)^4*(1/(j:ℝ) - 1/((j:ℝ)+1)) := by
  have mpos : 0 < (M:ℝ) := by exact_mod_cast hm
  have jge : (M:ℝ)^4 ≤ j := by exact_mod_cast hj
  have jpos : (0:ℝ) < j := lt_of_lt_of_le (by positivity : (0:ℝ) < (M:ℝ)^4) jge
  have hp : ((M:ℝ)*((j:ℝ)+1)*h)^4 ≤ B^4 := by
    calc
      _ = (M:ℝ)^4 * (((j:ℝ)+1)^4*h^4) := by ring
      _ ≤ ((j:ℝ)+1) * (((j:ℝ)+1)^4*h^4) := by gcongr; linarith
      _ = ((j:ℝ)+1)^5*h^4 := by ring
      _ ≤ _ := hband
  have factor : (M:ℝ)*((j:ℝ)+1)*h ≤ B := by
    by_contra! he
    exact hp.not_gt (pow_lt_pow_left₀ he hB (by decide))
  have hraw := work_le_time (M^5) (j+1) hh
  push_cast at hraw
  apply hraw.trans
  have jone : 0 < (j:ℝ)+1 := by linarith
  field_simp
  have p := mul_le_mul_of_nonneg_left factor (show 0 ≤ (M:ℝ)^4 * j by positivity)
  nlinarith [mul_nonneg (show 0 ≤ (M:ℝ)^4*h by positivity)
    (show 0 ≤ (M:ℝ)*j by positivity)]

/-- For every integer `M≥1`, every finite label cutoff at least `M^4`, and
every family with `0 ≤ g i ≤ B/i^(5/4)`, the sum of thin areas over the
first `M^5` scales is at most `(4/5) log(M^5) + 1 + B`. Equivalently it
sums normalized thin areas with weights `1/n`. Zero heights allow omitted
labels and arbitrary finite subfamilies. -/
theorem log_mean_bound (g : ℕ → ℝ) (M L : ℕ) {B : ℝ} (hm : 0 < M)
    (hML : M^4 ≤ L) (hB : 0 ≤ B) (hg : ∀ i, 0 ≤ g i)
    (hband : ∀ i : ℕ, (i:ℝ)^5*(g i)^4 ≤ B^4) :
    ∑ n ∈ Icc 1 (M^5), thinArea g L n ≤
      (4/5:ℝ)*Real.log ((M:ℝ)^5) + 1 + B := by
  have mpos : 0 < (M:ℝ) := by exact_mod_cast hm
  have kpos : 0 < M^4 := by positivity
  have small : ∑ i ∈ Icc 1 (M^4), work (M^5) i (g i) ≤ 1+Real.log ((M:ℝ)^4) := by
    calc
      _ ≤ ∑ i ∈ Icc 1 (M^4), 1/(i:ℝ) := sum_le_sum fun i _ => work_le_width _ _ (hg i)
      _ = ((harmonic (M^4)):ℝ) := by
        simp [harmonic_eq_sum_Icc, one_div]
      _ ≤ _ := by
        convert! harmonic_le_one_add_log (M^4) using 1
        norm_cast
  have bound : ∑ i ∈ Icc 1 L, work (M^5) i (g i) ≤
      1+Real.log ((M:ℝ)^4) + B*(M:ℝ)^4*(1/(M:ℝ)^4-1/(L:ℝ)) := by
    induction L, hML using Nat.le_induction with
    | base => simpa using small
    | succ j hj ih =>
      have edge := late M j hm hj hB (hg (j+1)) (by simpa using hband (j+1))
      rw [sum_Icc_succ_top (by omega : 1 ≤ j+1)]
      push_cast
      linarith [add_le_add ih edge]
  have ep : 0 ≤ B*(M:ℝ)^4* (1/(L:ℝ)) := by positivity
  have eq : B*(M:ℝ)^4*(1/(M:ℝ)^4)=B := by field_simp
  unfold thinArea
  rw [sum_comm]
  change ∑ i ∈ Icc 1 L, work (M^5) i (g i) ≤ _
  rw [Real.log_pow] at bound ⊢
  linarith

/-- When the harmonic weight beyond a specified starting scale exceeds the
mean budget at level `c`, some individual scale there has thin fraction
strictly below `c`. This conclusion allows isolated bad scales. -/
theorem exists_good_scale (g : ℕ → ℝ) (A M L : ℕ) {B c : ℝ} (hm : 0 < M)
    (hML : M^4 ≤ L) (hA : A ≤ M^5) (hB : 0 ≤ B) (hg : ∀ i, 0 ≤ g i)
    (hband : ∀ i : ℕ, (i:ℝ)^5*(g i)^4 ≤ B^4)
    (hweight : (4/5:ℝ)*Real.log ((M:ℝ)^5) + 1 + B <
      c*((harmonic (M^5):ℝ)-(harmonic A:ℝ))) :
    ∃ n ∈ Icc (A+1) (M^5), (n:ℝ)*thinArea g L n < c := by
  by_contra! bad
  have prefix_lower (j : ℕ) (hAj : A ≤ j) (hj : j ≤ M^5) :
      c*((harmonic j:ℝ)-(harmonic A:ℝ)) ≤ ∑ n ∈ Icc 1 j, thinArea g L n := by
    induction j, hAj using Nat.le_induction with
    | base =>
      simp only [sub_self, mul_zero]
      apply sum_nonneg
      intro n hn
      apply sum_nonneg
      intro i hi
      have hn := hg i
      split_ifs <;> positivity
    | succ j hAj ih =>
      have edge := bad (j+1) (mem_Icc.mpr ⟨by omega, hj⟩)
      have jp : 0 < (j:ℝ)+1 := by positivity
      have step : c/((j:ℝ)+1) ≤ thinArea g L (j+1) := by
        apply (div_le_iff₀ jp).2
        simpa [mul_comm] using edge
      rw [sum_Icc_succ_top (by omega : 1 ≤ j+1), harmonic_succ]
      push_cast
      have prev := ih (by omega)
      linarith [show c*((j:ℝ)+1)⁻¹ = c/((j:ℝ)+1) by ring]
  exact (log_mean_bound g M L hm hML hB hg hband).not_gt
    (hweight.trans_le (prefix_lower _ hA le_rfl))

end RectangleRoofLogMean
