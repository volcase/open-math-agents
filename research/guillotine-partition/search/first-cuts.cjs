"use strict";
const assert=require("node:assert/strict");
const {makeSolver}=require("./check.cjs");
const {panels}=require("./symmetric-37.json");

// A first cut in each open unit interval is represented by its midpoint.
// Increasing piecewise-linear maps of that axis send any other member to
// the midpoint while fixing all of the original panel edges.
for(const axis of [0,1]) {
  console.log(axis===0 ? "Vertical first cuts (left, right)" : "Horizontal first cuts (below, above)");
  for(let twice=1;twice<32;twice++) {
    const at=twice/2, solver=makeSolver(panels);
    const low=solver.root.slice(),high=solver.root.slice();
    low[axis+2]=high[axis]=at;
    // The prescribed first cut is a boundary of each child's own grid.
    if(!Number.isInteger(at)) solver.coordinates[axis].push(at);
    const results=[solver.solve(low),solver.solve(high)];
    assert.deepEqual(results,[at<=7,at>=9]);
    console.log(at, ...results);
  }
}
