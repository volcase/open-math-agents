// Reserve one full-width row of distinct harmonic tiles in each initial gap
// eligible for the specified height window. Run with node rectangle-gap-rows.cjs [5 or 1].
const assert = require('node:assert/strict');
const { start, unit, boxes, ceilDiv, min, max } = require('./rectangle-gap-replay.cjs');

// Eligible labels satisfy A/i^(5/4) <= H - 1/(i+1) < (25/4)/i^(5/4).
// H is exactly height/unit. Fourth powers avoid irrational arithmetic.
function firstAtOrBelow(height, a, b) {
  function atOrBelow(i) {
    const excess = height * (i + 1n) - unit;
    return excess > 0n && (b * excess) ** 4n * i ** 5n >= (a * unit * (i + 1n)) ** 4n;
  }
  // An approximate starting bracket only. Exact monotone comparisons certify both ends.
  const approximateHeight = Number(height * 10n ** 24n / unit) / 1e24;
  let lo = 1, hi = 1;
  const value = i => 1 / (i + 1) + Number(a) / (Number(b) * i ** 1.25);
  while (value(hi) > approximateHeight) hi *= 2;
  while (lo < hi) {
    const middle = Math.floor((lo + hi) / 2);
    if (value(middle) > approximateHeight) lo = middle + 1;
    else hi = middle;
  }
  assert(Number.isSafeInteger(lo));
  let i = BigInt(lo);
  while (!atOrBelow(i)) i++;
  while (i > 1n && atOrBelow(i - 1n)) i--;
  return i;
}

// Only four indices in each group of five are available to these rows.
// The other indices remain available for future work.
const slotsThrough = i => 4n * i / 5n;
const indexOfSlot = t => ceilDiv(5n * t, 4n);
function reserveRows(lowerCoefficient, primaryBefore = start) {
  const jobs = [], primary = [];
  for (const box of boxes) {
    const width = max(box.exactA, box.exactB), height = min(box.exactA, box.exactB);
    const first = firstAtOrBelow(height, lowerCoefficient, 1n);
    if (first < primaryBefore) {
      primary.push({box, width, height});
      continue;
    }
    const last = firstAtOrBelow(height, 25n, 4n) - 1n;
    const count = width * first / unit;
    assert(count > 0n && first <= last);
    assert(count * unit <= width * first && width * first < (count + 1n) * unit);
    jobs.push({box, width, height, first, last, count, left: count, used: 0n, runs: [],
      release: slotsThrough(first - 1n) + 1n, deadline: slotsThrough(last)});
  }
  jobs.sort((a, b) => a.release < b.release ? -1 : a.release > b.release ? 1 : 0);

  // Emit runs of consecutive available slots. Every job's physical row can be
  // laid side by side; sum widths <= count/first <= W and every height fits.
  let active = [], j = 0, now = 0n, firstAssigned, previous = 0n, total = 0n;
  const runs = [];
  while (j < jobs.length || active.length) {
    if (!active.length) now = max(now, jobs[j].release);
    while (j < jobs.length && jobs[j].release <= now) active.push(jobs[j++]);
    active.sort((a, b) => a.deadline < b.deadline ? -1 : a.deadline > b.deadline ? 1 : 0);
    const job = active[0];
    let end = min(now + job.left - 1n, job.deadline);
    if (j < jobs.length) end = min(end, jobs[j].release - 1n);
    assert(now <= end && previous < now);
    const firstLabel = indexOfSlot(now), lastLabel = indexOfSlot(end);
    assert(job.first <= firstLabel && lastLabel <= job.last);
    firstAssigned ??= firstLabel;
    runs.push([now, end]);
    job.runs.push([now, end]);
    const length = end - now + 1n;
    job.left -= length;
    job.used += length;
    total += length;
    previous = end;
    now = end + 1n;
    if (job.left === 0n) active.shift();
  }
  assert(jobs.every(job => job.used === job.count));
  return {jobs, primary, runs, firstAssigned, previous, total};
}

function buildSchedule(lowerCoefficient) {
  const {jobs, primary, runs, firstAssigned, previous, total} = reserveRows(lowerCoefficient);
  assert.equal(primary.length, 1);
  assert.equal(jobs.length, 4085);
  // Rigorous area bounds in units of 10^-18. In each short run all actual
  // tile areas lie between the areas at its smallest and largest label.
  const scale = 10n ** 18n;
  let lower = 0n, upper = 0n;
  for (const [s, e] of runs) {
    for (let t = s; t <= e; t += 256n) {
      const u = min(t + 255n, e), k = u - t + 1n;
      const i = indexOfSlot(t), l = indexOfSlot(u);
      lower += scale * k / (l * (l + 1n));
      upper += ceilDiv(scale * k, i * (i + 1n));
    }
  }
  const {width: W, height: H} = primary[0];
  const firstMissingNumerator = firstAssigned - start;
  const firstMissingDenominator = start * firstAssigned;
  const earlyAreaExceedsPrimary = firstMissingNumerator * unit ** 2n > firstMissingDenominator * W * H;
  // Pack missing labels in the primary in increasing order. Rounding the tiles
  // upward and the chamber downward gives genuine coordinates on a finite grid.
  const primaryWidth = W * scale / unit, primaryHeight = H * scale / unit;
  let range = 0, x = 0n, y = 0n, rowHeight = 0n, primaryCount = 0n, stalledAt = start;
  for (;; stalledAt++) {
    const slot = slotsThrough(stalledAt);
    while (range < runs.length && runs[range][1] < slot) range++;
    if (indexOfSlot(slot) === stalledAt && range < runs.length && runs[range][0] <= slot) continue;
    const w = ceilDiv(scale, stalledAt), h = ceilDiv(scale, stalledAt + 1n);
    if (x + w > primaryWidth) {
      y += rowHeight;
      x = 0n;
    }
    if (x === 0n) rowHeight = h;
    if (y + h > primaryHeight) break;
    assert(x + w <= primaryWidth && h <= rowHeight);
    x += w;
    primaryCount++;
  }
  assert(stalledAt > firstAssigned);
  const report = {
    assignedRooms: jobs.length, distinctReservedTiles: Number(total),
    firstAssigned: Number(firstAssigned), lastAssigned: Number(indexOfSlot(previous)),
    fractionOfRemainingArea: [Number(start * lower) / 1e18, Number(start * upper) / 1e18],
    earlyUnassignedArea: Number(scale * firstMissingNumerator / firstMissingDenominator) / 1e18,
    primaryArea: Number(scale * W * H / unit ** 2n) / 1e18, earlyAreaExceedsPrimary,
    additionalMissingTilesInPrimary: Number(primaryCount), consecutiveThrough: Number(stalledAt - 1n)
  };
  return {jobs, primary, runs, report};
}

const schedule = buildSchedule(require.main === module ? BigInt(process.argv[2] ?? 5) : 5n);
module.exports = {...schedule, buildSchedule, reserveRows, slotsThrough, indexOfSlot};
if (require.main === module) console.log(JSON.stringify(schedule.report, null, 2));
