"use strict";
const {makeSolver}=require("./check.cjs");
// Crop an infinite packing of squares with lattice vectors (K,-1),(1,K).
function skew(K,W,H,ox,oy) {
  const panels=[];
  const occupied=Array.from({length:H},()=>new Uint8Array(W));
  const bound=Math.ceil((W+H+Math.abs(ox)+Math.abs(oy))/K)+3;
  for(let i=-bound;i<=bound;i++) for(let j=-bound;j<=bound;j++) {
    const x=K*i+j+ox, y=K*j-i+oy;
    const a=Math.max(x,0),b=Math.max(y,0),c=Math.min(x+K,W),d=Math.min(y+K,H);
    if(a>=c || b>=d) continue;
    panels.push([a,b,c,d]);
    for(let row=b;row<d;row++) occupied[row].fill(1,a,c);
  }
  for(let y=0;y<H;y++) for(let x=0;x<W;x++)
    if(!occupied[y][x]) panels.push([x,y,x+1,y+1]);
  return panels;
}
module.exports={skew};
if(require.main===module) {
  const start=Number(process.argv[2]||2),end=Number(process.argv[3]||12);
  for(let k=start;k<=end;k++) {
    const K=k+1;
    for(let offset=0;offset<K;offset++) {
      const panels=skew(K,K*k,K*k,offset,offset);
      const s=makeSolver(panels), answer=s.solve();
      console.log(k,K,offset,panels.length,answer,s.memo.size);
      if(!answer) {
        console.log("Counterexample: skew("+[K,K*k,K*k,offset,offset].join(", ")+")");
        process.exit(0);
      }
    }
  }
}
