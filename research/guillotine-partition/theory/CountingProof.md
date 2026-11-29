# A hand proof that some panel must split twice

This construction uses 1,024 marked squares. We will count 1,025 distinct splits among them. A *split* counts one original square fragment divided by one saw pass. A single long pass can therefore split several squares. The saw may choose any real position at every step.

## The layout

For each pair of integers $0\le i,j<32$, put down a square of side 100 with lower-left corner

$$ (100i+j,\;100j-i). $$

The squares have disjoint interiors. A difference of at least two in column indices separates their horizontal spans, and a difference of at least two in row indices separates their vertical spans. Immediate horizontal or vertical neighbors touch along a side. For diagonal neighbors one coordinate differs by 101.

Enclose the squares in the sheet $[0,3231]\times[-31,3200]$. Use all square-edge coordinates to mark a grid. Leave the marked squares intact and use each elementary grid cell outside them as a filler panel. This completes a rectangular tiling.

We will repeatedly use one observation. If an open box contains material from two different panels, some cut must eventually enter its interior. Before the first such cut the box interior lies in a single current workpiece. Consequently this first cut crosses the entire open box in its chosen direction.

## Each of 961 holes forces a split near a side

Each group of four neighboring squares surrounds a unit hole. Its lower-left corner is $(100i+j-1,\;100j-i)$ for $1\le i,j\le31$. Translate this corner to the origin. Close to the hole $[0,1]^2$, the four squares occupy the following regions. Inside each square draw the indicated mark.

| Square | Region near the hole | Mark inside the square |
|---|---|---|
| Southwest | $x\le0,\ y\le1$ | Vertical at $x=-0.1$, from $y=-0.2$ to $0.9$ |
| Southeast | $x\ge0,\ y\le0$ | Horizontal at $y=-0.1$, from $x=0.1$ to $1.2$ |
| Northwest | $x\le1,\ y\ge1$ | Horizontal at $y=1.1$, from $x=-0.2$ to $0.9$ |
| Northeast | $x\ge1,\ y\ge0$ | Vertical at $x=1.1$, from $y=0.1$ to $1.2$ |

Consider the first cut entering the interior of $[-0.2,1.2]^2$. A vertical cut crosses the interior of a horizontal mark, because the two open horizontal spans $(-0.2,0.9)$ and $(0.1,1.2)$ cover $(-0.2,1.2)$. The vertical marks give the same conclusion for a horizontal cut. Charge one split of the square containing a transversely crossed mark to this hole.

Different holes receive different splits. For a given square, its two horizontal marks lie at opposite ends of its horizontal span, within 1.2 units of the respective vertical side. A given vertical cut can hit at most one of them. Likewise its two vertical marks have disjoint vertical spans, each within 1.2 units of a horizontal side. Boundary squares have fewer marks. Thus there are at least $31^2=961$ distinct splits, each within 1.2 units of a parallel side of the marked square.

## Each of 64 blocks forces a split away from both sides

Group the squares into $8\times8$ disjoint blocks, each containing $4\times4$ marked squares. In each block translate the lower-left corner of its square with local indices $(0,0)$ to the origin. The same coordinate formula now holds for $0\le i,j<4$.

Consider the first cut entering the interior of $[25,375]^2$ in this block.

* **Vertical cut at $x=t$.** In row 0, all vertical sides are at multiples of 100. In row 3 they are at multiples of 100 plus 3. The two sets are separated by at least 3. Since $2(1.2)<3$, at least one of these rows has every vertical side more than 1.2 from $t$. Both rows cover the entire horizontal span of the box. In the selected row $j$, the square containing $t$ has vertical midpoint $100j-i+50$, strictly between 25 and 375. The cut therefore splits that square at a distance greater than 1.2 from either vertical side.
* **Horizontal cut at $y=t$.** Use columns 0 and 3. Their horizontal sides lie at multiples of 100 and at multiples of 100 minus 3. Both columns cover the vertical span of the box. In the selected column the horizontal midpoint $100i+j+50$ lies strictly between 25 and 375. The cut splits a square farther than 1.2 from either horizontal side.

These 64 splits belong to different squares because the blocks share no squares. Their distances from the parallel sides prevent any of them from being among the 961 splits already charged.

## Conclusion

Every completed job makes at least $961+64=1025$ splits among 1,024 marked squares. One square is split at least twice and ends in at least three pieces. No restriction on the first cut, its coordinate, or the order of later cuts was used.

The staggered-square arrangement and the distinction between junction and interior cuts follow Dumitrescu, Mitchell and Sharir. Their Theorem 2.3 gives a sharper fragment bound for this type of construction. [Published paper, pp. 214–216](https://link.springer.com/content/pdf/10.1007/s00454-003-0729-3.pdf#page=8)
