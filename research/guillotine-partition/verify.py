"""Independently audit the two sheets and replay the cut lists. Standard Python 3."""

import argparse
import json
from collections import Counter
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def contains(outer, inner):
    return (outer[0] <= inner[0] and outer[1] <= inner[1]
            and outer[2] >= inner[2] and outer[3] >= inner[3])


def intersects(a, b):
    return (a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3])


def children(box, axis, at):
    assert box[axis] < at < box[axis + 2]
    low, high = list(box), list(box)
    low[axis + 2] = high[axis] = at
    return tuple(low), tuple(high)


def inspect(run):
    panels = [tuple(r) for r in run["panels"]]
    sheet = tuple(run["sheet"])
    for r in panels:
        assert contains(sheet, r) and r[0] < r[2] and r[1] < r[3]
    assert all(not intersects(r, s) for i, r in enumerate(panels) for s in panels[:i])
    area = lambda r: (r[2] - r[0]) * (r[3] - r[1])
    assert sum(map(area, panels)) == area(sheet)
    return sheet, panels


def replay(run):
    sheet, panels = inspect(run)
    live = {sheet}
    for box, direction, at in run["cuts"]:
        box = tuple(box)
        live.remove(box)
        live.update(children(box, "xy".index(direction), at))
    counts = Counter()
    for box in live:
        owners = [i for i, r in enumerate(panels, 1) if contains(r, box)]
        assert len(owners) == 1
        counts[owners[0]] += 1
    assert len(counts) == len(panels)
    return [counts[i] for i in range(1, len(panels) + 1)]


def verifier(run, extra=((), ())):
    sheet, panels = inspect(run)
    coords = [sorted({t for p in panels for t in (p[a], p[a + 2])} | set(extra[a]))
              for a in (0, 1)]
    infinity = 1000000000

    @lru_cache(None)
    def active(box):
        return tuple(i for i, r in enumerate(panels) if intersects(r, box))

    @lru_cache(None)
    def options(box):
        result = []
        for a in (0, 1):
            for t in coords[a]:
                if box[a] < t < box[a + 2]:
                    crossing = [i for i in active(box) if panels[i][a] < t < panels[i][a + 2]]
                    spent = tuple(i for i in crossing if not contains(box, panels[i]))
                    result.append((len(crossing), a, t, *children(box, a, t), spent))
        return sorted(result)

    def optimize(allow):
        # Among trees keeping every other panel in <=2 pieces, minimize
        # the final leaf count of one designated panel, then the total leaves.
        choices = {}

        @lru_cache(None)
        def evaluate(box):
            if len(active(box)) == 1:
                return int(allow in active(box)), 1
            best = (infinity, infinity)
            for _, a, t, lo, hi, spent in options(box):
                if any(i != allow for i in spent):
                    continue
                u = evaluate(lo)
                if u >= best:
                    continue
                v = evaluate(hi)
                value = (u[0] + v[0], u[1] + v[1])
                if value < best:
                    best = value
                    choices[box] = a, t, lo, hi
            return best

        def sequence(box):
            if box in choices:
                a, t, lo, hi = choices[box]
                yield [list(box), "xy"[a], t]
                yield from sequence(lo)
                yield from sequence(hi)

        score = evaluate(sheet)
        return score, list(sequence(sheet))

    @lru_cache(None)
    def feasible(box):
        return len(active(box)) == 1 or any(
            not spent and feasible(lo) and feasible(hi)
            for _, _, _, lo, hi, spent in options(box)
        )

    first_cuts = [
        {"axis": "xy"[a], "at": t, "low": feasible(lo), "high": feasible(hi)}
        for _, a, t, lo, hi, _ in sorted(options(sheet), key=lambda row: row[1:3])
    ]
    return feasible(sheet), first_cuts, optimize


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-plan", action="store_true", help="also regenerate a three-piece plan")
    parser.add_argument("--example-only", action="store_true")
    args = parser.parse_args()
    example = load(ROOT / "author_example.json")
    counts = replay(example)
    assert counts == [2, 1, 1, 1, 1]
    print("Original example:", dict(zip(example["names"], counts)))
    if args.example_only:
        return
    witness = {**load(ROOT / "search" / "symmetric-37.json"), "sheet": [0, 0, 16, 16]}
    possible, audit, optimize = verifier(witness)
    assert not possible and all(not (c["low"] and c["high"]) for c in audit)
    print(f'{len(witness["panels"])} panels. All {len(audit)} first cuts fail.')
    for a in "xy":
        print(a, [(c["at"], c["low"], c["high"]) for c in audit if c["axis"] == a])
    # A midpoint represents the entire open stripe. For a *prescribed* first
    # cut, subsequent rounding must fix that line as well as all panel sides.
    for axis in (0, 1):
        direction = "xy"[axis]
        for pos in range(16):
            mid = pos + 0.5
            extra = ([mid], []) if axis == 0 else ([], [mid])
            _, all_firsts, _ = verifier(witness, extra)
            check = next(c for c in all_firsts if c["axis"] == direction and c["at"] == mid)
            assert (check["low"], check["high"]) == (mid <= 7, mid >= 9)
    for check in audit:
        assert (check["low"], check["high"]) == (check["at"] <= 7, check["at"] >= 9)
    print("62 first-cut classes verified, including all 32 open coordinate intervals.")
    if args.build_plan:
        for i in range(len(witness["panels"])):
            score, cuts = optimize(i)
            if score[0] == 3:
                result = {"cuts": cuts, "three_piece_panel": i + 1}
                assert max(replay({**witness, **result})) == 3
                (ROOT / "three-piece-plan.json").write_text(json.dumps(result, indent=2) + "\n")
                break
    if (ROOT / "three-piece-plan.json").exists():
        plan = load(ROOT / "three-piece-plan.json")
        counts = replay({**witness, **plan})
        assert counts.count(3) == 1 and max(counts) == 3 and counts[plan["three_piece_panel"] - 1] == 3
        print(f'Fallback: {len(plan["cuts"])} cuts. P{plan["three_piece_panel"]} has 3 pieces.',
              dict(sorted(Counter(counts).items())))


if __name__ == "__main__":
    main()
