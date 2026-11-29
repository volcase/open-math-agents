"use strict";
const fs=require("node:fs"), path=require("node:path");
const {makeSolver}=require("./check.cjs");
let seed=Number(process.argv[2] || 44171);
function random(n) {
  seed=(Math.imul(seed,1664525)+1013904223)>>>0;
  return Math.floor(seed*2**-32*n);
}
function shuffle(items) {
  for(let i=items.length-1;i>0;i--) {
    const j=random(i+1);
    [items[i],items[j]]=[items[j],items[i]];
  }
  return items;
}
function report(panels,description) {
  const s=makeSolver(panels);
  const answer=s.solve();
  if (!answer) {
    const file=path.join(__dirname,"candidate-"+panels.length+"-"+seed+".json");
    fs.writeFileSync(file,JSON.stringify({description,panels},null,2));
    console.log("FAILURE",panels.length,s.memo.size,file);
    process.exit(0);
  }
}
function windmill([x,y,X,Y],cw,irregular) {
  const a=irregular ? x+1+random(Math.floor((X-x-2)/2)) : Math.floor((2*x+X)/3);
  const b=irregular ? X-1-random(Math.floor((X-x-2)/2)) : Math.ceil((x+2*X)/3);
  const c=irregular ? y+1+random(Math.floor((Y-y-2)/2)) : Math.floor((2*y+Y)/3);
  const d=irregular ? Y-1-random(Math.floor((Y-y-2)/2)) : Math.ceil((y+2*Y)/3);
  return cw ? [[x,y,b,c],[b,y,X,d],[a,d,X,Y],[x,c,a,Y],[a,c,b,d]] :
              [[x,y,a,d],[a,y,X,c],[b,c,X,Y],[x,d,b,Y],[a,c,b,d]];
}
function randomWindmills(depth,irregular) {
  let panels=[[0,0,3**(depth+3),3**(depth+3)]];
  for(let d=0;d<depth;d++) {
    panels=panels.flatMap(p=>!d || (random(100)<75 && p[2]-p[0]>=3 && p[3]-p[1]>=3) ?
      windmill(p,random(2),irregular) : [p]);
  }
  return panels;
}
function bars(n) {
  const grid=Array.from({length:n},()=>Array(n).fill(false));
  const panels=[];
  const cells=shuffle(Array.from({length:n*n},(_,i)=>i));
  for(const cell of cells) {
    const x=cell%n,y=Math.floor(cell/n);
    if(grid[x][y]) continue;
    const horiz=random(2);
    let a=x,b=y,c=x+1,d=y+1;
    if(horiz) {
      while(a>0 && !grid[a-1][y]) a--;
      while(c<n && !grid[c][y]) c++;
    } else {
      while(b>0 && !grid[x][b-1]) b--;
      while(d<n && !grid[x][d]) d++;
    }
    panels.push([a,b,c,d]);
    for(let i=a;i<c;i++) for(let j=b;j<d;j++) grid[i][j]=true;
  }
  return panels;
}
const mode=process.argv[3] || "pinwheel";
const count=Number(process.argv[4] || 1000), size=Number(process.argv[5] || 3);
for(let i=0;i<count;i++) {
  const panels=mode==="bars" ? bars(size) : randomWindmills(size,mode==="irregular");
  report(panels,[mode,size,i,seed]);
  if (i%1000===999) console.log(mode,i+1);
}
console.log("all succeeded",mode,size,count);
