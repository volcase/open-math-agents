"use strict";
const {makeSolver}=require("./check.cjs");
const {skew}=require("./skew.cjs");
const initial=skew(4,24,24,10,10);
let seed=49814;
const N=24;
function rand() {seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed*2**-32;}
function options(panels) {
  const out=[];
  const index=new Map(panels.map((p,i)=>[p.join(),i]));
  const rotation=panels.map(([x,y,X,Y])=>index.get([N-Y,x,N-y,X].join()));
  if(rotation.includes(undefined)) throw Error("not rotation invariant");
  const levels=[...new Set(panels.flatMap(p=>[p[0],p[2]]))].sort((a,b)=>a-b);
  for(const at of levels.slice(1,-1)) {
    const sides=[];
    for(const [i,p] of panels.entries()) for(const k of [0,2]) {
      if(p[k]===at) sides.push({i,k,lo:p[1],hi:p[3]});
    }
    sides.sort((a,b)=>a.lo-b.lo);
    let start=0;
    while(start<sides.length) {
      let high=sides[start].hi,end=start+1;
      while(end<sides.length && sides[end].lo<high) {high=Math.max(high,sides[end].hi);end++;}
      const group=sides.slice(start,end);
      for(const direction of [-1,1]) {
        const opposite=group.filter(s=>s.k===(direction===1?0:2))
          .map(s=>panels[s.i][(s.k+2)%4]);
        if(!opposite.length) continue;
        const goal=direction===1 ? Math.min(...opposite) : Math.max(...opposite);
        const p=panels.map(r=>r.slice());
        for(const s of group) {
          let i=s.i,k=s.k,val=goal;
          for(let t=0;t<4;t++) {
            p[i][k]=val;if(k%2)val=N-val;
            i=rotation[i];k=(k+1)%4;
          }
        }
        const pp=p.filter(r=>r[0]<r[2] && r[1]<r[3]);
        if(pp.length<panels.length) out.push(pp);
      }
      start=end;
    }
  }
  return out;
}
let current=initial;
while(true) {
  const c=options(current).map(p=>({p,score:p.length+rand()*22})).sort((a,b)=>a.score-b.score);
  // A simultaneous movement of four rotationally related walls can make
  // their footprints overlap. In that case this movement is unavailable.
  const next=c.find(({p})=>{try{return !makeSolver(p).solve();}catch{return false;}});
  if(!next) break;
  current=next.p;
  console.log("After rotating wall slides:",current.length,"panels");
}
const coordinates=makeSolver(current).coordinates;
const normalized=current.map(r=>r.map((x,i)=>coordinates[i%2].indexOf(x)))
  .sort((a,b)=>a[1]-b[1] || a[0]-b[0]);
require("node:assert/strict").deepEqual(normalized,require("./symmetric-37.json").panels);
console.log("Reproduced symmetric-37.json");
