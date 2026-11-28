// Run: node rectangle-roof-stream-kernel.cjs
//
// Conditional capacity check for rows of harmonic rectangles R_i = (1/i, 1/(i+1)).
// The macroblock beginning at K has floor(K^(3/4)) labels, and the first
// macroblock starts at 4096. Divide each macroblock into eight equal bins,
// rounding the bin boundaries upward. A row of height H has release
// r = floor(1/H), so 1/(r+1) < H <= 1/r. Process such rows in the
// second macroblock after their release, assigning each bin its own stream
// of every eighth eligible label. Four of every five labels are eligible,
// periodically, so the physical labels of a stream have spacing ten.
// Within each stream the heights of all rows using slots must be nondecreasing.
//
// An R_i placed in such a row generates a roof of width 1/i and height
// g = H - 1/(i+1). Request floor(floor(1/g)/i) slots for a row in the roof.
// This program bounds the total requested by all roofs from all eligible
// source slots, including any source that was a primary row. It counts only
// these roof jobs. Initial strips, row ends, and the supply of primary rooms
// require separate arguments. The initial 4095-tile packing is not assumed
// to satisfy this schedule.
const assert = require('node:assert/strict');

const binCount = 8n;
const streamSpacing = 10n;
const lastStart = 10n ** 12n;
const ceilDiv = (a, b) => (a + b - 1n) / b;
const min = (a, b) => a < b ? a : b;
const max = (a, b) => a > b ? a : b;

function blockLength(start) {
  const cube = start ** 3n;
  let length = BigInt(Math.floor(Number(start) ** 0.75));
  while (length ** 4n > cube) length--;
  while ((length + 1n) ** 4n <= cube) length++;
  return length;
}

const blocks = [4096n];
do {
  const start = blocks.at(-1);
  blocks.push(start + blockLength(start));
} while (blocks.length < 4 || blocks.at(-4) <= lastStart);

function binBoundary(start, length, bin) {
  return start + ceilDiv(bin * length, binCount);
}

const targets = [];
for (let k = 0; k + 3 < blocks.length && blocks[k] <= lastStart; k++) {
  const start = blocks[k], length = blocks[k + 1] - start;
  if (start < 300000n) continue;
  for (let bin = 0n; bin < binCount; bin++) {
    targets.push({
      start,
      first: binBoundary(start, length, bin),
      last: binBoundary(start, length, bin + 1n) - 1n,
      capacity: (blocks[k + 3] - blocks[k + 2]) / streamSpacing,
      demand: 0n
    });
  }
}

function firstIntersectingTarget(release) {
  let lo = 0, hi = targets.length;
  while (lo < hi) {
    const middle = Math.floor((lo + hi) / 2);
    if (targets[middle].last < release) lo = middle + 1;
    else hi = middle;
  }
  return lo;
}

let contributingPairs = 0;
for (let k = 0; k + 3 < blocks.length; k++) {
  const start = blocks[k], length = blocks[k + 1] - start;
  const serviceFirst = blocks[k + 2], serviceLast = blocks[k + 3] - 1n;
  for (let bin = 0n; bin < binCount; bin++) {
    const r0 = binBoundary(start, length, bin);
    const r1 = binBoundary(start, length, bin + 1n) - 1n;
    // Compute an enclosing release range for all source slots in this
    // stream. The extrema of g use opposite source-release and label ends.
    const earliest = r0 * (serviceLast + 1n) / (serviceLast + 1n - r0) - 1n;
    const latest = ceilDiv((r1 + 1n) * (serviceFirst + 1n), serviceFirst - r1) + 1n;
    for (let z = firstIntersectingTarget(earliest); z < targets.length; z++) {
      const target = targets[z], s = target.first, t = target.last;
      if (s > latest) break;
      if (t + 1n <= r0) continue;
      // A contributing i and H obey 1/(t+1) < H-1/(i+1) <= 1/s and
      // 1/(r1+1) < H <= 1/r0. These imply the weak integer limits below.
      const lo = max(serviceFirst, ceilDiv(r0 * (t + 1n), t + 1n - r0) - 1n);
      const hi = s > r1 + 1n
        ? min(serviceLast, (r1 + 1n) * s / (s - r1 - 1n) - 1n)
        : serviceLast;
      if (lo > hi) continue;
      // For successive selected indices i<j, nondecreasing H gives
      // g_j-g_i >= (j-i)/((i+1)(j+1)) >= 10/(hi+1)^2.
      // The target's height window has length (t+1-s)/(s(t+1)).
      const byLength = (hi - lo) / streamSpacing;
      const byHeight = (t + 1n - s) * (hi + 1n) ** 2n / (streamSpacing * s * (t + 1n));
      target.demand += (1n + min(byLength, byHeight)) * (t / lo);
      contributingPairs++;
    }
  }
}

assert(targets.every(target => target.demand <= target.capacity));
assert.equal(targets.length, 31296);
const worst = targets.reduce((a, b) => a.demand * b.capacity > b.demand * a.capacity ? a : b);
assert.equal(worst.demand, 1383n);
assert.equal(worst.capacity, 1397n);
console.log({
  targetBins: targets.length,
  firstRelease: targets[0].first,
  lastRelease: targets.at(-1).last,
  contributingPairs,
  worst
});

// A separate initialization experiment for one existing 1/45 by 1/600600
// strip. Divide its width into equal panels and vary their horizontal
// cuts. Each panel gives two jobs of exact width 1/(45*panelCount).
// Compare the combined job count with the universal roof demand above.
// This experiment handles one strip and its first rows. Their row ends
// and the other initial strips have not been included.
const panelCount = 1024n;
const fullHeightDen = 600600n;
const panelWidthDen = 45n * panelCount;
const fractionDen = 40n * panelCount;
const extra = new Map();
for (let j = 0n; j < panelCount; j++) {
  const lower = 2n * panelCount + 18n * j + 9n;
  for (const heightPart of [lower, fractionDen - lower]) {
    const release = fullHeightDen * fractionDen / heightPart;
    const target = targets[firstIntersectingTarget(release)];
    assert(target && target.first <= release && release <= target.last);
    const quota = release / panelWidthDen;
    assert(quota > 0n);
    extra.set(target, (extra.get(target) ?? 0n) + quota);
  }
}
let worstCombined;
for (const [target, extraDemand] of extra) {
  const combined = target.demand + extraDemand;
  assert(combined <= target.capacity);
  if (!worstCombined || combined * worstCombined.capacity > worstCombined.combined * target.capacity) {
    worstCombined = {first: target.first, last: target.last, combined, capacity: target.capacity};
  }
}
assert.equal(extra.size, 762);
console.log({singleStripPanels: panelCount, affectedBins: extra.size, worstCombined});

// Can every sufficiently thin initial chamber be handed to this scheduler
// after reserving the full inherited upper bound in every stream? This
// aggregate check allows the seed chambers to be subdivided into panels
// of arbitrary shapes and orientations, provided each is a rectangle with
// short side H, long side W and a positive first-row quota floor(W*r).
// It concerns the policy of reserving the bound, which may exceed actual
// inherited demand. Unmatched labels have not been allocated to seed rows.
const {unit} = require('./rectangle-gap-replay.cjs');
const {reserveRows} = require('./rectangle-gap-rows.cjs');
const seed = reserveRows(0n);
const cutoff = targets[0].first;
const areaScale = 10n ** 36n;
const thinRooms = [...seed.jobs, ...seed.primary].filter(room => room.height * cutoff <= unit);
const seedArea = thinRooms.reduce((area, room) => area + room.width * room.height, 0n);

// A panel inside one of these rooms has H <= 1/cutoff after orienting its
// shorter side as H. Its release r = floor(1/H) is at least the cutoff.
// Starting at K >= cutoff, K^(3/4) <= K/20, and each tile label n in its
// service block satisfies n+1 <= (21/20)^3*K <= (6/5)*r.
// The positive quota floor(W*r) is at least W*r/2. Thus that one row's
// area is at least (W*r/2)*(5/(6*r))^2 >= (25/72)*W*H.
assert(cutoff >= 20n ** 4n);
assert(5n * 21n ** 3n <= 6n * 20n ** 3n);
const seedRequired = 25n * seedArea;
const seedRequiredDen = 72n * unit ** 2n;

// A stream has at most capacity+1 slots. The earliest service label gives
// an area upper bound for every tile assigned to those slots. Beyond the
// checked range give the seed access to the area of every remaining label.
let spareAreaUpper = ceilDiv(areaScale, targets.at(-1).last + 1n);
let blockIndex = blocks.indexOf(targets[0].start);
for (const target of targets) {
  if (blocks[blockIndex] !== target.start) blockIndex++;
  assert.equal(blocks[blockIndex], target.start);
  const serviceFirst = blocks[blockIndex + 2];
  const spare = target.capacity + 1n - target.demand;
  spareAreaUpper += ceilDiv(areaScale * spare, serviceFirst * (serviceFirst + 1n));
}
assert(seedRequired * areaScale > spareAreaUpper * seedRequiredDen);
assert.equal(thinRooms.length, 1845);
const reportScale = 10n ** 11n;
console.log({
  cutoff, thinSeedRooms: thinRooms.length,
  // Report as multiples of 1/(cutoff*10^11). Lower bounds round downward.
  seedAreaLower: seedArea * cutoff * reportScale / unit ** 2n,
  seedRequiredLower: seedRequired * cutoff * reportScale / seedRequiredDen,
  spareAreaUpper: ceilDiv(spareAreaUpper * cutoff * reportScale, areaScale)
});

// Stronger obstruction when a proposed complete packing keeps the thin
// seed boundaries, the same short delay, and the row/individual-roof
// partition. Call a tile external until its ancestry has entered the
// first roof above such an external tile. Panel subdivisions and moving
// to a row end do not count as entering a roof. The rectangle consisting
// of an external tile R_n and the roof immediately above it has area H/n.
// This is at most (6/5)*area(R_n), since (n+1)*H <= (6/5)*r*H <= 6/5.
// Every tile assigned to a thin seed is inside one such rectangle: take
// its first external ancestor that generated a roof, or the tile itself.
// A full packing covers each thin seed up to area zero, so external tiles
// must cover at least 5/6 of the aggregate seed area. This argument allows
// any number of panel cuts and new rows in ends, with no positive-quota
// assumption, provided each external row satisfies the stated delay.
//
// Grant the seed all additional labels in the unused residue class. For
// its first index m >= cutoff, sum_{n=m,m+5,...} 1/(n*(n+1)) is at most
// sum 1/((n-5)*n) = 1/(5*(m-5)) <= 1/(5*(cutoff-5)).
const donatedUpper = ceilDiv(areaScale, 5n * (cutoff - 5n));
const totalAvailableUpper = spareAreaUpper + donatedUpper;
const externalRequired = 5n * seedArea;
const externalRequiredDen = 6n * unit ** 2n;
assert(externalRequired * areaScale > totalAvailableUpper * externalRequiredDen);
console.log({
  // Multiples of 1/(cutoff*10^11), rounded outward as above.
  externalRequiredLower: externalRequired * cutoff * reportScale / externalRequiredDen,
  donatedAreaUpper: ceilDiv(donatedUpper * cutoff * reportScale, areaScale),
  totalAvailableUpper: ceilDiv(totalAvailableUpper * cutoff * reportScale, areaScale)
});

// Relax the height restriction on external tiles to the A=0 window
// H <= 1/(n+1) + (25/4)/n^(5/4), while preserving the same aggregate
// matched-spare budget and the individual-roof decomposition. Thus matched
// seed placements still draw on their own release bins. The donated labels
// may appear anywhere. The ratio of column area to tile area, (n+1)*H,
// is <= 1.272 from cutoff and <= 1.224 from twice cutoff.
const twiceCutoff = 2n * cutoff;
assert(23n ** 4n <= cutoff && 28n ** 4n <= twiceCutoff);
assert(6250n * (cutoff + 1n) <= 272n * 23n * cutoff);
assert(6250n * (twiceCutoff + 1n) <= 224n * 28n * twiceCutoff);

// Write E for the sum of all donated tile areas from cutoff and L for
// those from twice cutoff. Bounding each donated tile's column gives
// an upper bound (1272*E-48*L)/1000 even when only a subset is used.
// Averaging the preceding five consecutive areas gives E <= 1/(5*(Q-4)).
// Averaging the following five gives L >= 1/(5*(2Q+4)).
const donatedUpperTwoBands = ceilDiv(areaScale, 5n * (cutoff - 4n));
const laterDonatedLower = areaScale / (5n * (twiceCutoff + 4n));
// If height exactly equals 1/Q, even grant the possible tile R_(Q-1).
// Its column has height exactly 1/Q and therefore equals the tile area.
const equalityFitUpper = ceilDiv(areaScale, (cutoff - 1n) * cutoff);
const columnUpperNum = 1272n * (spareAreaUpper + donatedUpperTwoBands)
  - 48n * laterDonatedLower + 1000n * equalityFitUpper;
const columnUpperDen = 1000n * areaScale;
assert(columnUpperNum * unit ** 2n < seedArea * columnUpperDen);
console.log({
  // Multiples of 1/(cutoff*10^11). Even the equality-fit bonus is included.
  a0ExternalColumnsUpper: ceilDiv(columnUpperNum * cutoff * reportScale, columnUpperDen),
  seedAreaLower: seedArea * cutoff * reportScale / unit ** 2n
});
