"""Replay the component theorem using exact whole sides and reduced words."""
from collections import Counter, defaultdict, deque
from math import gcd
from pathlib import Path
import sys
from row_cut import geometry, SAMPLES


def check(e, f, M, generate, verify):
    tiles, units = geometry(e, f, M, generate, verify)
    a, b, c = e*f, f*f-e*e, f*f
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

    def step(word, r, delta):
        if word and word[-1][0] == r:
            delta += word[-1][1]
            word = word[:-1]
        if orders[r]:
            delta %= orders[r]
        return word+((r, delta),) if delta else word

    edges = defaultdict(list)
    oriented = defaultdict(list)
    for i, tile in enumerate(tiles):
        r = find(i)
        for length, (j, sign, x, y) in tile.items():
            delta = sign*(int(length == c)-int(length == a))
            edges[x].append((y, r, delta))
            edges[y].append((x, r, -delta))
            if length != b:
                u, v = (x, y) if sign == 1 else (y, x)
                oriented[u].append((v, length//f))
    labels, queue = {(0, 0): ()}, deque([(0, 0)])
    while queue:
        x = queue.popleft()
        for y, r, delta in edges[x]:
            value = step(labels[x], r, delta)
            if y not in labels:
                labels[y] = value
                queue.append(y)
            assert labels[y] == value
    assert len(labels) == len(edges)
    coset = {exterior: ()}
    arcs = defaultdict(list)
    for i, tile in enumerate(tiles):
        r = find(i)
        word = labels[tile[b][2]]
        if word and word[-1][0] == r:
            prefix, t = word[:-1], word[-1][1]
        else:
            prefix, t = word, 0
        assert coset.setdefault(r, prefix) == prefix
        j, sign, x, y = min(tile[a], tile[c])
        assert labels[x] == word
        arcs[r, j].append((t, sign if j == tile[c][0] else -sign))
    inner = {prefix[-1][0] for prefix in coset.values() if prefix}
    terminals = set(sizes)-inner-{exterior}
    assert terminals
    wind = Counter()
    for (r, j), moves in arcs.items():
        if r not in terminals:
            continue
        q = orders[r]
        assert q > 0 and q % (e+f) == 0
        seq = Counter(moves)
        assert all(seq[t, 1] == seq[t, -1] for t in range(1, q))
        J, = {seq[t, 1]-seq[(t+1) % q, -1] for t in range(q)}
        wind[r, j] = J
        floor = min(seq[t, sign] for t in range(q) for sign in (1, -1))
        assert len(moves) == q*q*abs(J)+2*q*floor
    for r in terminals:
        assert any(find(i) == r and h for i, _, h in defects)
        for j in range(-15, 16):
            assert H[r, j]*(e+f) == orders[r]*(wind[r, j-3]-wind[r, j])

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
    return len(sizes), len(terminals), sum(abs(v) for v in wind.values())


if __name__ == "__main__":
    if not __debug__:
        sys.exit("assertions must be enabled")
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "w-beta-caps"))
    import generate
    import verify
    stats = [check(*sample, generate, verify) for sample in SAMPLES]
    total, leaves, winding = map(sum, zip(*stats))
    print(f"{len(stats)} tilings, {total} components, {leaves} terminal components, "
          f"total absolute terminal winding {winding}.")
