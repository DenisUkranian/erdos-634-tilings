"""Check W_NOTCH by small exact covers and direct construction on larger inputs."""
from functools import lru_cache
from math import gcd


def criterion(e, f, v, s):
    return not s or v >= e + f*((s+e-1)//e)


def exact(e, f, v, s):
    """Cover the staircase with the vertical cells at the notch already fixed."""
    w = f*(v-1)
    top = tuple(e*(v-1-x//f) for x in range(w))
    start = tuple(f*max(0, s-x//e) for x in range(w))
    if s*e > w or any(a > b for a, b in zip(start, top)):
        return False

    @lru_cache(None)
    def search(low):
        if low == top:
            return True
        h, x = min((y, x) for x, y in enumerate(low) if y < top[x])
        for width, height in ((f, e), (e, f)):
            end = x + width
            if (end <= w and all(low[i] == h and h+height <= top[i]
                                 for i in range(x, end))
                    and search(low[:x]+(h+height,)*width+low[end:])):
                return True
        return False

    result = search(start)
    search.cache_clear()
    return result


def blocks_fit(e, f, v, s):
    for k in range((s+f-1)//f):
        j = (s-k*f+e-1)//e
        if (k+1)*e - 1 + j*f - 1 > v-2:
            return False
        assert all(s-i <= j*e for i in range(k*f, min(s, (k+1)*f)))
    return True



def arcs(L, current, events):
    """Minimize the cyclic P,Q count directly, with the net jump at zero free."""
    jumps = [0]*L
    for t, amount in events:
        jumps[t] += amount
    jumps[0] = current*L - sum(jumps[1:])
    q = [0]
    for change in jumps:
        q.append(q[-1]+change-current)
    assert q[-1] == q[0]
    shift = -min(q)-min(0, current)
    return 2*(sum(q)+L*shift)+L*current


def phase_checks():
    # Work in units of b. Enumerate feasible (winding, nonzero phases, cost)
    # for total cost eight, before imposing the actual jump vectors.
    options = []
    for r in range(2, 20, 2):
        for p in range(4):
            for k in range(2, 9-2*p, 2):
                if k*(p+1) > 3*r:
                    options.append((r, p, k))
    assert options == [(2, 0, 8), (2, 1, 4), (2, 1, 6), (2, 2, 4), (2, 3, 2)]
    tested = 0
    for f in range(5, 19):
        for e in range(f//2+1, (2*f+2)//3):
            if gcd(e, f) != 1:
                continue
            L, b, d = e+f, f*f-e*e, f-e
            assert (3*f-e)**2-(3*e-f)**2 == 8*b
            # Extract jumps directly from shifted copies of p(x)(1+x).
            z = (f, d, d, f)
            def jump(h, j):
                return sum(c*((h+i == j+1)-(h+i == j+2)) for i, c in enumerate(z))
            assert [(jump(h, 0), jump(h, 3)) for h in range(3)] == [(0, 0), (e, f), (-f, -e)]
            for t in range(L):
                for u in range(L):
                    for x, y in ((e, f), (f, e)):
                        # Opposite copies, including a single off-zero event.
                        cost = arcs(L, 2, [(t, x), (u, -x)]) + arcs(L, 0, [(t, y), (u, -y)])
                        assert cost >= L*(2*L-x) > 4*b
                        # Adjacent shifts, with index zero carrying positive current.
                        cost = arcs(L, 1, [(t, -x), (u, -y)]) + arcs(L, -1, [(t, -y), (u, -x)])
                        assert cost > 4*b
                        tested += 2
    print(tested, "cyclic phase comparisons passed")


def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    small = cuts = 0
    for f in range(2, 11):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            for v in range(1, 10):
                for s in range(1+e*v//f):
                    answer = criterion(e, f, v, s)
                    assert exact(e, f, v, s) == answer, (e, f, v, s)
                    small += 1
    for f in range(2, 41):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            d = f-e
            for scale in range(1, f+2):
                feasible = False
                for t in range(1+e*scale//f):
                    v, s = f*scale-e*t, e*scale-f*t
                    assert e*v-f*s == (f*f-e*e)*t
                    result = blocks_fit(e, f, v, s)
                    assert result == criterion(e, f, v, s) == (s == 0 or d*t >= e)
                    feasible |= result
                    cuts += 1
                assert feasible == (scale % f == 0 or d*(e*scale//f) >= e)
                if e > d >= 2:
                    assert feasible == (scale >= (f+d-1)//d + 1)
    print(small, "exact staircase covers tested,", cuts, "first cuts checked")


if __name__ == "__main__":
    main()
    phase_checks()
