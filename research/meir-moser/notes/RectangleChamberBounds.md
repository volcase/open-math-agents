# How many rectangular holes can a harmonic-rectangle prefix leave?

Let \(R_k\) have sides \(1/k\) and \(1/(k+1)\). Suppose the unit square is tiled by \(R_1,\ldots,R_{m-1}\) and \(K\) additional rectangles of positive area. Call the additional rectangles *holes*. They may share boundaries with one another, and their aspect ratios are unrestricted. Their total area is \(1/m\) by telescoping. At both \(m=4096\) and \(m=4097\), any such tiling requires **at least 30 holes**. More generally, the required number grows without bound as \(m\) grows. These are necessary conditions for representing a prefix's complement by rectangles. They leave the feasibility of packing the entire sequence open.

All tiles in a finite rectangular tiling of a square are axis-parallel, even if arbitrary rotations were allowed initially. A tile covering a nontrivial segment of the outer boundary shares its directions with the square. Tiles sharing an edge segment have the same pair of directions. Their contact graph is connected, since two interior points can be joined in the square by a path that crosses edges transversely and misses the finitely many vertices.

The scale of the obstruction matters for attempts to attach a known tail packing.
For every \(m\ge 10^{1000}\), an axis-parallel dissection of the prefix requires
more than \(10^{249}\) rectangular holes. The theorem
`RectangleChamberGrowth.chambers_at_jiang_threshold` in
[RectangleChamberAsymptotic.lean](../lean/RectangleChamberAsymptotic.lean) verifies this
quantitative bound. Jiang's theorem packs this late tail into a single square
of area \(1/m\). The dissection bound prevents reserving such a square in a
finite prefix layout. [Jiang, §13](https://arxiv.org/html/2609.28791v1)

## Distances between hole edges

Let \(P_m\) be the odd primes strictly between \(m/2\) and \(m\). Let \(E_x,E_y\) be the sets of hole edge coordinates on the two axes, each of size at most \(2K\). For every \(p\in P_m\), one of these two sets contains two points at a distance

\[
d_p=\frac1{p-1}\quad\text{or}\quad d_p=\frac1{p-1}+\frac1{p+1}=\frac{2p}{p^2-1}.
\]

To see this, orient the axes so the side of length \(1/p\) of \(R_{p-1}\) runs horizontally. Only \(R_{p-1}\) and \(R_p\) can contribute a horizontal width whose reduced denominator is divisible by \(p\), and each such width is \(1/p\). Compare the horizontal slices just above and below a level outside \(E_y\), taking both slices sufficiently close to that level to avoid all intervening vertices. The active holes agree on both slices, so their widths cancel, even if individual widths are irrational. The total cross sections have lengths 0 or 1 when exterior slices are included. Subtraction shows that the change in the count of horizontal \(1/p\) widths, divided by \(p\), has denominator coprime to \(p\). The change is an integer between \(-2\) and 2. It must therefore vanish.

The vertical projection of \(R_{p-1}\) has length \(1/(p-1)\). If both its endpoints are hole levels, this gives the first distance. If an endpoint lies outside \(E_y\), the jump there must be canceled by the opposite jump of \(R_p\). Thus \(R_p\) also has horizontal width \(1/p\), and the two projection intervals meet end to end. Both outer endpoints then have uncanceled jumps, so they belong to \(E_y\). Their distance is the second displayed value.

The reduced numerators of the two possible distances are 1 and \(p\), respectively. The first distance determines \(p\) by its denominator, and the second determines \(p\) by its numerator. Distinct primes therefore use distinct distances. Counting the available pairs on both axes gives

\[
|P_m|\le 2\binom{2K}{2}=2K(2K-1).
\]

The prime number theorem gives \(|P_m|\sim m/(2\log m)\), so \(K=\Omega(\sqrt{m/\log m})\). In particular, a fixed number of rectangular tail chambers eventually fails at every cutoff.

## A denominator bound from a spanning forest

For axis-parallel packings the Lean theorem `RectangleChamber.packing_chamber_bound`
derives the prime-count inequality directly from containment, disjoint interiors,
the dimensions of the prefix pieces, and the total area of the holes.
`RectangleChamber.nine_holes_at_4096` applies the inequality at this cutoff.
The stronger estimate of 21 below also uses the divisibility of the endpoint distances.

Choose one of the demonstrated endpoint pairs for each prime. Make it an edge in the graph on its own axis, labeling it with its positive length \(d_p\). Choose a spanning forest on each axis, including isolated vertices. Together the forests have at most \(4K-2\) edges for \(K\ge1\), since each axis has at least one vertex. Along a forest path, the signed lengths of the edges sum to the difference of the endpoint coordinates. Hence the reduced denominator of every chosen distance divides the least common multiple of the forest-edge denominators.

The denominator of \(d_p\) is either \(p-1\) or \(D_p=(p^2-1)/2\). Each is divisible by \(p-1\), and each divides \(D_p\). Thus

\[
\operatorname{lcm}_{p\in P_m}(p-1)
\ \mid\ \operatorname{lcm}_{p\text{ indexing a forest edge}}D_p .
\]

For example, if \(P_m\) is nonempty, the left side is at most \((\max_{p\in P_m}D_p)^{4K-2}\). A discrete version gives a stronger numerical certificate. Take distinct prime powers, each dividing some \(p-1\), such that any \(D_p\) is divisible by at most one of them. Each prime power must divide the denominator of at least one forest edge. Thus \(s\) such powers force \(4K-2\ge s\).

## An ordered certificate gives 30 holes

Put all hole levels from both axes in one set \(S=E_x\cup E_y\), so \(|S|\le4K\). At a positive integer scale \(M\), count the distinct fractional parts \(\{Mx\}\) for \(x\in S\). Replacing \(M\) by a multiple \(M'\) preserves every existing equality of fractional parts. If a pair of levels has difference \(d\) with \(Md\) nonintegral and \(M'd\) integral, the count strictly decreases.

Start at \(M=1\). For each prime \(p\) in the ordered certificate, take \(M'=\operatorname{lcm}(M,(p^2-1)/2)\). The certificate has 117 steps. At each step, for both possible values of \(d_p\), Lean verifies that \(Md_p\) is nonintegral and \(M'd_p\) is integral. The forced endpoint pair therefore gives a strict decrease at every step. Thus \(117\le|S|\le4K\), which gives \(K\ge30\). The primes in the relevant interval are identical for \(m=4096\) and \(m=4097\). The ordered list, the fractional-part argument and the arithmetic certificate are checked in [RectangleGapForest.lean](../lean/RectangleGapForest.lean).

## A prime-power certificate for 21 holes

There are 255 odd primes in \((2048,4096)\). The certificate below exhibits 79 prime powers with the required divisibility property. It follows that \(4K-2\ge79\) and \(K\ge21\). The same 255 primes occur for \(m=4097\), so this also applies after placing exactly 4,096 prefix pieces. The computation uses only integers below \(2^{53}\) and can be run with Node.js.

```javascript
const assert = require("node:assert/strict");

function isPrime(n) {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) return false;
  }
  return true;
}

function isPrimePower(n) {
  if (n < 2) return false;
  let q = 2;
  while (n % q !== 0) q++;
  while (n % q === 0) n /= q;
  return n === 1;
}

const powers = [
  53, 73, 79, 101, 127, 137, 139, 167, 169, 179, 181, 191, 193, 197,
  223, 229, 233, 239, 241, 256, 269, 293, 311, 337, 347, 349, 367,
  373, 397, 401, 409, 431, 443, 449, 461, 467, 479, 491, 503, 509,
  557, 577, 601, 607, 619, 641, 653, 661, 709, 727, 729, 739, 853,
  883, 919, 997, 1031, 1049, 1103, 1223, 1229, 1289, 1331, 1409, 1439,
  1451, 1481, 1499, 1511, 1559, 1583, 1601, 1733, 1811, 1889, 1901,
  1931, 1973, 2039
];

assert.equal(powers.length, 79);
assert.equal(new Set(powers).size, 79);
assert(powers.every(isPrimePower));
for (const m of [4096, 4097]) {
  const primes = [];
  for (let p = Math.floor(m / 2) + 1; p < m; p++) {
    if (p > 2 && isPrime(p)) primes.push(p);
  }
  assert.equal(primes.length, 255);
  assert(powers.every(r => primes.some(p => (p - 1) % r === 0)));
  for (const p of primes) {
    const denominator = (p * p - 1) / 2;
    assert(powers.filter(r => denominator % r === 0).length <= 1);
  }
  console.log(m, Math.ceil((powers.length + 2) / 4));
}
```
