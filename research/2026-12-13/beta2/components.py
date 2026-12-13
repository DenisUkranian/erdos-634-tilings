"""Replay the component theorem using exact whole sides and reduced words."""
from collections import Counter, defaultdict, deque
from math import gcd
from pathlib import Path
import sys
from row_cut import geometry, SAMPLES


def check(e, f, M, generate, verify):
    tiles, units = geometry(e, f, M, generate, verify)
    a, b, c = e*f, f*f-e*e, f*f
    assert M*b >= f*(e+1)
    root = len(tiles)
    parent = list(range(root+1))

    def find(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    def join(i, j):
        parent[find(i)] = find(j)

    lines = defaultdict(list)
    for i, tile in enumerate(tiles):
        for length, (j, sign, x, y) in tile.items():
            key = j, verify.cross(x, units[j])
            lines[key].append((min(x, y), max(x, y), i, length, sign))
    blocks = []
    for (j, _), edges in lines.items():
        if len({v[-1] for v in edges}) == 1:
            assert j in (0, -3, 3)
            for x, y, i, length, sign in edges:
                if length != b:
                    join(i, root)
            continue
        end = None
        for x, y, i, length, sign in sorted(edges):
            if end is None or x >= end:
                component = []
                blocks.append((j, component))
            component.append((i, length, sign))
            end = y if end is None else max(y, end)

    defects = []
    for j, edges in blocks:
        assert sum(length*sign for _, length, sign in edges) == 0
        owners = [i for i, length, _ in edges if length != b]
        if not owners:
            continue
        for i in owners:
            join(i, owners[0])
        h, rem = divmod(sum(sign*(int(length == a)-int(length == c))
                            for _, length, sign in edges), e+f)
        assert rem == 0
        defects.append((owners[0], j, h))
    sizes = Counter(find(i) for i in range(root))
    exterior = find(root)
    orders, H = Counter(), Counter()
    for i, j, h in defects:
        r = find(i)
        orders[r] = gcd(orders[r], (e+f)*h)
        H[r, j] += h
    assert len(sizes) > 1 and exterior in sizes
    assert all(v % b == 0 for r, v in sizes.items() if r != exterior)

    L, d = e+f, f-e
    u = (-e*pow(f, -1, b)) % b
    assert u*u % b == 1

    def step(word, r, delta, dy):
        if word and word[-1][0] == r:
            delta += word[-1][1]
            dy += word[-1][2]
            word = word[:-1]
        if orders[r]:
            delta %= orders[r]
        dy %= b
        return word+((r, delta, dy),) if delta or dy else word

    edges, oriented = defaultdict(list), defaultdict(list)
    classes = {exterior: 0}
    for i, tile in enumerate(tiles):
        r = find(i)
        for length, (j, sign, x, y) in tile.items():
            delta = sign*(int(length == c)-int(length == a))
            dy = 0
            if length != b:
                assert classes.setdefault(r, j % 3) == j % 3
                dy = sign*(length//f)*pow(u, j//3, b)
                start, end = (x, y) if sign == 1 else (y, x)
                oriented[start].append((end, length//f))
            edges[x].append((y, r, delta, dy))
            edges[y].append((x, r, -delta, -dy))
    labels, queue = {(0, 0): ()}, deque([(0, 0)])
    while queue:
        x = queue.popleft()
        for y, r, delta, dy in edges[x]:
            value = step(labels[x], r, delta, dy)
            if y not in labels:
                labels[y] = value
                queue.append(y)
            assert labels[y] == value
    assert len(labels) == len(edges)
    coset = {exterior: ()}
    arcs, diagonals = defaultdict(list), defaultdict(Counter)
    for i, tile in enumerate(tiles):
        r = find(i)
        h, sign, x, y = tile[b]
        word = labels[x]
        assert labels[y] == word
        if word and word[-1][0] == r:
            prefix, t, z = word[:-1], word[-1][1], word[-1][2]
        else:
            prefix, t, z = word, 0, 0
        assert coset.setdefault(r, prefix) == prefix
        j, lower_sign, start, end = min(tile[a], tile[c])
        hand = 1 if j == tile[c][0] else -1
        assert labels[start] == word and lower_sign == sign
        assert h == j+(2 if hand == 1 else 1)
        dy = sign*(f if hand == 1 else e)*pow(u, j//3, b) % b
        assert labels[end] == step(word, r, hand*sign, dy)
        arcs[r, j].append((t, z, hand, sign, dy))
        if r != exterior and (t or z):
            diagonals[r, word][h] -= sign
    inner = {prefix[-1][0] for prefix in coset.values() if prefix}
    terminals = set(sizes)-inner-{exterior}
    assert terminals

    # Rebuild each branch boundary. The two non-owner classes are
    # already present in diagonals. Add the owner-class terms here.
    for j, bank in blocks:
        owners = {find(i) for i, length, _ in bank if length != b}
        if not owners or exterior in owners:
            continue
        r, = owners
        for i, length, sign in bank:
            if length != b:
                continue
            word = labels[tiles[i][b][2]]
            if word == coset[r]:
                continue
            assert word[:-1] == coset[r] and word[-1][0] == r
            assert coset[find(i)] == word
            diagonals[r, word][j] += sign
    nonzero = 0
    for (r, word), coeff in diagonals.items():
        assert word[:-1] == coset[r] and word[-1][0] == r
        by_class = [sum(v for j, v in coeff.items() if j % 3 == h) % L
                    for h in range(3)]
        assert len(set(by_class)) == 1
        support = [j for j in coeff if coeff[j]]
        if not support:
            continue
        nonzero += 1
        lo, hi = min(support), max(support)
        assert hi-lo >= 2
        assert coeff[lo] % f == coeff[hi] % f == 0
        assert sum(map(abs, coeff.values())) >= 2*f
        work = coeff.copy()
        for j in range(hi, lo+1, -1):
            v, rem = divmod(work[j], f)
            assert not rem
            work[j] -= v*f
            work[j-1] += v*e
            work[j-2] -= v*f
        assert not any(work.values())

    wind, totals = Counter(), defaultdict(Counter)
    terminal_indices = 0
    for (r, j), moves in arcs.items():
        if r == exterior:
            continue
        q = orders[r]
        seq = Counter((t, hand*sign) for t, _, hand, sign, _ in moves)
        totals[r].update(seq)
        if q:
            assert q % L == 0
            J, = {seq[t, 1]-seq[(t+1) % q, -1] for t in range(q)}
        else:
            J = 0
            assert all(seq[t, sign] == seq[t+sign, -sign] for t, sign in seq)
        wind[r, j] = J
        assert Counter(z for _, z, _, _, _ in moves) == Counter(
            (z+dy) % b for _, z, _, _, dy in moves)
        if r not in terminals:
            continue
        terminal_indices += 1
        assert q > 0 and len(moves) % b == 0
        halves = Counter((t, z, h, s) for t, z, h, s, _ in moves)
        assert all(halves[t, z, h, s] == halves[t, z, h, -s]
                   for t, z, h, s in halves if t or z)
        assert all(seq[t, 1] == seq[t, -1] for t in range(1, q))
        floor = min(seq[t, sign] for t in range(q) for sign in (1, -1))
        assert len(moves) == q*q*abs(J)+2*q*floor
        A = sum(s for _, _, h, s, _ in moves if h == 1)
        B = sum(s for _, _, h, s, _ in moves if h == -1)
        assert (f*A+e*B) % b == 0 and A-B == q*J
        assert (B+f*(q//L)*J) % d == 0
        assert sum(2*z*dy for _, z, _, _, dy in moves) % b == 0
        assert sum(dy*dy for _, _, _, _, dy in moves) % b == 0
        # The imaginary coordinate in the exact basis has unit 2f sin(delta).
        y0, y1 = (2*f*units[k][1] for k in (j, j+3))
        if y0*y1 < 0:
            V, U = sorted((abs(y0), abs(y1)))
            assert min(e*U, f*V)*(((q//L)*e+d-1)//d) <= M*f

    for r, seq in totals.items():
        q = orders[r]
        J = sum(v for (rr, j), v in wind.items() if rr == r)
        assert all((seq[t, 1]-seq[t, -1]) % L == 0 for t, _ in seq)
        if q:
            assert all((seq[(t+1) % q, -1]-seq[t, -1]+J) % L == 0
                       for t in range(q))
            assert sizes[r] >= q*(abs(J)+L-gcd(L, abs(J)))
        else:
            assert not J and all(v % L == 0 for v in seq.values())
        if r in terminals:
            assert any(find(i) == r and h for i, _, h in defects)
        indices = {j for rr, j in wind if rr == r}
        indices |= {j+3 for j in indices} | {j for rr, j in H if rr == r}
        for j in indices:
            assert H[r, j]*L == q*(wind[r, j-3]-wind[r, j])

    # Follow whole a,c edges. Reverse the graph if the apex is a sink.
    apex = generate.mul(-M*f**3, units[-3])
    assert all(oriented[x] for x in edges if x != apex)
    if not oriented[apex]:
        rev = defaultdict(list)
        for x, out in oriented.items():
            for y, weight in out:
                rev[y].append((x, weight))
        oriented = rev
    x, seen, weight = (0, 0), {}, 0
    while x not in seen:
        seen[x] = (len(seen), weight)
        x, v = oriented[x][0]
        weight += v
    assert len(seen)-seen[x][0] >= 3*f-e
    assert (weight-seen[x][1]) % ((f+e)*(2*f-e)) == 0
    return (len(sizes), len(terminals), sum(abs(v) for (r, j), v in wind.items()
                                              if r in terminals),
            terminal_indices, len(diagonals), nonzero)


if __name__ == "__main__":
    if not __debug__:
        sys.exit("assertions must be enabled")
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "w-beta-caps"))
    import generate
    import verify
    stats = [check(*sample, generate, verify) for sample in SAMPLES]
    total, leaves, winding, indices, cuts, live = map(sum, zip(*stats))
    print(f"{len(stats)} tilings, {total} components, {leaves} terminal components, "
          f"total absolute terminal winding {winding}.")
    print(f"{indices} terminal orientation groups, {cuts} non-parent labels, "
          f"{live} nonzero branch polynomials.")
