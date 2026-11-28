// Upper-bound the area accessible to an axis-parallel shelf's common band,
// using the actual stored 4,095-piece placement and its physical free space.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const proof = fs.readFileSync(path.join(__dirname, '..', 'lean', 'RectangleFinite.lean'), 'utf8');
const D = BigInt(proof.match(/private def D : ℕ := (\d+)/)[1]);
const m = 4096n, n = 46n**3n;
const rects = [];
const indices = new Set();
for (const match of proof.matchAll(/\.leaf ⟨(\d+),(\d+),(\d+)⟩/g)) {
  const i = BigInt(match[1])+1n, x = BigInt(match[2]), y = BigInt(match[3]);
  assert(1n <= i && i < m && !indices.has(i)); indices.add(i);
  // Shrinking the obstacles to these inner closed rectangles can only enlarge
  // the region available to the remaining tiles.
  rects.push([x,x+D/i,y,y+D/(i+1n)].map(Number));
}
assert.equal(indices.size, Number(m-1n));
assert(D < BigInt(Number.MAX_SAFE_INTEGER));
// A test window must fit as a whole. Its anchor is its lower-left corner.
// Shrinking both window dimensions by a positive amount lets every interior
// point of an admissible band use an open set of anchors, even at exact fits.
const {scan, opening} = require('./rectangle-window-sweep.cjs');
const unit = D*D;
const ceilDiv=(a,b)=>(a+b-1n)/b;
const w=Number(45n*D/n)-1, h=Number(D/n)-1;
const horizontal=opening(rects,D,w,h), vertical=opening(rects,D,h,w);
let windowArea=0n;
scan(horizontal.concat(vertical),Number(D),Number(D),(a,b,c,d,inside)=>{
  if(inside)windowArea+=BigInt(b-a)*BigInt(d-c);
});

// Check the sweep independently on the input obstacles. Their interiors are
// disjoint, so their union has exactly the sum of their individual areas.
let scanned=0n;
scan(rects,Number(D),Number(D),(a,b,c,d,inside)=>{
  if(inside)scanned+=BigInt(b-a)*BigInt(d-c);
});
const removed=rects.reduce((sum,[a,b,c,d])=>sum+BigInt(b-a)*BigInt(d-c),0n);
assert.equal(scanned,removed);

// For j=16,...,45 partition [j³,(j+1)³) into rows of j pieces. Absorb the
// last extra piece into the last row. Each piece may be quarter-turned.
// With the pieces aligned along one straight edge, the whole row contains a
// band spanning its full base, up to height 1/(k+q) for row [k,k+q).
// Its base is at least j/(j+1)³ >= 45/n and its height at least 1/n.
// Every interior point of the band belongs to a test window held strictly
// inside the band. Thus the positive-area anchor slabs scanned above cover
// the band interiors, even when the original bands abut another rectangle.
const precision=10n**25n;
let capUpper=0n, next=m, rows=0;
for(let j=16n;j<46n;j++) {
  assert(j*n >= 45n*(j+1n)**3n);
  const end=(j+1n)**3n;
  for(let k=j**3n;k<end;) {
    let q=j;
    if(k+q+1n===end)q++;
    assert.equal(k,next);
    assert(k+q<=end);
    // Width and height of tile i are both <=1/i in either orientation.
    // Its area above the common band is <=(1/i)(1/i - 1/(k+q)).
    for(let i=k;i<k+q;i++) {
      capUpper+=ceilDiv(precision*(k+q-i),i*i*(k+q));
    }
    next=k+q;k=next;rows++;
  }
}
assert.equal(next,n);
// Telescoping TRUE tile areas gives 1/m-1/n, independent of all rounding.
// n times the band deficit is (n-m)/m - n*windowArea/unit.
const deficitNum=unit*(n-m)-windowArea*m*n, deficitDen=unit*m;
assert(deficitNum*precision > deficitDen*n*capUpper);
const scaled=n*capUpper;
const rigorousSlack=deficitNum*precision - deficitDen*scaled;
assert(rigorousSlack*1000n > 8n*deficitDen*precision);
const floorNine=(a,b)=>Number(a*1000000000n/b)/1e9;
const ceilNine=(a,b)=>Number(ceilDiv(a*1000000000n,b))/1e9;
console.log(JSON.stringify({prefix:Number(m-1n),lastTile:Number(n-1n),rows,
  coveredWindowsHorizontal:horizontal.length,coveredWindowsVertical:vertical.length,
  windowUnionAreaUpperBound:ceilNine(windowArea,unit),
  bandDeficitTimesCutoffLowerBound:floorNine(deficitNum,deficitDen),
  capAllowanceTimesCutoffUpperBound:ceilNine(scaled,precision),
  finalDeficitTimesCutoffLowerBound:floorNine(rigorousSlack,deficitDen*precision)}));
