// Integer-coordinate sweep for rectangle unions and feasible window anchors.
function scan(rectangles, width, height, run) {
  const coord = axis => [...new Set([0,axis===0?width:height,
    ...rectangles.flatMap(r=>r.slice(axis,axis+2))])].sort((a,b)=>a-b);
  const xv=coord(0), yv=coord(2);
  const ix=new Map(xv.map((a,i)=>[a,i])), iy=new Map(yv.map((a,i)=>[a,i]));
  const add=Array.from({length:yv.length},()=>[]), d=new Int32Array(xv.length);
  for(const [x0,x1,y0,y1] of rectangles) {
    const a=ix.get(x0),b=ix.get(x1);
    add[iy.get(y0)].push([a,b,1]);add[iy.get(y1)].push([a,b,-1]);
  }
  for(let y=0;y+1<yv.length;y++) {
    for(const [a,b,sg] of add[y]){d[a]+=sg;d[b]-=sg;}
    let count=0, first=0, was;
    for(let x=0;x<xv.length;x++) {
      count+=d[x];
      const on=count>0;
      if (was!==on || x===xv.length-1) {
        if (x>first) run(xv[first],xv[x],yv[y],yv[y+1],was);
        first=x;was=on;
      }
    }
  }
}
function opening(rects,D,w,h) {
  const xmax=Number(D)-w, ymax=Number(D)-h;
  // The open anchor rectangle (a-w,b) × (c-h,d) is forbidden by obstacle
  // [a,b] × [c,d]. Between successive critical coordinates membership is
  // constant. Every feasible open anchor cell sweeps out [a,b+w] × [c,d+h].
  // Using the closures of those swept cells enlarges their union at edges.
  const forbidden=rects.map(([a,b,c,d])=>[Math.max(0,a-w),Math.min(xmax,b),
    Math.max(0,c-h),Math.min(ymax,d)]).filter(([a,b,c,d])=>a<b&&c<d);
  const runs=[], byRange=new Map();
  scan(forbidden,xmax,ymax,(a,b,c,d,blocked)=>{
    if(blocked)return;
    const key=a+','+b, prev=byRange.get(key);
    if(prev && prev[3]===c+h){prev[3]=d+h;return;}
    const region=[a,b+w,c,d+h];runs.push(region);byRange.set(key,region);
  });
  return runs;
}
module.exports = {scan, opening};
