// Exact checks for two fixed sets of old left/right and below/above relations.
// Run with: node rectangle-rearrangement-check.cjs
const assert = require('node:assert/strict');

// Row j records where each earlier tile lies relative to tile j+2.
// An unturned R_i has width 1/i and height 1/(i+1).
const earlierExample = {
  turned: [1, 2, 3, 4, 5, 6, 7, 9, 10],
  rows: ['R', 'RB', 'RBL', 'RBLB', 'RBBRR', 'RRARRA', 'RBBRRRB',
    'RRAAAAAA', 'RRAAAAAAA', 'RRAAAAAAAB'],
};

const example = {
  turned: [2, 3, 4, 5, 7, 12, 14, 15, 16, 17, 19, 23, 24],
  rows: ['B', 'BL', 'BLL', 'BRRR', 'BRRRB', 'BLBRBL', 'BLLBBLL',
    'BRRRBBRB', 'BLLBBLLLL', 'BLBBLBLRLR', 'BLLBLLLLLAA', 'BRBRBBRRRBRR',
    'BLBBBLLBLBLRL', 'BLBBBLLBLBLBLL', 'BLBBBBLBLRLRLAA', 'BLLBBBLBLBLBLLLL',
    'BLBBLLLBLRARARARA', 'BLBBBLLBLBLRLLRLRL', 'BLBRBLLRARABARRRRRA',
    'BRBRBBRRRRRBARRRRRRB', 'BLBBLLLBLRLBAAALRLABL', 'BLLBLBLBLRLBLAALRLABLL',
    'BRBRBBRRARRRLARRRRARLAA', 'BRRRBBRBARARARRRRRARLRRR',
    'BRBRBBRRARARLAARARRRLAALL', 'BLBBLBLBLRABLAARRRRBLRRLLB',
    'BRRBBBRRARABARRRARRRARARRRA', 'BRBRBBRRRRRRARARRRARAAARRRRR'],
};

function gcd(a, b) {
  return b === 0n ? a : gcd(b, a % b);
}

function readCase({turned, rows}) {
  const n = rows.length + 1;
  let unit = 1n;
  for (let d = 2n; d <= BigInt(n + 2); d++) unit = unit / gcd(unit, d) * d;
  const sizes = [[], []], edges = [[], []];
  for (let i = 0; i < n; i++) {
    const turn = Number(turned.includes(i + 1));
    sizes[0].push(unit / BigInt(i + 1 + turn));
    sizes[1].push(unit / BigInt(i + 2 - turn));
  }
  rows.forEach((row, index) => {
    const j = index + 1;
    assert.equal(row.length, j);
    [...row].forEach((direction, i) => {
      assert('LRBA'.includes(direction));
      const axis = 'LR'.includes(direction) ? 0 : 1;
      edges[axis].push('LB'.includes(direction) ? [i, j] : [j, i]);
    });
  });
  return {n, unit, sizes, edges};
}

function axisBounds(size, edges, unit) {
  const next = size.map(() => []), degree = size.map(() => 0);
  const early = size.map(() => 0n), late = size.map(s => unit - s);
  for (const [i, j] of edges) {
    next[i].push(j);
    degree[j]++;
  }
  const order = size.map((_, i) => i).filter(i => degree[i] === 0);
  for (let k = 0; k < order.length; k++) {
    const i = order[k];
    if (early[i] > late[i]) return null;
    for (const j of next[i]) {
      if (early[i] + size[i] > early[j]) early[j] = early[i] + size[i];
      if (--degree[j] === 0) order.push(j);
    }
  }
  if (order.length !== size.length) return null;
  for (const i of order.reverse()) {
    for (const j of next[i]) {
      if (late[j] - size[i] < late[i]) late[i] = late[j] - size[i];
    }
  }
  return {early, late};
}

// RectangleOrderInsertion.lean proves the endpoint test and the construction.
// Every successful numerical test also verifies the resulting coordinates directly.
function insert({n, unit, sizes, edges}) {
  const bounds = sizes.map((s, a) => axisBounds(s, edges[a], unit));
  if (bounds.includes(null)) return null;
  for (const turn of [0, 1]) {
    const tile = [unit / BigInt(n + 1 + turn), unit / BigInt(n + 2 - turn)];
    const events = bounds.map(({early}, a) => [...new Set([0n,
      ...early.map((x, i) => x + sizes[a][i]).filter(x => x + tile[a] <= unit)])]);
    for (const x of events[0]) {
      for (const y of events[1]) {
        const anchor = [x, y];
        const clear = sizes[0].every((_, i) => bounds.some(({early, late}, a) =>
          early[i] + sizes[a][i] <= anchor[a] || anchor[a] + tile[a] <= late[i]));
        if (!clear) continue;
        const pos = bounds.map(({early, late}, a) => early.map((z, i) =>
          z + sizes[a][i] <= anchor[a] ? z : late[i]).concat(anchor[a]));
        const side = sizes.map((s, a) => s.concat(tile[a]));
        for (let a = 0; a < 2; a++) {
          for (const [i, j] of edges[a]) assert(pos[a][i] + side[a][i] <= pos[a][j]);
          for (let i = 0; i <= n; i++) assert(0n <= pos[a][i] && pos[a][i] + side[a][i] <= unit);
        }
        for (let i = 0; i <= n; i++) {
          for (let j = 0; j < i; j++) {
            assert(pos.some((p, a) => p[i] + side[a][i] <= p[j] || p[j] + side[a][j] <= p[i]));
          }
        }
        return {anchor, turn};
      }
    }
  }
  return null;
}

function rotate(state, indices) {
  const sizes = state.sizes.map(s => s.slice());
  for (const i of indices) [sizes[0][i], sizes[1][i]] = [sizes[1][i], sizes[0][i]];
  return {...state, sizes};
}

assert(insert(readCase(earlierExample)), 'R12 should fit with every old relation intact');
const state = readCase(example);
assert(state.sizes.every((s, a) => axisBounds(s, state.edges[a], state.unit)));
assert.equal(insert(state), null);
let tested = 0;
for (let a = 0; a < 2; a++) {
  state.edges[a].forEach(([i, j], index) => {
    for (const [axis, from, to] of [[a, j, i], [1 - a, i, j], [1 - a, j, i]]) {
      const edges = state.edges.map(list => list.slice());
      edges[a].splice(index, 1);
      edges[axis].push([from, to]);
      assert.equal(insert({...state, edges}), null);
      tested++;
    }
  });
}
assert.equal(tested, 1218);
const repairs = [];
for (let i = 0; i < state.n; i++) {
  assert.equal(insert(rotate(state, [i])), null);
  for (let j = 0; j < i; j++) {
    if (insert(rotate(state, [i, j]))) repairs.push([j + 1, i + 1]);
  }
}
assert.deepEqual(repairs, [[10, 12]]);
console.log('R12 fits the earlier example with all old relations intact.');
console.log('R30: 1,218 single relation changes and 29 single turns fail.');
console.log('Of 406 two-tile turns, only turning R10 and R12 fits R30. Coordinates verified.');
