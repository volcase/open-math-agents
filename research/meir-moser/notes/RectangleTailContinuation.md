# A continuation criterion for reciprocal rectangles

Let \(R_i\) have sides \(1/i\) and \(1/(i+1)\). Here is a sufficient condition on the entire free region after placing \(R_1,\ldots,R_{m-1}\). It allows arbitrarily many rectangular components of arbitrary aspect ratio. The argument adapts Yu Jiang's late-tail construction. Its new geometric estimates are given below. The multibox extension is a paper argument and has not been verified in Lean. [Jiang, *Packing Tails of Reciprocal Rectangles into Squares of Equal Area*](https://arxiv.org/html/2609.28791v1)

**Criterion.** Let \(m\ge 10^{1000}\). Suppose a finite collection of closed, axis-parallel rectangles \(B_j\), with pairwise disjoint interiors, has total area \(1/m\). Write their sides as \(w_j\le h_j\). If

\[
P_0=\sum_j(w_j+h_j)\le 10^{-7},
\]

then Jiang's construction, with the modification below, packs every \(R_i\), \(i\ge m\), into these rectangles, with pairwise disjoint interiors. Their union is covered up to an area-zero set. If the boxes fit in the unit square and their interiors avoid the already placed prefix, the combined packing proves the full Meir–Moser statement.

## Choosing a box for the next row

The companion file `RectangleTailBudget.lean` verifies the semiperimeter change, its telescoping sum, the finite-family area bound and the resulting existence of a sufficiently wide box. It uses Lean 4.33.1.

Treat each \(B_j\) as a primary rectangle. Start with the waiting-job and reservation lists empty. For the next main row, choose the primary with the largest shorter side \(w\), breaking ties by its initial index. Cut the row as a full strip of width \(w\) and height \(H\) from the end of its longer side \(h\). Its primary remainder has sides \(w,h-H\). Thus every main cut decreases total primary semiperimeter by exactly \(H\), even when the shorter side changes direction. Other operations leave the primaries alone. Throughout any finite successful history, including the next main cut whenever it fits,

\[
\sum_{\text{main cuts}}H\le P_0.
\]

Write \(A\) for the sum of current primary areas and \(P\) for their current summed semiperimeter. At the cursor \(N\), \(A\le 1/N\) by telescoping the areas of the placed tiles. Also \(A=\sum_j w_jh_j\le w\sum_jh_j\le wP_0\), while \(w^2\le A\). Hence

\[
A/P_0\le w\le N^{-1/2}.
\]

## Closing the induction

Jiang bounds two endpoint accounts. One is the accumulated heights of the cuts creating endpoints. The other is the sum of the semiperimeters of all endpoint children ever created. Corollary 3.3 bounds each account by 125 times the sum of the heights of main and principal-gap rows. A principal-gap row has a unique source index \(i\ge m\) and height at most \(1.1i^{-5/4}\). Section 13 bounds the sum of their heights by \(6m^{-1/4}\). Including a proposed next row, each account is therefore bounded by

\[
125(P_0+6m^{-1/4}) < 5\cdot10^{-5}=\Pi/2.
\]

Here \(\Pi=10^{-4}\). For a proposed main cut, first establish the fit below using the state *before* the cut. Its height can then be charged against the available primary semiperimeter. [Jiang, §§3, 7 and 13](https://arxiv.org/html/2609.28791v1)

At cursor \(N\), the four components of free area in §7 are the primary regions, waiting principal gaps, waiting endpoints and reserved future tiles. Replacing the area of one primary by \(A\) preserves the identity. Lemmas 6.1 and 7.1 and the endpoint bound give, prior to a first failure and with valid load and bin certificates,

\[
A\ \ge\ (1-d-\Pi-20N^{-1/4})/N\ >\ 0.12/N,
\quad d=(1+\log(1.1))/(5/4)<0.877.
\]

Initially \(A=1/m\). At each subsequent valid state the chosen width satisfies \(w>1.2\cdot10^6/N\). Consequently the first rectangle fits after allowing the endpoint reserve \(N^{-5/4}/4\). The sampled row height \(H\le 1.5/N\) is less than \(w/2\le h/2\). This establishes fit and the endpoint account bound together by induction. It also removes any need to control primary aspect ratios. [Jiang, §§5–7 and §13, condition 4](https://arxiv.org/html/2609.28791v1)

## Dependence of the allocation estimates on row size

The changed width may yield fewer than order \(\sqrt N\) main indices in a row. Jiang uses the original lower bound to count main rows in dyadic intervals for the endpoint accounts. The exact semiperimeter identity supplies those accounts here. The other properties used downstream have the following justifications.

- The next complete bin supplies at least \(0.02N^{-7/20}>N^{-1/2}\) of main widths. Thus the original greedy rule still stops in the current or next bin. The span of selected indices is at most \(3N^{13/20}\). The endpoint remainder is between \(N^{-5/4}/4\) and that reserve plus the width of the next main tile. These facts use the upper width bound, the positive first-tile fit, and the maximality of the selected group. Section 5 derives the principal-gap profile and endpoint bounds from these facts.
- Each selected group is determined before its random row height is queried. Section 8.7 bounds the load of a single query by counting all eligible integer positions, an upper bound valid for a smaller group. Its predictable mean is charged against the weights of its own positions. These position sets are disjoint. The resulting probability estimate is uniform in the number of queries.
- Quotas, permutations, inherited rows, source-index windows and the revelation schedule in §§4 and 8–11 retain their original definitions. The initial inherited pool is empty. Choosing the box by its current side lengths is a deterministic operation on the past history, so reveals no future random mark. The main-row look-ahead and the bound on the span of reserved indices remain valid by the first bullet. There are finitely many primary boxes, and each choice is one finite deterministic operation.

With these substitutions, the finite-horizon probability bound of §§11 and 13 supplies a packing for each terminal index \(L\). To pass to an infinite packing, give each tile a discrete label specifying its containing box, besides its corner and orientation. There are finitely many labels and all boxes lie in a common compact rectangle. Containment in the labeled box and pairwise interior disjointness are closed conditions. The nested finite-prefix argument of §12 now applies. The covered area is \(\sum_{i=m}^\infty(1/i-1/(i+1))=1/m\). [Jiang, §§8.7, 10–13](https://arxiv.org/html/2609.28791v1)

## Comparison with the computed prefix

Zhu and Joós directly computed a packing through \(10^{11}\). Their largest free box then had both sides about \(1.889\cdot10^{-6}\) and occupied about 35.68% of the remaining area. They obtained the \(1.35\cdot10^{11}\) bound by fitting another batch into that box. For **any** family of free rectangles of total area \(1/m\), \(P_0\ge 2/\sqrt m\) by the arithmetic–geometric mean inequality. At \(m=135{,}000{,}000{,}001\) this lower bound alone exceeds \(5.4\cdot10^{-6}\), already above the sufficient budget. Also, Jiang's stated interval for sampling a main-row height has width \(0.1-200N^{-1/10}\), which is positive only for \(N>2000^{10}=1.024\cdot10^{33}\). The computed prefix therefore cannot initialize the stated construction at its published cutoff. Extending the ratio table would require a proof controlling subsequent packings. [Zhu and Joós, §§2.1–2.2](https://arxiv.org/html/2211.10356v1) · [Jiang, §§5 and 13](https://arxiv.org/html/2609.28791v1)

The missing certificate is an actual unit-square placement of the first \(m-1\) rectangles, for some \(m\ge 10^{1000}\), with a residual rectangular decomposition satisfying the stated semiperimeter bound.
