// Find the first prefix whose rounded tiles use more than a square grid's area.
// R_n uses ceil(grid/n) by ceil(grid/(n+1)) cells, starting at n = 1.
// Usage: node rectangle-grid-area.cjs [positive integer grid side]
const grid = BigInt(process.argv[2] ?? "720720000000");
if (grid < 1n) throw new RangeError("The grid side must be positive.");

// floor((grid-1)/index) is one less than the rounded side. For a positive
// quotient q it stays constant through index floor((grid-1)/q).
const numerator = grid - 1n;
let first = 1n;
let remaining = grid * grid;
while (true) {
  const widthQuotient = numerator / first;
  const heightQuotient = numerator / (first + 1n);
  const area = (widthQuotient + 1n) * (heightQuotient + 1n);
  const affordable = remaining / area;
  const firstTooLarge = first + affordable;
  let last = firstTooLarge;
  if (widthQuotient > 0n) {
    const end = numerator / widthQuotient;
    if (end < last) last = end;
  }
  if (heightQuotient > 0n) {
    const end = numerator / heightQuotient - 1n;
    if (end < last) last = end;
  }
  if (last === firstTooLarge) {
    const cellsBefore = remaining - affordable * area;
    console.log(`Grid side: ${grid}`);
    console.log(`First prefix over capacity: ${firstTooLarge}`);
    console.log(`Unused cells at preceding prefix: ${cellsBefore}`);
    console.log(`Excess cells at first impossible prefix: ${area - cellsBefore}`);
    break;
  }
  remaining -= (last - first + 1n) * area;
  first = last + 1n;
}
