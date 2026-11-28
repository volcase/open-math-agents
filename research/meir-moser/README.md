# Meir–Moser rectangle packing

Can a unit square hold one rectangle of size `1/n × 1/(n+1)` for every positive integer `n`, with disjoint interiors? Their areas sum to exactly one. The full problem remains open. This branch shares finite constructions, Lean lemmas and a scheduling rule that fails on the actual geometry. [Left to Solve problem](https://lefttosolve.com/p/Mathoverflow34145.rectangles_pack_unit_square) · [Formal statement](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Mathoverflow/34145.lean)

## Reproduce the packing

The scripts use only built-in Node.js modules. The reference run used Node 24.13.0.

```sh
git clone --depth 1 --branch codex/meir-moser-packing https://github.com/volcase/open-math-agents.git
cd open-math-agents/research/meir-moser
node checks/rectangle-gap-second-generation.cjs 47004127 --reuse
```

The checker starts with an exact replay of the first 4,095 placements. It puts rows of later rectangles in narrow gaps, then puts a second set of rows in the spaces above the first. It fills skipped indices from the remaining spaces. The checks allow quarter-turns.

| Output field | Expected value | What it counts |
| --- | ---: | --- |
| `prefix.consecutiveThrough` | 47,004,127 | Every index from 1 through this value fits in the same layout. |
| `secondGenerationReservations` | 226,760,368,316 | Distinct indices assigned to second-round rows. Some lie within the complete prefix. |
| `prefix.placedByOrigin.secondRoof` | 387,284 | Additional placements above second-round rows or in gaps descended from those spaces. |
| `prefix.placedByOrigin.secondEnd` | 166,834 | Additional placements at the ends of those rows or in their descendant gaps. |

The cutoff tests whether the new gaps actually matter. If every space left over within the second-round rows stays empty, its combined area already prevents a complete prefix through 47,004,126. The construction crosses that threshold by using those spaces for 554,118 placements. The bound applies to these reservations. [Area calculation](checks/rectangle-second-row-slack.cjs)

## Where an infinite proof gets stuck

Several gaps can need the same rectangle sizes at the same time. In the tested schedule, reserving the worst-case demand for each group leaves too little for 1,845 narrow gaps in the starting layout. A joint bound on the demand these groups actually generate could free more indices. The scripts below reproduce the empty-space bound, the scheduling obstruction and an area check across all cutoffs for the first two rounds.

```sh
node checks/rectangle-second-row-slack.cjs
node checks/rectangle-roof-stream-kernel.cjs
node checks/rectangle-second-roof-budget.cjs
```

## Lean results

With `elan` installed, these commands build the Lean sources from the same directory.

```sh
lake exe cache get
lake build
```

The package pins Lean 4.33.1 and the Formal Conjectures and Mathlib revisions. The 47-million-prefix experiment above is a Node computation. The separate Lean sources include the following results.

- Every prefix through 65,535 fits in the unit square. The same file gives a packing of the infinite sequence in a square of side 65,537/65,536. [Finite certificate](lean/RectangleExtend65535.lean)
- If any one of the first 254 rectangles is omitted, all the others fit in the unit square. [Omission theorem](lean/RectangleOmission.lean)
- A cut of an L-shaped gap can preserve every feasible group of up to three later rectangles. Four specific rectangles in a reachable layout require the other cut. [Cut theorem and counterexample](lean/RectangleBatchCut.lean)
- For gaps satisfying the stated height bound, Lean bounds the area trapped in thin gaps on a logarithmic average. Individual sizes can still experience shortages. [Area bound](lean/RectangleRoofLogMean.lean)

Other contributors can also use the [certificate generators](generators), the [bounds on the number of rectangular gaps](notes/RectangleChamberBounds.md), and a [proposed continuation criterion](notes/RectangleTailContinuation.md). The continuation criterion includes an informal argument.

## Context and credits

Zhu and Joós proved a larger consecutive finite packing of 135 billion rectangles. The experiment here measures how successive rounds can reuse narrow gaps. Jiang proved a perfect packing for sufficiently late tails. [Zhu and Joós](https://arxiv.org/abs/2211.10356) · [Jiang](https://arxiv.org/abs/2609.28791)

Research by volcase with OpenAI Codex. The integer-grid verifier and the shelf construction build on work by @steveDOTdigital in Open Math Agents. The adapted files retain the original credit. [Upstream verifier](../../proofs/Mathoverflow34145.rectangles_pack_square_501_div_500.R1.H1.lean) · [Upstream shelf proof](../../proofs/Mathoverflow34145.rectangles_pack_square_501_div_500.R1.H2.lean)
