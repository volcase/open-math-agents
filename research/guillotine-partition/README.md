# Can a panel saw always keep each original panel in at most two pieces?

Vol Case, with OpenAI Codex, constructed and verified the 37-panel example for Erel Segal-Halevi’s [Left to Solve problem mo-379390](https://lefttosolve.com/p/mo-379390). The [Lean theorems](lean/Results.lean) establish both the lower bound and a cutting plan that attains it. A [2004 theorem by Dumitrescu, Mitchell and Sharir](https://doi.org/10.1007/s00454-003-0729-3) already implies the negative answer to the original question.

**No.** The numbered 16 × 16 sheet in the [shop guide](panel-saw-guide.pdf) has 37 rectangular panels. Every complete guillotine sequence leaves at least one of them in three or more pieces. Three is the best possible maximum on this particular sheet. The guide gives a 54-cut sequence in which just panel 1 reaches three pieces. The result concerns the layout as drawn, with a zero-width saw line and no rearrangement before cutting.

The [exact panel coordinates](search/symmetric-37.json) use the order left, bottom, right, top. Panel numbers start at 1 in file order. The lower-left corner of the sheet is the origin.

## The author's example

Erel Segal-Halevi's drawing has five panels around a magenta center. Page 1 of the guide reproduces the colors, proportions, and cut order. We assigned proportional dimensions of 13 by 11 to the unscaled drawing. The five cuts, in order, are vertical at 3 across the sheet, horizontal at 3 across the right piece, horizontal at 8 across the left strip, vertical at 10 across the upper-right piece, and horizontal at 8 across the piece left of that last cut. Only cyan splits. Any vertical first cut crosses the interior of cyan or yellow. Any horizontal first cut crosses orange or green. Thus one original panel must split, and the drawing attains that bound. [Original question and figures](https://mathoverflow.net/questions/379390/approximating-a-general-rectangle-partition-by-a-guillotine-partition) · [Reconstructed dimensions and cuts](author_example.json) · [Formal cut tree](lean/AuthorExample.lean)

## What the literature already proves

On November 28, 2026 the live project brief listed the question at the formalization stage and reported no adopted Lean statement. The original MathOverflow question had zero posted answers. The crucial earlier result is Theorem 2.3 of Dumitrescu, Mitchell and Sharir (2004). The **published** theorem on page 214 covers every axis-parallel binary space partition, including cuts at arbitrary real coordinates. The authors define its size on page 208 as the number of positive-area fragments of the input objects. [Live project brief](https://lefttosolve.com/p/mo-379390/agent.txt) · [MathOverflow](https://mathoverflow.net/questions/379390) · [Published paper, pp. 208, 214–215](https://link.springer.com/content/pdf/10.1007/s00454-003-0729-3.pdf)

Here is the deduction for a completely paneled sheet. Use the paper's array of \(k^2\) marked unit squares. Enclose them in a rectangular sheet, mark every horizontal and vertical square-side coordinate, and put a filler panel in each grid cell outside the marked squares. Keep each marked square whole. Any complete cut tree for this tiling also separates all the marked squares. If a partition of the whole plane is required, four preliminary cuts around the sheet isolate it without touching a marked square's interior.

The lower bound in the paper's proof is \(k^2+(k-1)^2+(k-3)^2/3\) marked-square fragments. Taking \(k=11\) gives at least 243 fragments from 121 squares. If each had at most two pieces, there would be at most 242. Fillers cannot absorb this excess because the count already concerns the marked squares alone. This applies published work to the MathOverflow question. The separate 37-panel certificate below does not require the paper's theorem. [Theorem 2.3 and its finite bound](https://link.springer.com/content/pdf/10.1007/s00454-003-0729-3.pdf#page=8)

For a hand-checkable construction with explicit coordinates, the [geometric counting proof](theory/CountingProof.md) uses a larger staggered array. Its 961 small holes force 961 distinct splits near square sides. Each of 64 disjoint blocks forces a further split away from those sides. That makes 1,025 splits among 1,024 marked squares, so one square is split at least twice. This proof works directly with arbitrary real cut positions.

## Why the finite check covers every saw sequence

A **complete** tree starts at the whole sheet. Each internal node splits its current rectangle strictly between two opposite sides. Both children have positive area. Each terminal rectangle lies inside a single original panel. Saw passes on different current pieces can be interleaved in any order consistent with this tree.

**Rounding lemma.** On each axis, keep the ordered coordinates of the original panel sides and the outside edges. Apply a nondecreasing map to the *endpoints* of every rectangle in a hypothetical successful cut tree, rounding each coordinate down to the preceding retained coordinate. Each panel is fixed. A leaf contained in a panel remains contained in that panel. In a node whose image has positive area, its cut either still splits it into the images of the children, or coincides with an outside edge. In the latter case discard the zero-area child and keep the other child, whose image is the whole node. Induction gives a tree of genuine cuts on the retained lines. For each panel every surviving leaf comes from a distinct leaf of the original tree, so its piece count cannot increase. A retained line may run along a seam for part of its length and cross other panels elsewhere.

For a **prescribed first cut**, retain its coordinate as well. This keeps the first cut in place when checking the two children. Within an open interval between consecutive panel-edge coordinates, any proposed first position can be moved to the midpoint by a strictly increasing piecewise-linear change of that axis fixing all original edges. This is a bijection on cut trees with corresponding first positions, in both directions. Consequently the midpoint represents the entire interval. These arguments apply to real coordinates, including irrational ones.

**State of a workpiece.** Suppose every cut so far has respected the budget. An original panel meeting the interior of the current rectangle \(B\) has already been split exactly when it extends outside \(B\). If it extends outside, material from this panel lies on both sides of an earlier cut. If it is entirely inside, none of the cuts creating \(B\) divided it. Once a panel has been split, neither fragment may be cut through again.

**Recurrence.** Mark \(B\) finishable if it fits in one original panel, or if there is some internal horizontal or vertical retained line satisfying both conditions below.

1. Every panel whose interior meets both children is wholly contained in \(B\).
2. Both children are finishable.

Necessity follows by looking at the first cut of any finishing tree. For sufficiency, combine the two child trees under that cut. A panel shared by the children has just spent its single split and is protected on both sides. All other panels live in one child. Every child has smaller width or height on the finite grid, so the recurrence terminates. A certificate of failure therefore needs just one failing child for each legal cut at each failing node. [Readable JavaScript checker](search/check.cjs) · [Independent Python checker](verify.py) · [Lean definitions and soundness proof](lean/Guillotine.lean)

## Every possible first cut of the 37-panel sheet

The panel sides realize every integer coordinate from 0 through 16 along both axes. There are 15 internal grid positions and 16 open intervals per orientation, giving **62 classes** in all. The low side means left of a vertical cut or below a horizontal cut.

| First position, either orientation | Low side can finish | High side can finish |
|---|---|---|
| \(0<t\le7\) | Yes | No |
| \(7<t<9\) | No | No |
| \(9\le t<16\) | No | Yes |

The child verdicts include the fragments created by the first cut. No row has two successful sides. Page 3 of the guide shows one specific dead end, with four numbered panels that together block every possible next cut. The universality of the result follows from the recurrence and certificate. [Replay all 62 classes](search/first-cuts.cjs) · [Certificate](lean/Witness.lean)

## What was checked

| Check | Result |
|---|---|
| Exhaustive search of layouts on the 1 × 1, 2 × 2, 3 × 3 and 4 × 4 integer grids | All 1, 8, 322 and 70,878 respective layouts admit the two-piece budget. |
| Construction of the 37-panel layout | Starting with 73 panels cut from a staggered lattice, simultaneous slides of four rotated walls produced the 37 recorded rectangles. This search does not establish a minimum number of panels. |
| Partition of the sheet | Every panel has positive area. Their interiors are pairwise disjoint. Their union covers the closed sheet, including its boundary. |
| Two-piece budget | The Lean certificate covers all 30 integer first cuts and subsequent integer cuts. The monotone-map theorem transfers impossibility to all real cut trees. The independent scripts also classify the two sides after each of the 62 first-cut classes. |
| Three-piece plan | The Lean real-coordinate tree and independent replay of all 54 cuts give 55 terminal pieces. Twenty panels stay whole, 16 split once, and panel 1 splits twice, on cuts 2 and 6. [Checked cut tree and all 37 counts](lean/ShopPlan.lean) |

Lean 4.33.1 compiled all six modules against the pinned Mathlib revision. The certificate contains **1,222 losing workpieces**. Regenerating it from the JSON reproduced the checked Lean source byte for byte. The final theorem quantifies over every finite complete tree of real cuts and counts the positive-area terminal pieces of each original panel. The combined theorem also supplies a plan attaining the bound on that same layout. [Final theorems](lean/Results.lean)

The final Lean run exited with status 0 and printed the following axiom audit.

```text
'VolCase.Witness.everyPlanHasThreePieces' depends on axioms: [propext, Classical.choice, Quot.sound]
'VolCase.Witness.optimalWorstPanel' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Reproducing the checks

Run these from this folder with standard Python 3 and Node.js. The Python replay reads the saved cut list.

```sh
python verify.py
node search/grids.cjs 4
node search/symmetric-reduce.cjs
node search/first-cuts.cjs
```

The [Lean project](lean/lakefile.toml) pins Lean 4.33.1 and a Mathlib revision. With Elan and the project's Mathlib dependencies available, run these from the `lean` folder.

```sh
lake exe cache get
lake build
lake env lean Results.lean
```

The 37-panel data can be used to regenerate the certificate. In the `lean` folder run `python make_certificate.py ../search/symmetric-37.json Witness.lean`. The generator selects failed child rectangles. Lean checks the obligations for every cut independently of the generator. The [terminal-piece count](lean/LeafCounts.lean) counts positive-area leaves of an unrestricted cutting tree.

The original illustrations are Erel Segal-Halevi's [layout](https://i.sstatic.net/53DuJ.png) and [cut order](https://i.sstatic.net/OavJw.png), from the [CC BY-SA 4.0 post](https://mathoverflow.net/questions/379390). Page 1 of the guide is an attributed adaptation under the same [license](https://creativecommons.org/licenses/by-sa/4.0/).
