// Area that must be reused after the second reserved row in each roof.
// Run with node rectangle-second-row-slack.cjs.
const assert = require('node:assert/strict');
const {certify} = require('./rectangle-gap-second-generation.cjs');

const areaUnit = 10n ** 36n;
const ceilDiv = (a, b) => (a + b - 1n) / b;
let lower = 0n, upper = 0n, rows = 0;
certify({onRow({source, quota, first, last, gapLo, gapHi, gapDen}) {
  // Among q distinct labels in [a,b], the largest possible total area
  // comes from a,...,a+q-1 and the smallest from b-q+1,...,b.
  // Both sums telescope.
  const beforeLo = areaUnit * gapLo / (source * gapDen);
  const beforeHi = ceilDiv(areaUnit * gapHi, source * gapDen);
  const usedHi = ceilDiv(areaUnit * quota, first * (first + quota));
  const usedLo = areaUnit * quota / ((last - quota + 1n) * (last + 1n));
  if (beforeLo > usedHi) lower += beforeLo - usedHi;
  upper += beforeHi - usedLo;
  rows++;
}});
assert(rows > 0 && lower > 0n && upper >= lower);
// If all this space stays empty, a prefix through N requires that the
// total area 1/(N+1) of all later tiles can cover it.
const impossibleThrough = areaUnit / lower;
assert((impossibleThrough + 1n) * lower > areaUnit);
console.log({rows, areaUnit: String(areaUnit), unusedAreaLower: String(lower),
  unusedAreaUpper: String(upper), impossibleThroughIfAllTheseGapsStayEmpty: String(impossibleThrough)});
