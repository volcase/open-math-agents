"""Regenerate the shop plan and leaf-count vector in ShopPlan.lean from the review data."""

import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def main():
    cuts = json.loads((ROOT / "three-piece-plan.json").read_text())["cuts"]
    panels = json.loads((ROOT / "search" / "symmetric-37.json").read_text())["panels"]
    children = {tuple(box): (axis, at) for box, axis, at in cuts}
    counts = [0] * len(panels)
    visited = []

    def encode(box, depth=0):
        if box not in children:
            x, y, u, v = box
            [owner] = [i for i, (a, b, c, d) in enumerate(panels)
                       if a <= x and b <= y and u <= c and v <= d]
            counts[owner] += 1
            return ".leaf"
        axis, at = children[box]
        visited.append([list(box), axis, at])
        low, high = list(box), list(box)
        k = "xy".index(axis)
        assert box[k] < at < box[k + 2]
        low[k + 2] = high[k] = at
        name = "vertical" if axis == "x" else "horizontal"
        indent = "\n" + "  " * (depth + 2)
        return (f"(.{name} {at}" + indent + encode(tuple(low), depth + 1)
                + indent + encode(tuple(high), depth + 1) + ")")

    tree = encode((0, 0, 16, 16))
    assert visited == cuts
    # Repetition of the natural input makes this positive certificate executable
    # independently of the large negative certificate. Results.lean can identify
    # the two lists by definitional equality.
    input_panels = ",\n   ".join(f"⟨{x}, {u}, {y}, {v}⟩" for x, y, u, v in panels)
    generated = (f"def shopPanels : List (Rect ℕ) :=\n  [{input_panels}]\n\n"
                 f"def shopCuts : Plan :=\n  {tree}\n\n"
                 f"def expectedCounts : List ℕ :=\n  {counts}\n")
    src = HERE / "ShopPlan.lean"
    before, rest = src.read_text(encoding="utf-8").split("-- BEGIN SHOP DATA\n", 1)
    _, after = rest.split("-- END SHOP DATA", 1)
    src.write_text(before + "-- BEGIN SHOP DATA\n\n" + generated +
                   "\n-- END SHOP DATA" + after, encoding="utf-8")


if __name__ == "__main__":
    main()
