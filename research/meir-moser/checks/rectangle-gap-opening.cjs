// Check whether smaller reserved rows leave enough accessible area for the
// intervening labels. Later tiles may cross every artificial chamber boundary.
const assert = require('node:assert/strict');
const {unit, placed, start, ceilDiv} = require('./rectangle-gap-replay.cjs');
const {buildSchedule, slotsThrough, indexOfSlot} = require('./rectangle-gap-rows.cjs');
const {opening, scan} = require('./rectangle-window-sweep.cjs');

function check(schedule, cutoff) {
  const D = 10n ** 12n;
  const obstacles = [];
  function addObstacle(x, y, widthNumerator, widthDenominator, heightNumerator, heightDenominator) {
    const left = ceilDiv(D * x, unit), bottom = ceilDiv(D * y, unit);
    const right = D * (x * widthDenominator + unit * widthNumerator) / (unit * widthDenominator);
    const top = D * (y * heightDenominator + unit * heightNumerator) / (unit * heightDenominator);
    if (left < right && bottom < top) obstacles.push([left, right, bottom, top].map(Number));
  }
  for (const t of placed) addObstacle(t.x, t.y, t.width, unit, t.height, unit);
  for (const job of schedule.jobs) {
    // Pack each row from the lower-left corner along the box's longer axis.
    // The solid inner rectangle remains occupied in every ordering of that row.
    const last = indexOfSlot(job.runs.at(-1)[1]);
    const {x, y, exactA, exactB} = job.box;
    if (exactA >= exactB) addObstacle(x, y, job.count, last, 1n, last + 1n);
    else addObstacle(x, y, 1n, last + 1n, job.count, last);
  }
  const side = Number(D);
  function unionArea(rects) {
    let area = 0n;
    scan(rects, side, side, (x, X, y, Y, inside) => {
      if (inside) area += BigInt(X - x) * BigInt(Y - y);
    });
    return area;
  }
  // Verify that the replay and the inner row rectangles have disjoint interiors.
  const sum = obstacles.reduce((a, [x, X, y, Y]) => a + BigInt(X - x) * BigInt(Y - y), 0n);
  assert.equal(unionArea(obstacles), sum);
  // Every interior point of a missing R_i, i < cutoff, is in a square of this
  // strictly smaller size with an open neighborhood of feasible anchors.
  const window = Number(D / cutoff) - 1;
  const accessible = unionArea(opening(obstacles, D, window, window));
  let demand = 0n, run = 0;
  for (let i = start; i < cutoff; ++i) {
    const slot = slotsThrough(i);
    while (run < schedule.runs.length && schedule.runs[run][1] < slot) ++run;
    if (run < schedule.runs.length && schedule.runs[run][0] <= slot && indexOfSlot(slot) === i) continue;
    demand += D * D / (i * (i + 1n));
  }
  return {cutoff: Number(cutoff), areaUnitsPerSquare: (D * D).toString(),
    accessibleAreaUpper: accessible.toString(), missingAreaLower: demand.toString(),
    impossible: demand > accessible};
}

if (require.main === module) {
  const profile = BigInt(process.argv[2] ?? 5);
  const schedule = buildSchedule(profile);
  for (const cutoff of process.argv.slice(3).length ? process.argv.slice(3) : [6500]) {
    console.log(check(schedule, BigInt(cutoff)));
  }
}
