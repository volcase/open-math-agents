// Run with Node.js. All layout decisions and all inequality checks use integers.
const assert = require("node:assert/strict");
const { start, unit, boxes, ceilDiv, min, max } = require("./rectangle-gap-replay.cjs");

const unitArea = unit * unit;
let unopened = boxes.reduce((a, b) => a + b.exactA*b.exactB, 0n);
assert.equal(unopened*start, unitArea);

// All pieces i in [4096,35³) have short side >=1/35³. In a group of j
// adjacent tiles from [j³,(j+1)³), even their shorter bases total at least
// j/(j+1)³. This decreases over j=16,...,34, hence each complete group
// has a straight segment of length >=34/35³, preserved by rotation.
const cubeCutoff = 35n**3n;
for (let j = 16n; j < 35n; ++j) {
  assert(j*cubeCutoff >= 34n*(j+1n)**3n);
}
function inaccessibleToShelf(baseNumerator) {
  let area = 0n, count = 0;
  for (const {exactA: a, exactB: b} of boxes) {
    const short = min(a,b)*cubeCutoff < unit;
    const diagonal = (a*a+b*b)*cubeCutoff**2n < baseNumerator**2n*unitArea;
    if (short || diagonal) { area += a*b; ++count; }
  }
  return {area, count};
}
const cubeBlocked = inaccessibleToShelf(34n);
assert.equal(cubeBlocked.count, 3702);
assert(cubeBlocked.area*cubeCutoff*1000n > 1318n*unitArea);
// If the last tile of each block is left out of the j-tile shelves, there
// are 19 such exceptions. Even their total area plus the whole future tail
// cannot cover these chambers. The other pieces are in complete shelves,
// each too large for every one of the counted chambers.
assert((cubeBlocked.area*cubeCutoff-unitArea)*start**2n > 19n*cubeCutoff*unitArea);
let firstImpossible = 0n;
for (let q = 1n; q <= 34n; ++q) {
  if (inaccessibleToShelf(q).area*cubeCutoff > unitArea) {
    firstImpossible = q;
    break;
  }
}
assert(firstImpossible > 0n);

// A tile fits alone when its longer side fits the longer side of the box and
// its shorter side fits the shorter side. A right-angle rotation is allowed.
const events = new Map();
for (const {exactA, exactB} of boxes) {
  const release = max(start, max(ceilDiv(unit, max(exactA,exactB)),
                                     ceilDiv(unit, min(exactA,exactB))-1n));
  const event = events.get(release) ?? {area: 0n, count: 0n};
  event.area += exactA*exactB;
  ++event.count;
  events.set(release, event);
}

const dates = [...events.keys()].sort((a,b) => a < b ? -1 : a > b ? 1 : 0);
assert.equal(dates[0], start);
let active = 0n, worst, peakShelf;
function checkShelfBudget(n) {
  // Work in units of 1/n. RectangleShelfSlivers bounds the overhead from
  // the four short shelves both by 11n/(64·63³) and by 4/5 less a correction.
  const totalDen = 64n * 63n**3n;
  const scaleDen = 675n * n;
  const correction = n >= 524288n ? 512n * 64n**3n : 0n;
  const scaleNum = 540n * n - correction;
  const useTotal = 11n*n*scaleDen <= scaleNum*totalDen;
  const shelfNum = useTotal ? 11n*n : scaleNum;
  const shelfDen = useTotal ? totalDen : scaleDen;
  const numerator = n*unopened*shelfDen + shelfNum*unitArea;
  const denominator = unitArea*shelfDen;
  assert(numerator*1000n <= 817n*denominator);
  if (!peakShelf || numerator*peakShelf.denominator > peakShelf.numerator*denominator) {
    peakShelf = {n, numerator, denominator};
  }
}
function checkDate(n) {
  // Total unassigned eligible area is exactly 1/n minus unopened area.
  // Compare (eligible area)/(number of active chambers × next piece's area) with 1.
  const numerator = (n+1n)*(unitArea-n*unopened);
  const denominator = active*unitArea;
  assert(numerator > denominator && denominator > 0n);
  if (!worst || numerator*worst.denominator < worst.numerator*denominator) {
    worst = {n, numerator, denominator};
  }
  checkShelfBudget(n);
}
for (let j = 0; j < dates.length; ++j) {
  const n = dates[j], event = events.get(n);
  unopened -= event.area;
  active += event.count;
  checkDate(n);
  // Until the next date the denominator is fixed, and the numerator is a
  // concave quadratic in n, so its minimum on this interval is an endpoint.
  if (j+1 < dates.length) {
    const end = dates[j+1]-1n;
    checkDate(end);
    // On each side of the correction threshold both shelf bounds increase in
    // n, so their minimum increases too. Unopened area is fixed on this interval.
    if (n < 524288n && 524288n <= end) checkShelfBudget(524287n);
  }
}
assert.equal(unopened, 0n); // From the final date onward the ratio increases.
// After the last release the combined shelf budget is at most 4/5.
const scale = 1000000n;
const scaledRatio = worst.numerator*scale/worst.denominator;
console.log(JSON.stringify({
  prefix: Number(start-1n), chambers: boxes.length, releaseDates: dates.length,
  lastRelease: Number(dates.at(-1)), leastMarginAt: Number(worst.n),
  marginLowerBound: Number(scaledRatio)/Number(scale),
  peakCombinedShelfAt: Number(peakShelf.n),
  combinedShelfUpperBound: Number(ceilDiv(peakShelf.numerator*scale, peakShelf.denominator))/Number(scale),
  cubeRowLastTile: Number(cubeCutoff-1n), inaccessibleChambers: cubeBlocked.count,
  inaccessibleOverTailLowerBound: Number(cubeBlocked.area*cubeCutoff*scale/unitArea)/Number(scale),
  firstImpossibleBaseNumerator: Number(firstImpossible),
}));
