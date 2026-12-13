"""Cost recurrence for DOUBLE_FIVE_CUT.md. No geometric assumptions are tested here."""
from itertools import combinations_with_replacement, product


def split(n, lo=4):
    if n == 0:
        yield ()
    for c in range(lo, n+1):
        for rest in split(n-c, c):
            yield (c,) + rest


def check():
    forest = {}
    first = {}
    large = set()
    for n in range(2, 18):
        possible = set()
        for k in range(2, n+1):
            if k % 2 and k < 7:
                continue
            # Absorb even, inactive descendant costs into k.
            for costs in split(n-k):
                cap = (k*(len(costs)+1)-1)//5
                for r in range(k % 2, cap+1, 2):
                    for sub in product(*(forest[c] for c in costs)):
                        m = abs(r + sum(sub))
                        possible.update((m, -m))
                        if m >= 5:
                            large.add((n, k, r, costs, sub))
        # Several children can meet the parent at the same full label.
        for i in range(2, n-1):
            possible.update(a+b for a in forest[i] for b in forest[n-i])
        forest[n] = possible
        for m in possible:
            first.setdefault(abs(m), n)
    assert first == {0: 2, 1: 7, 2: 10, 3: 13, 4: 16, 5: 17}
    assert large == {(17, 9, 5, (4, 4), (0, 0)), (17, 13, 5, (4,), (0,))}
    for _, k, r, costs, _ in large:
        assert k <= 5*(r+1)//2 - 2*len(costs)
    # Use absolute windings for the lower bound, allowing an overshoot.
    least = min(sum(first[m] for m in w) + 4*max(0, 3-len(w))
                for h in range(1, 6)
                for w in combinations_with_replacement(range(1, 5), h)
                if sum(w) >= 5)
    assert least == 27
    print("Scale five, R > 5. Two exceptional cases fail reflection. Minimum cost", least)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    check()
