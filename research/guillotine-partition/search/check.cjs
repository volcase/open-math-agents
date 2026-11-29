/* Every rectangle is [left,bottom,right,top], in Cartesian coordinates. */
"use strict";
const fs = require("node:fs");

function validate(panels) {
  if (panels.length === 0) throw Error("empty layout");
  for (const [a,b,c,d] of panels) {
    if (![a,b,c,d].every(Number.isSafeInteger) || a >= c || b >= d) {
      throw Error("expected integer coordinates and positive-area panels");
    }
  }
  const box = [Math.min(...panels.map(r=>r[0])), Math.min(...panels.map(r=>r[1])),
               Math.max(...panels.map(r=>r[2])), Math.max(...panels.map(r=>r[3]))];
  let area = 0;
  for (let i=0; i<panels.length; i++) {
    const [a,b,c,d] = panels[i];
    area += (c-a)*(d-b);
    for (let j=0; j<i; j++) {
      const [x,y,z,w] = panels[j];
      if (a<z && x<c && b<w && y<d) throw Error("overlap");
    }
  }
  if (area !== (box[2]-box[0])*(box[3]-box[1])) throw Error("gap");
  return box;
}

function makeSolver(panels) {
  const root = validate(panels);
  const coordinates = [0,1].map(axis=>
    [...new Set(panels.flatMap(p=>[p[axis],p[axis+2]]))].sort((a,b)=>a-b));
  const memo = new Map();
  function analyze(window) {
    const [a,b,c,d] = window;
    const hits = panels.filter(p=>p[0]<c && a<p[2] && p[1]<d && b<p[3]);
    // If a surviving panel also occupies area outside this window, some
    // ancestor cut split it. A second cut through this fragment would make
    // a third piece. Every whole panel in the window has its one split left.
    const damaged = hits.filter(p=>p[0]<a || p[1]<b || p[2]>c || p[3]>d);
    const cuts = [];
    for (const axis of [0,1]) {
      for (const at of coordinates[axis]) {
        if (at<=window[axis] || at>=window[axis+2]) continue;
        if (damaged.some(p=>p[axis]<at && at<p[axis+2])) continue;
        const low=window.slice(), high=window.slice();
        low[axis+2]=high[axis]=at;
        const split=hits.filter(p=>p[axis]<at && at<p[axis+2]).length;
        cuts.push({axis,at,low,high,split});
      }
    }
    // Test cuts that split fewer intact panels first. Sorting affects time
    // only; the recurrence still tries every eligible coordinate.
    cuts.sort((p,q)=>p.split-q.split);
    return {hits,cuts};
  }
  function solve(window=root) {
    const k=window.join(",");
    if (memo.has(k)) return memo.get(k);
    const {hits,cuts}=analyze(window);
    // Both children must succeed. A panel spanning the cut is already
    // clipped in both children, so the independent calls agree on its budget.
    const answer=hits.length<=1 || cuts.some(c=>solve(c.low) && solve(c.high));
    memo.set(k,answer);
    return answer;
  }
  return {root,coordinates,memo,analyze,solve};
}

module.exports={validate,makeSolver};
if (require.main===module) {
  const data = JSON.parse(fs.readFileSync(process.argv[2],"utf8"));
  const solver=makeSolver(data.panels || data);
  const possible=solver.solve();
  const firstCuts=solver.analyze(solver.root).cuts.map(({axis,at,low,high})=>
    ({axis:axis===0?"x":"y",at,low:solver.solve(low),high:solver.solve(high)}));
  console.log(JSON.stringify({possible,firstCuts,states:solver.memo.size},null,2));
}
