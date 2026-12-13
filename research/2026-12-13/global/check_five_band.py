"""Exact arithmetic checks for DOUBLE_FIVE_BAND. No geometric verification."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from pathlib import Path
if not __debug__:
    raise RuntimeError('assertions required')

def k(r, p):
    return 2 * ((6 * r - r % 2 * (p + 1)) // (2 * (p + 1))) + 2 + r % 2

def table(r):
    return [k(r, p) for p in range(11)]

def B(r):
    return min((k(r, p) + 2 * p for p in range(11)))

def rows():
    for line in Path(__file__).with_name('DOUBLE_FIVE_BAND.md').read_text().splitlines():
        if line.startswith('| ') and line[2].isdigit():
            yield [None if v.strip() == '—' else int(v.strip()) for v in line.strip('|').split('|')]
lines = list(rows())
for r in range(1, 10):
    assert lines[r - 1] == [r, *table(r), B(r)]
assert B(10) == 22
assert min((Q(66, p + 1) + 2 * p for p in range(11))) >= 21
for i, r in enumerate((5, 7, 9)):
    assert lines[9 + i] == [r, *[21 - k(r, p) - 2 * p if k(r, p) + 2 * p <= 21 else None for p in range(1, 9)]]
    assert all((k(r, p) + 2 * p > 21 for p in (0, 9, 10)))
pos = []
for l in range(1, 5):
    for rr in combinations_with_replacement(range(1, 10), l):
        if sum(rr) % 2 == 1 and sum(rr) >= 5 and (sum((B(r) - 2 for r in rr)) <= 19):
            pos.append(rr)
assert pos == [(5,), (7,), (9,), (1, 4), (1, 6), (2, 3), (1, 1, 3)]
for h in (2, 3):
    assert (6 - (h + 1)) ** 2 + h + 1 >= 16 - 2 * (h + 1)
    assert h * Q(2, 3) ** 2 + (6 - 2 * Q(h, 3)) ** 2 / 2 >= 16 - 2 * (h + 1)
    assert Q(6, 7) * (h + Q((7 - h) ** 2, 2)) >= 21 - 6 - 2 * h
for p in (1, 2):
    assert 30 - p - sum((Q(6, 5) * (5 - n * Q(7, 6)) for n in range(1, p + 1))) >= 21 - 2 * p
for h in range(1, 6):
    assert Q(6, 5) * (h * Q(7, 12) ** 2 + (5 - 7 * Q(h, 12)) ** 2 / 2) > 13 - 2 * h
    assert 11 - h + Q(6, 5) * max(4 - h, 0) >= 15 - 2 * h
for h in (1, 2):
    assert Q((h + 1) * (4 + h), 5) <= 2 * h
cases = set()
for r in (5, 7, 9):
    for p in range(1, 9):
        for costs in combinations_with_replacement((2, 4, 6, 8), p):
            if k(r, p) + sum(costs) > 21:
                continue
            if max(costs) <= 4:
                continue
            h = costs.count(2)
            if r == 7:
                assert h in (2, 3) and costs[h:] == (6,)
            elif r == 5 and costs.count(4):
                assert h <= 2 and costs[h:] == (4, 6) and (k(r, p) + sum(costs) == 21)
            else:
                assert r == 5 and 1 <= h <= 5 and (h + 1 == len(costs))
            cases.add((r, costs))
print('Verified component costs, excess tables, partitions, larger-branch patterns and capacity bounds.', len(cases), 'larger-branch patterns.')
