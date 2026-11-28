import RectangleRowBalance
import RectangleSlice
import Mathlib.NumberTheory.Bertrand
import Mathlib.Tactic

/-! The area-preserving grouping of a scaled square tail sends indices
  m*j,...,m*(j+1)-1 to original tile j. Its first block cannot tile the
  first original tile. The main theorem below handles integral dilations,
  including arbitrary translations and quarter-turns of the block members. -/

namespace RectangleTailDilation

open scoped BigOperators
open RectangleRowBalance

def den (rev : ℕ → Bool) (i : ℕ) := if rev i then i+1 else i

/-- Coordinates after scaling a proposed 1/X by 1/Y tiled rectangle to
the unit square. Actual horizontal and vertical lengths are 1/den. -/
structure Tiling (s : Finset ℕ) (X Y : ℕ) where
  rev : ℕ → Bool
  l : ℕ → ℝ
  r : ℕ → ℝ
  b : ℕ → ℝ
  t : ℕ → ℝ
  wd : ∀ i ∈ s, r i-l i = (X:ℝ)/den rev i
  ht : ∀ i ∈ s, t i-b i = (Y:ℝ)/den (fun i => !(rev i)) i
  xb : ∀ i ∈ s, 0 ≤ l i ∧ l i < r i ∧ r i ≤ 1
  yb : ∀ i ∈ s, 0 ≤ b i ∧ b i < t i ∧ t i ≤ 1
  cover : PartitionsUnitSquare s l r b t

def Tiling.flip {s X Y} (p : Tiling s X Y) : Tiling s Y X where
  rev i := !(p.rev i)
  l := p.b
  r := p.t
  b := p.l
  t := p.r
  wd := p.ht
  ht i hi := by simpa using p.wd i hi
  xb := p.yb
  yb := p.xb
  cover x y := by
    simpa only [and_comm, and_left_comm, and_assoc] using p.cover y x

/-- A horizontal slice of a rational-sided box cannot contain the exceptional
length 1/p when this is the sole multiple of p among the candidates. -/
private theorem impossible_slice {p X : ℕ} (hp : p.Prime) (hp2 : 2 < p)
    (hX : 0 < X) (hXp : X < p) (s : Finset ℕ) (rev : ℕ → Bool)
    (hrange : ∀ i ∈ s, 0 < i ∧ i+1 < 2*p)
    (hone : ∃ i ∈ s, den rev i = p)
    (hsum : ∑ i ∈ s, (1:ℚ)/den rev i = 1/(X:ℚ)) : False := by
  classical
  let e := s.filter (fun i => den rev i = p)
  have ed : e ⊆ {p-1,p} := by
    intro i hi
    have he := (Finset.mem_filter.mp hi).2
    simp only [Finset.mem_insert, Finset.mem_singleton]
    unfold den at he
    split at he <;> omega
  have es : e.card ≤ 2 := (Finset.card_le_card ed).trans (Finset.card_insert_le ..)
  have ep : 0 < e.card := by
    obtain ⟨i,hi,he⟩ := hone
    exact Finset.card_pos.mpr ⟨i, Finset.mem_filter.mpr ⟨hi,he⟩⟩
  have heq : ∑ i ∈ e, (1:ℚ)/den rev i = (e.card:ℚ)/p := by
    calc
      _ = ∑ _i ∈ e, (1:ℚ)/p := Finset.sum_congr rfl
        (fun i hi => by rw [(Finset.mem_filter.mp hi).2])
      _ = _ := by simp [div_eq_mul_inv]
  have hr : RectangleSlice.Regular p (∑ i ∈ s \ e, (1:ℚ)/den rev i) := by
    apply RectangleSlice.regular_sum _ hp
    intro i hi
    obtain ⟨hs, hn⟩ := Finset.mem_sdiff.mp hi
    have he : den rev i ≠ p := fun h => hn (Finset.mem_filter.mpr ⟨hs,h⟩)
    have hi' := hrange i hs
    have hv : 0 < den rev i ∧ den rev i < 2*p := by
      unfold den
      split <;> omega
    have hd : ¬ p ∣ den rev i := by
      rintro ⟨k,hk⟩
      have hbig : k ≤ 1 := by
        by_contra! h
        have := Nat.mul_le_mul_left p (show 2 ≤ k by omega)
        omega
      interval_cases k <;> simp_all
    exact ⟨1, _, hd, by simp⟩
  have tot : RectangleSlice.Regular p ((e.card:ℚ)/p) := by
    have hreg : RectangleSlice.Regular p (1/(X:ℚ)) :=
      ⟨1, X, Nat.not_dvd_of_pos_of_lt hX hXp, by simp⟩
    have splitSum := Finset.sum_sdiff (Finset.filter_subset (fun i => den rev i = p) s)
      (f := fun i => (1:ℚ)/den rev i)
    change _ + ∑ i ∈ e, (1:ℚ)/den rev i = _ at splitSum
    rw [heq, hsum] at splitSum
    have := RectangleSlice.regular_sub hp hreg hr
    convert this using 1
    linarith
  have hd := RectangleSlice.dvd_of_regular_div hp (e.card : ℤ) (by simpa using tot)
  exact Nat.not_dvd_of_pos_of_lt ep (by omega : e.card < p) (Int.natCast_dvd_natCast.mp hd)

private theorem row_sum {s : Finset ℕ} {X Y : ℕ} (q : Tiling s X Y)
    (hX : 0 < X) {y : ℝ} (hy : 0 ≤ y ∧ y < 1) :
    ∑ i ∈ s.filter (fun i => q.b i ≤ y ∧ y < q.t i), (1:ℚ)/den q.rev i = 1/(X:ℚ) := by
  classical
  let a := s.filter (fun i => q.b i ≤ y ∧ y < q.t i)
  have eqR := row_width q.cover (fun i hi => (q.xb i hi).2.1.le) y
  rw [if_pos hy, ← Finset.sum_filter] at eqR
  have eq' : ∑ i ∈ a, (X:ℝ)/den q.rev i = 1 := by
    convert eqR using 1
    exact Finset.sum_congr rfl (fun i hi => (q.wd i (Finset.mem_filter.mp hi).1).symm)
  have eqQ : ∑ i ∈ a, (X:ℚ)/den q.rev i = 1 := by
    apply Rat.cast_injective (α := ℝ)
    push_cast
    exact eq'
  apply (eq_div_iff (by exact_mod_cast hX.ne' : (X:ℚ) ≠ 0)).2
  rw [Finset.sum_mul]
  convert eqQ using 1
  apply Finset.sum_congr rfl
  intro i hi
  ring

private theorem bad_orientation {s : Finset ℕ} {X Y p : ℕ} (q : Tiling s X Y)
    (hp : p.Prime) (hp2 : 2 < p) (hX : 0 < X) (hXp : X < p)
    (hrange : ∀ i ∈ s, 0 < i ∧ i+1 < 2*p) (hmem : p ∈ s)
    (hrev : q.rev p = false) : False := by
  classical
  let a := s.filter (fun i => q.b i ≤ q.b p ∧ q.b p < q.t i)
  have hyp := q.yb p hmem
  have hy := And.intro hyp.1 (hyp.2.1.trans_le hyp.2.2)
  apply impossible_slice hp hp2 hX hXp a q.rev
    (fun i hi => hrange i (Finset.mem_filter.mp hi).1)
  · exact ⟨p,Finset.mem_filter.mpr ⟨hmem,le_rfl,hyp.2.1⟩,by simp [den,hrev]⟩
  · exact row_sum q hX hy

/-- For every k≥2 the k² consecutive rectangles with indices k² through
2k²−1 cannot tile the 1/k by 1/(2k) preimage of the first original tile. -/
theorem no_first_block (k : ℕ) (hk : 2 ≤ k) :
    IsEmpty (Tiling (Finset.Ico (k^2) (2*k^2)) k (2*k)) := by
  obtain ⟨p,hpr,hp₁,hp₂⟩ := Nat.exists_prime_lt_and_le_two_mul (n := k^2) (by positivity)
  have hsq : 2*k ≤ k^2 := by nlinarith [Nat.mul_le_mul_left k hk]
  have hp' : p < 2*k^2 := by
    by_contra! h
    have he : p = 2*k^2 := by omega
    rw [he] at hpr
    have hd : 2 ∣ 2*k^2 := dvd_mul_right _ _
    rcases (Nat.dvd_prime hpr).mp hd with h | h <;> omega
  have mem : p ∈ Finset.Ico (k^2) (2*k^2) := Finset.mem_Ico.mpr ⟨hp₁.le,hp'⟩
  have range : ∀ i ∈ Finset.Ico (k^2) (2*k^2), 0 < i ∧ i+1 < 2*p := by
    intro i hi
    obtain ⟨hl,hu⟩ := Finset.mem_Ico.mp hi
    omega
  refine ⟨fun q => ?_⟩
  cases h : q.rev p with
  | false => exact bad_orientation q hpr (by omega) (by omega) (by omega) range mem h
  | true =>
    exact bad_orientation q.flip hpr (by omega) (by omega) (by omega) range mem
        (by simp [Tiling.flip,h])

private theorem regular_nat_mul {p : ℕ} (hp : p.Prime) {x : ℚ}
    (hx : RectangleSlice.Regular p x) (k : ℕ) : RectangleSlice.Regular p ((k:ℚ)*x) := by
  induction k with
  | zero => simpa using RectangleSlice.regular_int hp 0
  | succ k ih => simpa [Nat.cast_add_one,add_mul] using RectangleSlice.regular_add hp ih hx

/-- Even for arbitrarily scrambled groups, when a row has at most C pieces,
the 1/p side forces a side of width 1/(ap) with a>L at every transverse
level. Here p can be any prime larger than C L!. -/
theorem forced_far_multiple {ι : Type*} [DecidableEq ι]
    {p C L : ℕ} (hp : p.Prime) (hlarge : C*L.factorial < p)
    (s : Finset ι) (d : ι → ℕ) (hcard : s.card ≤ C)
    (hpos : ∀ i ∈ s, 0 < d i) (hone : ∃ i ∈ s, d i = p)
    (hreg : RectangleSlice.Regular p (∑ i ∈ s, (1:ℚ)/d i)) :
    ∃ i ∈ s, p ∣ d i ∧ p*L < d i := by
  classical
  by_contra! hbound
  let e := s.filter (fun i => p ∣ d i)
  have hcoef (i) (hi : i ∈ e) :
      ∃ c : ℕ, 0 < c ∧ c ≤ L.factorial ∧ (c:ℚ)/p = (L.factorial:ℚ)/d i := by
    obtain ⟨hs, a, ha⟩ := Finset.mem_filter.mp hi
    have da : p ∣ d i := ⟨a,ha⟩
    have hap : 0 < a := by
      have hdi := hpos i hs
      by_contra! h
      simp_all
    have hal : a ≤ L := Nat.le_of_mul_le_mul_left (ha ▸ hbound i hs da) hp.pos
    obtain ⟨c,hc⟩ := Nat.dvd_factorial hap hal
    have hcp : 0 < c := by
      by_contra! h
      have hn := Nat.factorial_pos L
      simp_all
    have hcL : c ≤ L.factorial := by
      calc c = 1*c := by simp
           _ ≤ a*c := Nat.mul_le_mul_right c hap
           _ = _ := hc.symm
    refine ⟨c,hcp,hcL,?_⟩
    rw [ha,hc]
    push_cast
    field_simp [hp.ne_zero, hap.ne']
  let c (i : ι) := if hi : i ∈ e then Classical.choose (hcoef i hi) else 0
  have spec (i) (hi : i ∈ e) :
      0 < c i ∧ c i ≤ L.factorial ∧ ((c i):ℚ)/p = (L.factorial:ℚ)/d i := by
    simpa [c,hi] using Classical.choose_spec (hcoef i hi)
  let z := ∑ i ∈ e, c i
  obtain ⟨j,hj,hj'⟩ := hone
  have je : j ∈ e := Finset.mem_filter.mpr ⟨hj,hj' ▸ dvd_refl p⟩
  have zpos : 0 < z := (spec j je).1.trans_le
    (Finset.single_le_sum (f := c) (fun i _ => Nat.zero_le _) je)
  have zlt : z < p := by
    calc
      z ≤ ∑ _i ∈ e, L.factorial := Finset.sum_le_sum (fun i hi => (spec i hi).2.1)
      _ = e.card * L.factorial := by simp
      _ ≤ C*L.factorial := Nat.mul_le_mul_right _ ((Finset.card_le_card
        (Finset.filter_subset _ _)).trans hcard)
      _ < p := hlarge
  have others := RectangleSlice.regular_sum (s \ e) hp (fun i => (1:ℚ)/d i) (by
    intro i hi
    obtain ⟨hs,he⟩ := Finset.mem_sdiff.mp hi
    exact ⟨1,d i,fun h => he (Finset.mem_filter.mpr ⟨hs,h⟩),by simp⟩)
  have rs : RectangleSlice.Regular p (∑ i ∈ e, (1:ℚ)/d i) := by
    have h := Finset.sum_sdiff (Finset.filter_subset (fun i => p ∣ d i) s)
      (f := fun i => (1:ℚ)/d i)
    change (∑ i ∈ s \ e, _) + (∑ i ∈ e, _) = _ at h
    convert RectangleSlice.regular_sub hp hreg others using 1
    linarith
  have eqval : ((z:ℕ):ℚ)/p = (L.factorial:ℚ) * ∑ i ∈ e, (1:ℚ)/d i := by
    simp only [z,Nat.cast_sum,Finset.sum_div,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [(spec i hi).2.2]
    ring
  have zz : RectangleSlice.Regular p ((z:ℚ)/p) := eqval ▸ regular_nat_mul hp rs L.factorial
  have hd := RectangleSlice.dvd_of_regular_div hp (z:ℤ) (by simpa using zz)
  exact Nat.not_dvd_of_pos_of_lt zpos zlt (Int.natCast_dvd_natCast.mp hd)

private theorem no_small_horizontal_group {p C X Y : ℕ} {s : Finset ℕ}
    (q : Tiling s X Y) (hp : p.Prime) (hc : C < p)
    (hlarge : C*(C+1).factorial < p) (hcard : s.card ≤ C)
    (hX : 0 < X) (hY : 0 < Y) (hreg : ¬ p ∣ X)
    (hpos : ∀ i ∈ s, 0 < i) (hmem : p ∈ s) (hrev : q.rev p = false) : False := by
  classical
  let step := (Y:ℝ)/((C+1 : ℝ)*p)
  let y (u : ℕ) := q.b p + u*step
  have hpR : (0:ℝ) < p := by exact_mod_cast hp.pos
  have hYR : (0:ℝ) < Y := by exact_mod_cast hY
  have hstep : 0 < step := by dsimp [step]; positivity
  have hb := q.yb p hmem
  have ht := q.ht p hmem
  simp [den,hrev] at ht
  have hspan : C*step < (Y:ℝ)/((p:ℝ)+1) := by
    dsimp [step]
    have hkey : (C:ℝ)*((p:ℝ)+1) < ((C:ℝ)+1)*p := by
      have : (C:ℝ) < p := by exact_mod_cast hc
      linarith
    field_simp
    nlinarith [mul_lt_mul_of_pos_left hkey hYR]
  have cover (u : ℕ) (hu : u ≤ C) :
      ∃ i ∈ s, q.b i ≤ y u ∧ y u < q.t i ∧ q.t i-q.b i ≤ step := by
    have hlow : q.b p ≤ y u := le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg _) hstep.le)
    have hhigh : y u < q.t p := by
      have uR : (u:ℝ) ≤ C := by exact_mod_cast hu
      dsimp [y]
      linarith [mul_le_mul_of_nonneg_right uR hstep.le]
    let a := s.filter (fun i => q.b i ≤ y u ∧ y u < q.t i)
    have reg : RectangleSlice.Regular p (∑ i ∈ a, (1:ℚ)/den q.rev i) := by
      rw [show (∑ i ∈ a, (1:ℚ)/den q.rev i) = 1/(X:ℚ) from
        row_sum q hX ⟨hb.1.trans hlow,hhigh.trans_le hb.2.2⟩]
      exact ⟨1,X,hreg,by simp⟩
    have hd (i) (hi : i ∈ a) : 0 < den q.rev i := by
      have := hpos i (Finset.mem_filter.mp hi).1
      unfold den
      split <;> omega
    obtain ⟨i,hi,_,hfar⟩ := forced_far_multiple hp hlarge a (den q.rev)
      ((Finset.card_le_card (Finset.filter_subset _ _)).trans hcard) hd
      ⟨p,Finset.mem_filter.mpr ⟨hmem,hlow,hhigh⟩,by simp [den,hrev]⟩ reg
    obtain ⟨his,hil,hiu⟩ := Finset.mem_filter.mp hi
    refine ⟨i,his,hil,hiu,?_⟩
    have far : p*(C+1) ≤ den (fun j => !(q.rev j)) i := by
      cases h : q.rev i <;> simp [den,h] at * <;> omega
    rw [q.ht i his]
    apply div_le_div_of_nonneg_left hYR.le (by positivity)
    have farr : (p:ℝ)*((C:ℝ)+1) ≤ den (fun j => !(q.rev j)) i := by exact_mod_cast far
    simpa [mul_comm] using farr
  let f (u : ℕ) : ℕ := if hu : u ≤ C then Classical.choose (cover u hu) else 0
  have prop (u) (hu : u ≤ C) :
      f u ∈ s ∧ q.b (f u) ≤ y u ∧ y u < q.t (f u) ∧ q.t (f u)-q.b (f u) ≤ step := by
    simpa [f,hu] using Classical.choose_spec (cover u hu)
  have hcmp (u v : ℕ) (hu : u ≤ C) (hv : v ≤ C) (hlt : u < v) : f u ≠ f v := by
    intro eqv
    have pr := prop u hu
    have pv := prop v hv
    rw [← eqv] at pv
    have uv : (u:ℝ)+1 ≤ v := by exact_mod_cast hlt
    dsimp [y] at pr pv
    nlinarith [mul_le_mul_of_nonneg_right uv hstep.le]
  have hmap : (Finset.range (C+1)).card ≤ s.card := by
    apply Finset.card_le_card_of_injOn f
    · intro u hu
      exact (prop u (by simpa using hu)).1
    · intro u hu v hv huv
      have hu' : u ≤ C := by simpa using hu
      have hv' : v ≤ C := by simpa using hv
      rcases lt_trichotomy u v with h | h | h
      · exact False.elim (hcmp _ _ hu' hv' h huv)
      · exact h
      · exact False.elim (hcmp _ _ hv' hu' h huv.symm)
  simp at hmap
  omega

/-- No finite group of at most C tiles containing R_p tiles a rational box
whose two side denominators avoid p, for p sufficiently large relative to C.
This applies independently to each group of any reassembly. -/
theorem groups_must_grow {p C X Y : ℕ} {s : Finset ℕ}
    (hp : p.Prime) (hc : C < p) (hlarge : C*(C+1).factorial < p)
    (hcard : s.card ≤ C) (hX : 0 < X) (hY : 0 < Y) (hxreg : ¬ p ∣ X)
    (hyreg : ¬ p ∣ Y) (hpos : ∀ i ∈ s, 0 < i) (hmem : p ∈ s) :
    IsEmpty (Tiling s X Y) := by
  refine ⟨fun q => ?_⟩
  cases h : q.rev p with
  | false => exact no_small_horizontal_group q hp hc hlarge hcard hX hY hxreg hpos hmem h
  | true =>
    exact no_small_horizontal_group q.flip hp hc hlarge hcard hY hX hyreg hpos hmem
        (by simp [Tiling.flip,h])

/-- For every integer scale factor k>1 and group-size bound C, an explicit
prime-size member of the k²-tail cannot occur in any such reassembled tile. -/
theorem no_uniform_reassembly (k C : ℕ) (hk : 2 ≤ k) :
    ∃ p ≥ k^2, p.Prime ∧ ∀ (j : ℕ), 0 < j → ∀ s : Finset ℕ, s.card ≤ C →
      (∀ i ∈ s, 0 < i) → p ∈ s → IsEmpty (Tiling s (k*j) (k*(j+1))) := by
  obtain ⟨p,hp,hpr⟩ := Nat.exists_infinite_primes (k^2+C*(C+1).factorial+C+k+3)
  refine ⟨p,by omega,hpr,?_⟩
  intro j hj s hcard hpos hmem
  refine ⟨fun q => ?_⟩
  have hfit : k*j ≤ p := by
    have hpR : 0 < (p:ℝ) := by exact_mod_cast hpr.pos
    cases hr : q.rev p with
    | false =>
      have hw := q.wd p hmem
      simp [den,hr] at hw
      have inside := q.xb p hmem
      have h : (k:ℝ)*j/p ≤ 1 := by linarith
      exact_mod_cast (by simpa using (div_le_iff₀ hpR).mp h : (k:ℝ)*j ≤ p)
    | true =>
      have hw := q.ht p hmem
      simp [den,hr] at hw
      have inside := q.yb p hmem
      have h : (k:ℝ)*((j:ℝ)+1)/p ≤ 1 := by linarith
      have hi : k*(j+1) ≤ p := by
        exact_mod_cast (by simpa using (div_le_iff₀ hpR).mp h : (k:ℝ)*((j:ℝ)+1) ≤ p)
      exact (Nat.mul_le_mul_left k (Nat.le_succ j)).trans hi
  have htw : 2*j ≤ p := (Nat.mul_le_mul_right j hk).trans hfit
  have hnK := Nat.not_dvd_of_pos_of_lt (by omega : 0 < k) (by omega : k < p)
  have hnJ := Nat.not_dvd_of_pos_of_lt hj (by omega : j < p)
  have hnS := Nat.not_dvd_of_pos_of_lt (Nat.succ_pos j) (by omega : j+1 < p)
  exact (groups_must_grow hpr (by omega : C < p) (by omega) hcard
    (Nat.mul_pos (by omega) hj) (Nat.mul_pos (by omega) (Nat.succ_pos j))
    (fun h => (hpr.dvd_mul.mp h).elim hnK hnJ) (fun h => (hpr.dvd_mul.mp h).elim hnK hnS)
    hpos hmem).false q

/-- Under an irrational dilation even one finite horizontal cross-section
of any desired original tile of rational positive width is impossible. -/
theorem no_irrational_row {u : ℝ} (hu : Irrational u) {width : ℚ} (hw : 0 < width)
    {ι : Type*} (s : Finset ι) (d : ι → ℕ) :
    (∑ i ∈ s, u/(d i : ℝ)) ≠ (width:ℝ) := by
  intro h
  let v := ∑ i ∈ s, (1:ℚ)/d i
  have eqn : u*(v:ℝ) = width := by
    dsimp [v]
    push_cast
    simpa [Finset.mul_sum,div_eq_mul_inv] using h
  have hv : v ≠ 0 := by
    intro he
    rw [he] at eqn
    simp at eqn
    exact hw.ne' (by exact_mod_cast eqn.symm)
  apply hu
  exact ⟨width/v, by
    push_cast
    exact (div_eq_iff (by exact_mod_cast hv : (v:ℝ) ≠ 0)).mpr (by linarith)⟩

end RectangleTailDilation
