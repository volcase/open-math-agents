// Run: node rectangle-gap-second-generation.cjs [optional contiguous-prefix horizon] [--reuse]
// Adding --reuse opens the certified roof and end gaps of the second rows.
// Assign one row to every roof gap left by the 9,015,447 first-generation
// tiles from reserveRows(0n). All actual assignments and eligibility checks
// use integers. The approximate sort key only chooses the order of jobs.
const assert = require('node:assert/strict');
const {reserveRows, indexOfSlot} = require('./rectangle-gap-rows.cjs');
const {unit, ceilDiv} = require('./rectangle-gap-replay.cjs');
const schedule = reserveRows(0n);
const count = Number(schedule.total);
const sources = new Float64Array(count);
const rooms = new Uint16Array(count);
const order = new Uint32Array(count);
const opening = new Float64Array(count);
const scale = 10n ** 42n;
const heights = schedule.jobs.map(job => job.height * scale / unit);
let next = 0;
for (const [room, job] of schedule.jobs.entries()) {
  // Writing 1/H as q-p avoids cancellation when H is nearly 1/(i+1).
  const q = ceilDiv(unit, job.height);
  const p = Number((q * job.height - unit) * scale / job.height) / Number(scale);
  for (const [s, e] of job.runs) {
    for (let t = Number(s); t <= Number(e); t++) {
      const i = Math.ceil(5 * t / 4);
      sources[next] = i;
      rooms[next] = room;
      order[next] = next;
      opening[next] = (Number(q) - p) * (i + 1) / ((i + 1 - Number(q)) + p);
      next++;
    }
  }
}
assert.equal(next, count);
order.sort((a, b) => opening[a] - opening[b]);

// Calendar coordinate = number of indices through n unused in the first
// generation. After its last reservation the calendar is just a translation.
const intervals = schedule.runs.map(([s, e]) => [Number(s), Number(e)]);
const cumulative = [0];
for (const [s, e] of intervals) cumulative.push(cumulative.at(-1) + e - s + 1);
const lastOriginal = Number(indexOfSlot(schedule.previous));
const lastFree = BigInt(lastOriginal - count);
function freeThroughSmall(n) {
  const slot = Math.floor(4 * n / 5);
  let a = 0, b = intervals.length;
  while (a < b) {
    const m = (a + b) >>> 1;
    if (intervals[m][1] <= slot) a = m + 1;
    else b = m;
  }
  const partial = a < intervals.length ? Math.max(0, slot - intervals[a][0] + 1) : 0;
  return n - cumulative[a] - partial;
}
function freeThrough(n) {
  return n >= lastOriginal ? n - schedule.total : BigInt(freeThroughSmall(Number(n)));
}
function physical(free) {
  if (free > lastFree) return free + schedule.total;
  let a = Number(free), b = lastOriginal;
  while (a < b) {
    const m = Math.floor((a + b) / 2);
    if (freeThroughSmall(m) < Number(free)) a = m + 1;
    else b = m;
  }
  return BigInt(a);
}

// Build disjoint inner rectangles above the tiles and at the end of each
// second-generation row. The calendar visits the rows in physical order.
function gapCollector(horizon) {
  const {scaleExact, ceilingReciprocal, floorReciprocal} = require('./rectangle-gap-recycling.cjs');
  const lastDenominator = Number(horizon) + 1;
  const minSide = ceilingReciprocal(lastDenominator);
  const gaps = [];
  let range = 0;
  function visit(i, lo, den, firstFree, last, quota) {
    const height = Number(scaleExact * lo / den);
    if (height < minSide) return;
    const first = Number(physical(firstFree)), stop = Number(last);
    assert(Number.isSafeInteger(stop) && Number.isSafeInteger(4 * stop));
    let endWidth = floorReciprocal(Number(i)), counted = 0;
    for (let n = first; n <= stop; n++) {
      const slot = Math.floor(4 * n / 5);
      while (range < intervals.length && intervals[range][1] < slot) range++;
      // n is unavailable here iff its original four-in-five slot is reserved.
      if (n % 5 !== 1 && range < intervals.length && intervals[range][0] <= slot) continue;
      counted++;
      endWidth -= ceilingReciprocal(n);
      const roofHeight = height - ceilingReciprocal(n + 1);
      if (roofHeight >= minSide && n <= lastDenominator) {
        gaps.push([floorReciprocal(n), roofHeight, 'secondRoof']);
      }
    }
    assert.equal(BigInt(counted), quota);
    if (endWidth >= minSide) gaps.push([endWidth, height, 'secondEnd']);
  }
  return {gaps, visit};
}

function certify({horizon = 0n, onRow, reuse = false} = {}) {
  const horizonFree = freeThrough(horizon);
  const secondIntervals = [];
  const collector = reuse && horizon > 0n ? gapCollector(horizon) : undefined;
  let nextFree = 1n, assigned = 0n, firstPhysical, lastPhysical;
  for (const pos of order) {
    const i = BigInt(sources[pos]), j = i + 1n;
    const den = scale * j;
    // lo / den <= gap height <= hi / den, rounding only the original roof H.
    const lo = heights[rooms[pos]] * j - scale, hi = lo + j;
    assert(lo > 0n);
    const release = ceilDiv(den, lo);
    const quota = release / i;
    assert(quota > 0n);
    // Every assigned n >= release. Thus all tile heights fit and the sum
    // of widths <= quota/release <= 1/i, the precise width of this roof.
    const ready = freeThrough(release - 1n) + 1n;
    if (nextFree < ready) nextFree = ready;
    const firstFree = nextFree;
    firstPhysical ??= physical(nextFree);
    const prefixStart = nextFree <= horizonFree ? physical(nextFree) : undefined;
    nextFree += quota;
    lastPhysical = physical(nextFree - 1n);
    if (prefixStart !== undefined) {
      secondIntervals.push([Number(prefixStart), Number(lastPhysical < horizon ? lastPhysical : horizon)]);
    }
    assert(lastPhysical >= release);
    // The excess h - 1/(n+1) increases in n and 6.25/n^(5/4) decreases.
    // Its worst value occurs at the last label. The certified integer upper
    // bound on the fourth root makes this a conservative integer comparison.
    const n = lastPhysical, p = BigInt(Math.ceil(Number(n) ** 0.25)) + 1n;
    assert(p ** 4n >= n);
    const excess = hi * (n + 1n) - den;
    if (4n * excess * n * p >= 25n * den * (n + 1n)) {
      throw new Error(`Window test failed at source ${i}, release ${release}, last ${n}`);
    }
    if (onRow) onRow({source: i, room: rooms[pos], first: physical(firstFree), last: n,
      quota, firstFree, lastFree: nextFree - 1n, gapLo: lo, gapHi: hi, gapDen: den});
    if (collector && lo * (horizon + 1n) >= den) collector.visit(i, lo, den, firstFree, n, quota);
    assigned += quota;
  }
  const report = {secondGenerationRows: count, secondGenerationReservations: String(assigned),
    firstAssigned: String(firstPhysical), lastAssigned: String(lastPhysical)};
  if (horizon > 0n) {
    const {check} = require('./rectangle-gap-recycling.cjs');
    report.prefix = check(Number(horizon), 4096n, 0n, secondIntervals, collector?.gaps);
  }
  return report;
}
module.exports = {certify, schedule, physical, freeThrough};
if (require.main === module) {
  console.log(JSON.stringify(certify({horizon: BigInt(process.argv[2] ?? 0), reuse: process.argv.includes('--reuse')}), null, 2));
}
