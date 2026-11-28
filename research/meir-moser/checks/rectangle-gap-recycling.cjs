// Run: node rectangle-gap-recycling.cjs [last label] [eligibility cutoff] [lower coefficient].
// A finite packing witness. Each split below is local to one genuinely free rectangle.
const assert = require('node:assert/strict');
const {unit, start} = require('./rectangle-gap-replay.cjs');
const {reserveRows, indexOfSlot} = require('./rectangle-gap-rows.cjs');

// Every dimension used for fitting is an integer in units of 10^-14. Products
// of two dimensions are used only to choose among legal placements.
const scale = 100_000_000_000_000;
const scaleExact = BigInt(scale);
const inside = length => Number(length * scaleExact / unit);
function ceilingReciprocal(denominator) {
  const q = Math.ceil(scale / denominator);
  assert(Number.isSafeInteger(q * denominator) && (q - 1) * denominator < scale && scale <= q * denominator);
  return q;
}
function floorReciprocal(denominator) {
  const q = Math.floor(scale / denominator);
  assert(Number.isSafeInteger((q + 1) * denominator) && q * denominator <= scale && scale < (q + 1) * denominator);
  return q;
}

class MinHeap {
  constructor(key) { this.items = []; this.key = key; }
  get first() { return this.items[0]; }
  push(value) {
    const a = this.items;
    let i = a.length;
    while (i > 0) {
      const parent = Math.floor((i - 1) / 2);
      if (this.key(a[parent]) <= this.key(value)) break;
      a[i] = a[parent];
      i = parent;
    }
    a[i] = value;
  }
  pop() {
    const a = this.items, first = a[0], last = a.pop();
    if (a.length > 0) {
      let i = 0;
      while (2 * i + 1 < a.length) {
        let child = 2 * i + 1;
        if (child + 1 < a.length && this.key(a[child + 1]) < this.key(a[child])) child++;
        if (this.key(last) <= this.key(a[child])) break;
        a[i] = a[child];
        i = child;
      }
      a[i] = last;
    }
    return first;
  }
}

function check(lastLabel, cutoff, lowerCoefficient, secondGeneration, secondGaps = []) {
  assert(Number.isSafeInteger(lastLabel) && lastLabel >= Number(start) && lastLabel < 1_000_000_000);
  const schedule = reserveRows(lowerCoefficient, cutoff);
  const pending = new MinHeap(box => box.release), available = new MinHeap(box => box.a * box.b);
  const reserved = new Uint8Array(lastLabel + 1);
  const placed = {primary: 0, roof: 0, end: 0, secondRoof: 0, secondEnd: 0}, direct = {...placed};
  const firstUse = {};

  function insert(a, b, origin, pristine) {
    if (a <= 0 || b <= 0) return;
    // Sorting axes is a rigid quarter-turn of the local coordinate frame.
    if (a < b) [a, b] = [b, a];
    const release = Math.max(ceilingReciprocal(a), ceilingReciprocal(b) - 1);
    if (release <= lastLabel) pending.push({a, b, release, origin, pristine});
  }

  for (const {width, height} of schedule.primary) insert(inside(width), inside(height), 'primary', true);
  for (const job of schedule.jobs) {
    const height = inside(job.height);
    let endWidth = inside(job.width);
    // When the row is too short to fit even the last tile's shorter side,
    // its end cannot be used in this run.
    const useEnd = height >= ceilingReciprocal(lastLabel + 1);
    for (const [startSlot, endSlot] of job.runs) {
      const hi = useEnd ? Number(endSlot) : Math.min(Number(endSlot), Math.floor(4 * lastLabel / 5));
      for (let t = Number(startSlot); t <= hi; t++) {
        const i = Math.ceil(5 * t / 4);
        assert(Number.isSafeInteger(5 * t));
        if (useEnd) endWidth -= ceilingReciprocal(i);
        if (i > lastLabel) continue;
        assert.equal(reserved[i], 0);
        reserved[i] = 1;
        // Each roof starts at the exact left edge of its own tile in the
        // preassigned row. It keeps a width <= 1/i and height <= H - 1/(i+1).
        if (!secondGeneration) insert(floorReciprocal(i), height - ceilingReciprocal(i + 1), 'roof', true);
      }
    }
    if (useEnd) insert(endWidth, height, 'end', true);
  }
  // Each such interval is full in the combined calendar: every label is
  // either taken by the first generation or reserved by the second one.
  if (secondGeneration) {
    for (const [a, b] of secondGeneration) reserved.fill(1, a, Math.min(lastLabel + 1, b + 1));
  }
  for (const [a, b, kind] of secondGaps) insert(a, b, kind, true);
  let i = Number(start), prefixReserved = 0;
  for (; i <= lastLabel; i++) {
    if (reserved[i]) { prefixReserved++; continue; }
    while (pending.first && pending.first.release <= i) available.push(pending.pop());
    if (!available.first) break;
    const box = available.pop(), a = box.a, b = box.b;
    let w = ceilingReciprocal(i), h = ceilingReciprocal(i + 1);
    assert(a >= w && b >= h);
    // These are the two guillotine partitions around a tile in the lower
    // left corner, for each legal orientation. The ordering only breaks ties.
    const choices = [];
    for (let direction = 0; direction < 2; direction++) {
      if (w <= a && h <= b) {
        const x = a - w, y = b - h;
        choices.push({score: Math.max(x * b, w * y), children: [[x, b], [w, y]]});
        choices.push({score: Math.max(a * y, x * h), children: [[a, y], [x, h]]});
      }
      [w, h] = [h, w];
    }
    choices.sort((left, right) => right.score - left.score);
    for (const [width, height] of choices[0].children) insert(width, height, box.origin, false);
    placed[box.origin]++;
    if (box.pristine) direct[box.origin]++;
    firstUse[box.origin] ??= i;
  }
  assert.equal(prefixReserved + Object.values(placed).reduce((n, v) => n + v, 0), i - Number(start));
  return {lastLabel, cutoff: Number(cutoff), lowerCoefficient: Number(lowerCoefficient),
    unreservedChambers: schedule.primary.length, reservedRows: schedule.jobs.length,
    reservedLabels: Number(schedule.total), largestReservedLabel: Number(indexOfSlot(schedule.previous)),
    consecutiveThrough: i - 1, prefixReserved, placedByOrigin: placed,
    distinctInitialChambersUsedByOrigin: direct, firstUseByOrigin: firstUse, firstRoofUse: firstUse.roof ?? null};
}

if (require.main === module) {
  const result = check(Number(process.argv[2] ?? 5000000), BigInt(process.argv[3] ?? start), BigInt(process.argv[4] ?? 0));
  console.log(JSON.stringify(result, null, 2));
}
module.exports = {check, scaleExact, ceilingReciprocal, floorReciprocal};
