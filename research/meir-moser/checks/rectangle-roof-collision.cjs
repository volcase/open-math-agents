// Check whether a successful generation of one-row jobs guarantees another.
// The input here is an explicit family of disjoint chambers, separate from the
// recorded 4,095-tile unit-square prefix. Run with node rectangle-roof-collision.cjs.
const assert = require('node:assert/strict');

const start = 5_000n;
const N = 100_000_000n;
const slotsThrough = i => 4n * i / 5n;
const available = i => slotsThrough(i) > slotsThrough(i - 1n);

// Strict zero lower bound, as in the row scheduler. Raising the upper
// inequality to the fourth power compares the 5/4 power exactly.
function inWindow(heightNumerator, heightDenominator, i) {
  const difference = heightNumerator * (i + 1n) - heightDenominator;
  return difference > 0n &&
    (4n * difference) ** 4n * i ** 5n < (25n * heightDenominator * (i + 1n)) ** 4n;
}

let parents = 0n;
let requiredLabels = 0n;
for (let i = start; i < 2n * start; i++) {
  if (!available(i)) continue;
  // W_i=1/i and H_i=1/(i+1)+1/(N+1). H_i fits in W_i and R_i is the
  // first tile strictly below this height. Each job consumes its one label
  // at release, so earliest-deadline-first has no backlog in this generation.
  const numerator = N + i + 2n;
  const denominator = (N + 1n) * (i + 1n);
  assert(numerator * i <= denominator);
  assert(inWindow(numerator, denominator, i));
  assert(!inWindow(numerator, denominator, i - 1n));
  assert.equal((numerator * (i + 1n) - denominator) * (N + 1n),
    denominator * (i + 1n));
  // The entire leftover strip is (1/i) by (1/(N+1)). All have the same
  // first eligible child index. Its row count is floor(width * first).
  parents++;
  requiredLabels += (N + 1n) / i;
}
assert.equal(parents, 4000n);
assert(parents <= start); // Sum of parent widths <= parents/start <= 1.

const first = N + 1n;
assert(!inWindow(1n, N + 1n, N));
assert(inWindow(1n, N + 1n, first));
// Above N the excess height increases and the allowed upper bound decreases.
let lo = first, hi = N + 25_000_001n;
assert(!inWindow(1n, N + 1n, hi));
while (hi - lo > 1n) {
  const mid = (hi + lo) / 2n;
  if (inWindow(1n, N + 1n, mid)) lo = mid;
  else hi = mid;
}
const last = lo;
const allLabels = last - first + 1n;
const availableLabels = slotsThrough(last) - slotsThrough(first - 1n);
assert(requiredLabels >= 40_000_000n);
assert(requiredLabels > allLabels);
// Even granting every label, their telescoping area supplies under 15%
// of the roofs. The roof area is at least parents/[9999 (N+1)].
assert(100n * allLabels * (2n * start - 1n) * (N + 1n) <
  15n * parents * first * (last + 1n));
console.log(`${parents} parent rows finish at release; every roof has height 1/${N + 1n}.`);
console.log(`Roof rows need ${requiredLabels} labels in [${first}, ${last}].`);
console.log(`The window has ${allLabels} labels in total and ${availableLabels} four-fifths slots.`);
