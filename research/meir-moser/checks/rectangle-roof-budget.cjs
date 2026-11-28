// Bound the area already committed to future labels and the area of initial
// roof, row-end and primary chambers too small to fit R_n, for every n >= 4095.
// This certificate covers the first reserved rows, before any subsequent cuts.
const assert = require('node:assert/strict');
const {unit, start, ceilDiv} = require('./rectangle-gap-replay.cjs');
const {reserveRows, indexOfSlot} = require('./rectangle-gap-rows.cjs');

const grid = 10n ** 32n;
const areaUnit = grid * grid;
const bins = [start - 1n];
while (bins.at(-1) <= grid) bins.push(bins.at(-1) * 103n / 100n + 1n);
const totals = bins.map(() => 0n);

// A contribution with last possible index m is counted for every bin whose
// start is <= m, including its whole last bin. Accumulate from right to left.
function charge(m, areaUpper) {
  let lo = 0, hi = bins.length;
  while (lo < hi) {
    const mid = Math.floor((lo + hi) / 2);
    if (bins[mid] <= m) lo = mid + 1;
    else hi = mid;
  }
  if (lo > 0) totals[lo - 1] += areaUpper;
}

function chamber(wLo, wHi, hLo, hHi) {
  if (wHi === 0n || hHi === 0n) return;
  assert(wLo > 0n && hLo > 0n && wLo <= wHi && hLo <= hHi);
  const [short, long] = wLo < hLo ? [wLo, hLo] : [hLo, wLo];
  // Either orientation is allowed. At n the room passes the fit test if
  // short*(n+1) >= grid and long*n >= grid. Both expressions are monotone.
  const shortLast = (grid - 1n) / short - 1n;
  const longLast = (grid - 1n) / long;
  charge(shortLast > longLast ? shortLast : longLast, wHi * hHi);
}

function bounds(x) {
  return [x * grid / unit, ceilDiv(x * grid, unit)];
}

const schedule = reserveRows(0n);
for (const p of schedule.primary) chamber(...bounds(p.width), ...bounds(p.height));
for (const job of schedule.jobs) {
  const [wLo, wHi] = bounds(job.width), [hLo, hHi] = bounds(job.height);
  let endLo = wLo, endHi = wHi;
  for (const [s, e] of job.runs) {
    for (let t = s; t <= e; t++) {
      const i = indexOfSlot(t);
      const tileWLo = grid / i, tileWHi = ceilDiv(grid, i);
      const tileHLo = grid / (i + 1n), tileHHi = ceilDiv(grid, i + 1n);
      charge(i - 1n, tileWHi * tileHHi);
      chamber(tileWLo, tileWHi, hLo - tileHHi, hHi - tileHLo);
      endLo -= tileWHi;
      endHi -= tileWLo;
    }
  }
  // A one-tile row can occupy the full width exactly even when the grid
  // enclosures of its two identical widths differ by one mesh unit.
  if (job.count === 1n && job.width * indexOfSlot(job.runs[0][0]) === unit) continue;
  chamber(endLo, endHi, hLo, hHi);
}

let active = 0n, worst = 0n, worstBin = 0;
assert.equal(totals.at(-1), 0n);
for (let j = bins.length - 2; j >= 0; j--) {
  active += totals[j];
  // n+1 <= bins[j+1] on this entire interval.
  const scaled = active * bins[j+1];
  assert(10n * scaled < 7n * areaUnit);
  if (scaled > worst) { worst = scaled; worstBin = j; }
}
console.log({
  allIndicesFrom: Number(bins[0]), reservedRows: schedule.jobs.length,
  reservedTiles: Number(schedule.total), binsChecked: bins.length - 1,
  worstBin: [bins[worstBin].toString(), (bins[worstBin+1] - 1n).toString()],
  worstFractionRoundedUpToMillionths: Number(ceilDiv(worst * 1000000n, areaUnit))
});
