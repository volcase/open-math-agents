import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum

/-!
# A rectangular remainder after a harmonic-rectangle prefix

Let Rₖ have sides 1/k and 1/(k+1) for k ≥ 1. The rectangles R₁ through
Rₘ₋₁ can tile the unit square together with one additional rectangle if
and only if m ∈ {1,2,3}. Arbitrary rotations and boundary contacts are allowed.
This rules out a single exact-area rectangular tail chamber. A union of
chambers, a nonrectangular remainder, or a finite-prefix construction with
positive slack is outside the statement.

The geometric argument follows below in prose. Lean verifies the finite
arithmetic sieve and the exceptional aspect-ratio comparisons at the end.

## Slices

The area of the additional rectangle is 1/m by telescoping. Any packing of
these finitely many closed rectangles at that total area tiles the square:
the complement is relatively open and any nonempty relatively open subset
of the square has positive area. All tiles in a finite rectangular tiling
are axis aligned. A boundary tile has an edge on the outside of the square.
Two tiles meeting along a segment of positive length have the same pair of
edge directions. The graph of such contacts is connected: join two interior
points by a polygonal path inside the square, perturbing the path to avoid
the finitely many vertices and to cross edges transversely. This propagates
the boundary orientation through the tiling, including the extra rectangle.

Write W and H for the horizontal and vertical sizes of the extra rectangle.
Both are rational. For W, take a horizontal slice through its interior that
misses all tile vertices. The widths on the slice sum to 1, and every width
other than W is rational. The vertical argument gives rationality of H.

## A prime between m/2 and m

Fix an odd prime p with m/2 < p < m. Exactly two prefix tiles have a side
with reduced denominator divisible by p: Rₚ₋₁ and Rₚ, each with a side 1/p.
Call a rational p-integral when its reduced denominator is coprime to p.
Sums and differences of p-integral rationals are p-integral.

If W is p-integral, any generic horizontal slice meets zero horizontally
oriented sides of length 1/p. Indeed the slice equation says k/p is
p-integral, and 0 ≤ k ≤ 2 < p. Generic slices through individual tiles
therefore show that neither of those sides can be horizontal. The same
conclusion holds vertically if H is p-integral. Hence at least one of W,H
has denominator divisible by p. Since WH=1/m and p does not divide m,
exactly one does. Exchange axes so that it is W. Both 1/p sides must
then be horizontal.

Outside the vertical extent of the hole, the multiplicity k of 1/p pieces
on a generic row is 0. Inside it, k is positive, and is constant because
the difference of two such slice equations makes (k₁−k₂)/p p-integral.
If k=2, the vertical projections of both special tiles coincide with the
whole vertical projection of the hole (up to endpoints). Their heights
1/(p−1) and 1/(p+1) differ. Thus k=1, and the two vertical projections
partition the hole's vertical extent up to endpoints. Consequently

    H = 1/(p−1) + 1/(p+1) = 2p/(p²−1),
    W = (p²−1)/(2pm).

A generic row inside the hole makes W+1/p p-integral. Substituting W gives
(p²−1+2m)/(2pm); since p is odd and p does not divide m, integrality at p
requires p to divide 2m−1. The quotient (2m−1)/p is odd, exceeds 1, and
is less than 4. Therefore 2m−1=3p. At most one prime in (m/2,m) can have
this property.

## All cutoffs

For m ≥ 51, Nagura's theorem (1952) applied at x=m/2 and at x=3m/5 gives
two distinct primes in (m/2,m): the first is strictly below 3m/5, the
second strictly between 3m/5 and 18m/25. Both x are greater than 25. See
[J. Nagura, On the interval containing at least one prime number](https://doi.org/10.3792/pja/1195570997).
For 1 ≤ m ≤ 50 the exact enumeration below leaves 1,2,3,5,11.

For prime m=5 or 11 only Rₘ₋₁ supplies a side 1/m. Precisely one of W,H
has denominator divisible by m: their m-adic valuations sum to −1, so
both cannot have negative valuation. With axes chosen so it is W, the
single 1/m side is horizontal. It occurs on every generic row through the
hole and on none outside, forcing H=1/(m−1), W=(m−1)/m. But the odd-prime
test gives one side 3/4 at m=5 (p=3), or 7/24 at m=11 (p=7). Neither is
one of the required dimensions in its respective case.

For m=1 the extra rectangle is the unit square. For m=2 place R₁ in the
bottom half. For m=3 additionally place R₂ with its 1/2 side vertical
against the left edge of the top half, leaving a 2/3 by 1/2 rectangle.
-/

namespace RectangleSplice

/-- The complete finite part of the large-prime slice test. -/
theorem small_cutoffs :
    ∀ m : Fin 51, 0 < m.val →
      (∀ p : Fin 51, 3 ≤ p.val → Nat.Prime p.val →
        m.val < 2 * p.val → p.val < m.val → 2 * m.val - 1 = 3 * p.val) →
      m.val = 1 ∨ m.val = 2 ∨ m.val = 3 ∨ m.val = 5 ∨ m.val = 11 := by
  decide +kernel

/-- The one-prime and two-prime slice constraints conflict at both exceptions. -/
theorem exceptional_sides :
    ((3/4 : ℚ) ≠ 1/4 ∧ (3/4 : ℚ) ≠ 4/5) ∧
    ((7/24 : ℚ) ≠ 1/10 ∧ (7/24 : ℚ) ≠ 10/11) := by
  norm_num

end RectangleSplice
