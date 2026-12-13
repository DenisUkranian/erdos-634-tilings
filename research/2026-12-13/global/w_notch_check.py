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
