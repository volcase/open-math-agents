// Bound, at every prefix n, the area committed to higher labels or in
// chambers that cannot fit R_n after two generations of row reservations.
const assert = require('node:assert/strict');
const {certify, schedule} = require('./rectangle-gap-second-generation.cjs');
const {unit, ceilDiv} = require('./rectangle-gap-replay.cjs');
const {indexOfSlot} = require('./rectangle-gap-rows.cjs');
const D = 10n ** 50n;
const cuts = [4095n];
while (cuts.at(-1) < D) cuts.push(cuts.at(-1) * 103n / 100n + 1n);
const bounds = [0, 1, 2].map(() => cuts.map(() => 0n));

function after(n) {
  let lo = 0, hi = cuts.length;
  while (lo < hi) {
    const mid = Math.floor((lo + hi) / 2);
    if (cuts[mid] <= n) lo = mid + 1;
    else hi = mid;
  }
  return lo;
}
function add(power, begin, end, value) {
  if (end <= begin || value <= 0n) return;
  bounds[power][begin] += value;
  bounds[power][end] -= value;
}
function box(wLo, wHi, hLo, hHi) {
  if (wHi === 0n || hHi === 0n) return;
  assert(wLo > 0n && hLo > 0n);
  const [s,l] = wLo < hLo ? [wLo,hLo] : [hLo,wLo];
  const a = (D-1n)/s-1n, b = (D-1n)/l;
  add(0, 0, after(a>b?a:b), ceilDiv(wHi*hHi,D));
}
const length = x => [x*D/unit, ceilDiv(x*D,unit)];
for (const p of schedule.primary) box(...length(p.width), ...length(p.height));
for (const job of schedule.jobs) {
  const [hLo,hHi] = length(job.height);
  let [endLo,endHi] = length(job.width);
  for (const [s,e] of job.runs) {
    for (let t=s; t<=e; t++) {
      const i=indexOfSlot(t);
      add(0,0,after(i-1n),ceilDiv(D,i*(i+1n)));
      endLo -= ceilDiv(D, i);
      endHi -= D/i;
    }
  }
  if (job.count === 1n && job.width*indexOfSlot(job.runs[0][0]) === unit) continue;
  box(endLo,endHi,hLo,hHi);
}

certify({onRow({source:i,first:a,last:b,quota:q,gapLo,gapHi,gapDen}) {
  const start = after(b-1n);
  // Before the last tile is placed, charge even the entire source chamber.
  const sourceArea = ceilDiv(D*gapHi,i*gapDen);
  add(0,0,start,sourceArea);
  const hLo=D*gapLo/gapDen, hHi=ceilDiv(D*gapHi,gapDen);
  // Widths are at most 1/(a+j) <= 1/a-j/[a(a+q-1)] and at least
  // 1/(b-j) >= 1/b+j/b², summing j from 0 to q-1.
  const endLo = D/i - ceilDiv(D*q,a) + D*q*(q-1n)/(2n*a*(a+q-1n));
  const endHi = ceilDiv(D,i) - D*q/b - D*q*(q-1n)/(2n*b*b);
  assert(endLo>0n && hLo>0n && endLo<=endHi);
  const s=endLo<hLo?endLo:hLo, l=endLo<hLo?hLo:endLo;
  const u=(D-1n)/s-1n, v=(D-1n)/l;
  add(0,start,after(u>v?u:v),ceilDiv(endHi*hHi,D));
  // For n>=b every roof has width >=1/n. Only its height can prevent fit.
  const gLo=gapLo*(a+1n)-gapDen, gHi=gapHi*(b+1n)-gapDen;
  assert(gLo>0n);
  const roofLast=(gapDen*(a+1n)-1n)/gLo-1n;
  const stop=after(roofLast);
  if (stop<=start) return;
  const allRoofs=ceilDiv(D*q*gHi,a*gapDen*(b+1n));
  // At cutoff t=1/(n+1), eligible thin heights are in (0,t), spaced
  // at least 1/(b+1)^2 apart. Summing backwards from t bounds their
  // sum by t + integral_0^t x*(b+1)^2 dx. Each roof has width <=1/a.
  const linear=ceilDiv(D,a), quadratic=ceilDiv(D*(b+1n)**2n,2n*a);
  // Both bounds hold everywhere. An approximate crossover only chooses
  // which valid estimate to use on each bin.
  const crossing = Math.ceil(Math.sqrt(Number(quadratic)/Number(allRoofs)));
  const mid=Math.max(start,Math.min(stop,after(BigInt(crossing))));
  add(0,start,mid,allRoofs);
  add(1,mid,stop,linear);
  add(2,mid,stop,quadratic);
}});

const sums=[0n,0n,0n];
let worst=0n, worstBin=0;
for (let j=0;j<cuts.length-1;j++) {
  for (let k=0;k<3;k++) sums[k]+=bounds[k][j];
  const t=cuts[j]+1n;
  const area = sums[0]+ceilDiv(sums[1],t)+ceilDiv(sums[2],t*t);
  const fraction=area*cuts[j+1];
  if (fraction>worst) {worst=fraction; worstBin=j;}
}
// Beyond the largest knot every reserved label has occurred and every
// positive-area chamber passes both dimension tests.
for (let k=0;k<3;k++) assert.equal(sums[k]+bounds[k].at(-1),0n);
assert(1000n*worst < 683n*D);
console.log({bins: cuts.length-1, worstBin:[String(cuts[worstBin]),String(cuts[worstBin+1]-1n)],
  worstFractionRoundedUpToMillionths: String(ceilDiv(worst*1000000n,D))});
