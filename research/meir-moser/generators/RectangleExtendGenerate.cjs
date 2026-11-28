/* Generate a coordinate-free slicing certificate. The selection heuristic uses
   two queues. Lean recomputes every block's dimensions and its complete index mask. */
const fs = require('node:fs');
const count = Number(process.argv[2] || 16383);
if (!Number.isSafeInteger(count) || count < 1) throw new Error('Expected a positive tile count.');
const grid = 720720000000;

class Heap {
  constructor(key) { this.data = []; this.key = key; }
  push(item) {
    let i = this.data.length;
    this.data.push(item);
    while (i > 0) {
      const parent = Math.floor((i-1)/2);
      if (this.key(this.data[parent]) <= this.key(item)) break;
      this.data[i] = this.data[parent];
      i = parent;
    }
    this.data[i] = item;
  }
  pop() {
    const first = this.data[0], last = this.data.pop();
    if (!this.data.length) return first;
    let i = 0;
    while (2*i+1 < this.data.length) {
      let child = 2*i+1;
      if (child+1 < this.data.length && this.key(this.data[child+1]) < this.key(this.data[child])) child++;
      if (this.key(last) <= this.key(this.data[child])) break;
      this.data[i] = this.data[child];
      i = child;
    }
    this.data[i] = last;
    return first;
  }
}

const waiting = new Heap(box => box.ready);
const active = new Heap(box => box.area);
function enqueue(a, b, node) {
  if (!a || !b) return;
  const box = {a,b,node,ready:Math.max(Math.ceil(grid/a)-1, Math.ceil(grid/b)-2), area:a*b};
  waiting.push(box);
}
const root = {};
enqueue(grid,grid,root);
for (let i=0; i<count; i++) {
  while (waiting.data.length && waiting.data[0].ready <= i) active.push(waiting.pop());
  if (!active.data.length) throw Error('Could only place '+i);
  const {a,b,node} = active.pop();
  const w = Math.ceil(grid/(i+1)), h = Math.ceil(grid/(i+2));
  if (a < w || b < h) throw Error('Bad eligibility');
  const right={}, top={}, here={i};
  if ((a-w)*b >= (b-h)*a) {
    Object.assign(node,{axis:'x',l:{axis:'y',l:here,r:top},r:right});
    enqueue(a-w,b,right);
    enqueue(w,b-h,top);
  } else {
    Object.assign(node,{axis:'y',l:{axis:'x',l:here,r:right},r:top});
    enqueue(a-w,h,right);
    enqueue(a,b-h,top);
  }
}

// Delete empty leaves and group adjacent rows/columns before emitting source.
function prune(t) {
  if (t.i !== undefined) return t;
  if (!t.axis) return null;
  const l=prune(t.l), r=prune(t.r);
  return l && r ? {axis:t.axis,l,r} : l || r;
}
const groups=[];
let runs=0, runTiles=0;
function emitGroup(expression, size) {
  if (size <= 18) return {expression,size};
  const name='block'+groups.length;
  groups.push('private def '+name+' : Plan :=\n  '+expression+'\n');
  return {expression:name,size:1};
}
function encode(tree) {
  if (tree.i !== undefined) return {expression:'(.leaf '+tree.i+')',size:1};
  const axis=tree.axis, parts=[];
  function collect(t) {
    if (t.axis === axis) { collect(t.l); collect(t.r); }
    else parts.push(t);
  }
  collect(tree);
  const refs=[];
  for (let j=0; j<parts.length;) {
    let end=j+1;
    const start=parts[j].i;
    if (start !== undefined) while (end<parts.length && parts[end].i === start+end-j) end++;
    const len=end-j;
    if (len >= 3) {
      refs.push({expression:'(run .'+axis+' '+start+' '+(len-1)+')',size:1});
      runs++; runTiles+=len;
    } else {
      for (let k=j; k<end; k++) refs.push(encode(parts[k]));
    }
    j=end;
  }
  function balanced(lo,hi) {
    if (hi-lo === 1) return refs[lo];
    const mid=Math.floor((lo+hi)/2);
    const l=balanced(lo,mid),r=balanced(mid,hi);
    return emitGroup('(.'+axis+' '+l.expression+' '+r.expression+')',l.size+r.size+1);
  }
  return balanced(0,refs.length);
}

const rootExpr=encode(prune(root)).expression;
const exponent=Math.log2(count+1);
const extraImport=Number.isInteger(exponent) ? 'import RectangleStrip\n' : '';
const squareResult=Number.isInteger(exponent) ? `
/-- Attach the remaining shelves to the right and top edges of the exact-square prefix. -/
theorem square_after_${count} :
    ∃ c : Mathoverflow34145.Configuration, (∀ n, (c.rect n).toSet ⊆
      Set.Icc (0 : ℝ) (${count+2}/${count+1}) ×ˢ Set.Icc (0 : ℝ) (${count+2}/${count+1})) ∧ c.IsPacking := by
  have h : RectangleLimit.PrefixFits (2^${exponent}-1) := prefixes_through_${count} (by decide)
  convert RectangleStrip.square_of_dyadic_prefix ${exponent} h using 1
  norm_num
` : '';
const proof=`import RectangleExtend
${extraImport}
/-! A generated slicing layout. The leaves carry tile indices. A run places
consecutive indices along one axis. The kernel checks the full layout. -/

namespace RectangleExtend

${groups.join('\n')}
private def layout : Plan := ${rootExpr}

set_option maxRecDepth 140000 in
set_option maxHeartbeats 24000000 in
private theorem checks :
    layout.bounds.width ≤ grid ∧ layout.bounds.height ≤ grid ∧ layout.bounds.mask = 2^${count}-1 := by
  decide +kernel

theorem prefixes_through_${count} {n : ℕ} (hn : n ≤ ${count}) : RectangleLimit.PrefixFits n :=
  Plan.prefix checks hn
${squareResult}
end RectangleExtend
`;
fs.writeFileSync(process.argv[3] ?? ('RectangleExtend'+count+'.lean'),proof);
console.log({count,groups:groups.length,runs,runTiles,bytes:Buffer.byteLength(proof)});

