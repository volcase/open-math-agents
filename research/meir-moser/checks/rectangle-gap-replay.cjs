// Run with Node.js. All layout decisions and all inequality checks use integers.
// Coordinates of the exact replay are in units of 1/lcm(1,...,4096).
const assert = require("node:assert/strict");

function gcd(a, b) {
  while (b !== 0n) [a, b] = [b, a % b];
  return a;
}
function ceilDiv(a, b) { return (a + b - 1n) / b; }
function min(a, b) { return a < b ? a : b; }
function max(a, b) { return a > b ? a : b; }

const start = 4096n;
const grid = 720720000000n;
let unit = 1n;
for (let k = 2n; k <= start; ++k) unit = (unit / gcd(unit, k)) * k;

// Select boxes on the rounded grid, then replay each cut with the true sides.
const placed = [];
let boxes = [{a: grid, b: grid, exactA: unit, exactB: unit, x: 0n, y: 0n}];
for (let k = 1n; k < start; ++k) {
  const w = ceilDiv(grid, k), h = ceilDiv(grid, k + 1n);
  const exactW = unit / k, exactH = unit / (k + 1n);
  let selected = -1, smallest;
  for (let j = 0; j < boxes.length; ++j) {
    const {a, b} = boxes[j];
    if (a < w || b < h) continue;
    const area = a*b;
    if (selected < 0 || area < smallest) { selected = j; smallest = area; }
  }
  assert(selected >= 0);
  const {a, b, exactA, exactB, x, y} = boxes[selected];
  placed.push({x, y, width: exactW, height: exactH});
  boxes[selected] = boxes.at(-1);
  boxes.pop();
  const ax = a - w, by = b - h, exactX = exactA - exactW, exactY = exactB - exactH;
  assert(exactX >= 0n && exactY >= 0n);
  const children = ax*b >= by*a
    ? [[ax, b, exactX, exactB], [w, by, exactW, exactY]]
    : [[ax, h, exactX, exactH], [a, by, exactA, exactY]];
  for (const [index, [a, b, exactA, exactB]] of children.entries()) {
    if (a > 0n && b > 0n) boxes.push({a, b, exactA, exactB,
      x: index === 0 ? x + exactW : x, y: index === 1 ? y + exactH : y});
    else assert.equal(exactA * exactB, 0n);
  }
}

module.exports = { start, unit, boxes, placed, ceilDiv, min, max };
