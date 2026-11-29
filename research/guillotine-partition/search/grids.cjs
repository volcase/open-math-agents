"use strict";
const {makeSolver}=require("./check.cjs");
// The lowest unfilled row, then its leftmost unfilled cell, determines the
// lower-left corner of the next rectangle. Enumerate each tiling exactly once.
function enumerate(w,h) {
  const used=Array.from({length:h},()=>new Uint8Array(w));
  const panels=[],counts=Array(w*h+1).fill(0);
  function extend() {
    let y=0,x=-1;
    while(y<h && (x=used[y].indexOf(0))<0) y++;
    if(y===h) {
      counts[panels.length]++;
      if(!makeSolver(panels).solve()) throw Error("Counterexample: "+JSON.stringify(panels));
      return;
    }
    let xmax=w;
    for(let top=y+1;top<=h;top++) {
      for(let k=x;k<xmax;k++) if(used[top-1][k]) {xmax=k;break;}
      for(let right=x+1;right<=xmax;right++) {
        for(let k=y;k<top;k++) used[k].fill(1,x,right);
        panels.push([x,y,right,top]);
        extend();
        panels.pop();
        for(let k=y;k<top;k++) used[k].fill(0,x,right);
      }
    }
  }
  extend();
  return {w,h,counts,total:counts.reduce((a,b)=>a+b,0),failures:0};
}
if(require.main===module) {
  const n=Number(process.argv[2]||4);
  for(let i=1;i<=n;i++) console.log(JSON.stringify(enumerate(i,i)));
}
