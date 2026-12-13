"""Apply only the f-e=1 manuscript exclusion on top of the frozen census."""
from collections import Counter, defaultdict
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "global"))
from criterion import census, decision
from check_rows import norm_rows


def old_rule(row):
    for name, rule in census.BASE_STAGES:
        action = rule(row) if rule else ("yes" if decision.realizes(row) else None)
        if action:
            return action
    return "pending"


def run(limit):
    classical = census.classical(limit)
    stats = Counter()
    excluded = []
    target = {}
    f = 4
    while (n := 4*(3*f*f-(f-1)**2)) <= limit:
        row = ("beta", f-1, f, 0, 2)
        rows = decision.residual_shapes(n, decision.factors(n))
        target[n] = set(rows)
        assert row in rows
        results = {item: old_rule(item) for item in rows}
        assert results[row] == "pending"
        if n in classical or "yes" in results.values():
            stats["already covered"] += 1
        elif list(results.values()).count("pending") > 1:
            stats["another row survives"] += 1
        else:
            stats["only remaining row excluded"] += 1
            excluded.append(n)
        f += 1
    forward = defaultdict(set)
    for n, row in census.generate(limit, norm_rows):
        if n in target:
            forward[n].add(row)
    assert forward == target
    print(f"Divisor inversion and forward enumeration agree for all {len(target)} counts.")
    print(f"Scale 2, e=f-1, 4 <= f <= {f-1}, counts through {limit}")
    for key in sorted(stats):
        print(f"{key}: {stats[key]}")
    print("Conditional exclusions under the stated inputs, relative to the frozen census")
    print(*excluded)


if __name__ == "__main__":
    if not __debug__:
        sys.exit("assertions must be enabled")
    run(1_000_000)
