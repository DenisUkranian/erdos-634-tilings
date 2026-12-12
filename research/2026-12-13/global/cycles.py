"""Direct small expansion and a 322-face control for the local criterion.

Run with Python 3.10+. No numeric geometry, file writes, or external packages.
This uses the pairing interpretation. It does not build the separator table.
"""
from collections import Counter
import itertools
import json
from pathlib import Path


def require(test):
    if not test:
        raise ValueError("invalid data or failed control")


def heron(sides):
    a, b, c = sides
    p = sum(sides)
    require(all(type(s) is int and 0 < 2*s < p for s in sides))
    return p*(p-2*a)*(p-2*b)*(p-2*c)


def corner(sides, i, n):
    """Angle at the START of side i. n=1 on tile, N on cap."""
    a, b, c = sides[(i+1) % 3], sides[i-1], sides[i]
    return b*b+c*c-a*a, n


def lower(x, y):
    return y < 0 or (y == 0 and x < 0)


def valid_angle(H, ordinary, cap):
    if len(cap) > 1:
        return False
    x, y, turns = 1, 0, 0
    for a, b in ordinary:
        before = lower(x, y)
        x, y = x*a-H*y*b, x*b+y*a
        turns += int(before and not lower(x, y))
    u, v = cap[0] if cap else (1, 0)
    return turns == int(not cap) and x*v == y*u and x*u+H*y*v > 0


def accepts(H, marks, F, J):
    """Input is a pairing of matching darts of the prescribed faces."""
    seen = set()
    for start in range(len(F)):
        if start in seen:
            continue
        current = start
        angles = ([], [])
        while current not in seen:
            seen.add(current)
            kind, angle = marks[current]
            angles[kind].append(angle)
            current = F[J[current]]
        if current != start or not valid_angle(H, *angles):
            return False
    return True


def words(sides, extra, n, cap):
    """All ordered compositions with exactly extra straight marks."""
    if extra < 0 or extra > sum(sides)-3:
        return
    slots = [(i, s) for i, a in enumerate(sides) for s in range(1, a)]
    for cuts in itertools.combinations(slots, extra):
        word = []
        for i, length in enumerate(sides):
            positions = [0]+[x for j, x in cuts if j == i]+[length]
            for x, y in zip(positions, positions[1:]):
                angle = (-1, 0) if x else corner(sides, i, n)
                word.append((y-x, (cap, angle)))
        yield word


def inputs(R, T, n):
    """Enumerate face orders and straight marks up to D. Cap is last."""
    def options(extra):
        for sides in (R, R[::-1]):
            for k in range(extra+1):
                for word in words(sides, k, 1, 0):
                    yield word, extra-k

    for extra in range(n-1, -1, -2):
        pending, stack = [options(extra)], []
        while pending:
            choice = next(pending[-1], None)
            if choice is None:
                pending.pop()
                if stack:
                    stack.pop()
                continue
            word, remaining = choice
            if len(stack) == n-1:
                for cap in words(T, remaining, n, 1):
                    yield stack+[word, cap]
            else:
                stack.append(word)
                pending.append(options(remaining))


def pairings(lengths):
    """All fixed-point-free involutions matching equal lengths."""
    if any(c % 2 for c in Counter(lengths).values()):
        return
    J = [-1]*len(lengths)
    # A stack of iterators avoids a recursion-depth bound on the count.
    def choices(i):
        for j in range(i+1, len(J)):
            if J[j] < 0 and lengths[i] == lengths[j]:
                J[i], J[j] = j, i
                yield j
                J[i] = J[j] = -1

    if not J:
        yield ()
        return
    stack = [choices(0)]
    while stack:
        if next(stack[-1], None) is None:
            stack.pop()
        elif -1 in J:
            stack.append(choices(J.index(-1)))
        else:
            yield tuple(J)


def count(R, T, n):
    H = heron(R)
    require(n >= 1 and heron(T) == n*n*H)
    passed = checked = 0
    for faces in inputs(R, T, n):
        lengths, marks = zip(*(item for word in faces for item in word))
        F = []
        for word in faces:
            i = len(F)
            F += list(range(i+1, i+len(word)))+[i]
        for J in pairings(lengths):
            checked += 1
            passed += int(accepts(H, marks, F, J))
    return checked, passed


def disk_control():
    """Use the 322-face incidence data. Rebuild lengths, add a reversed cap."""
    path = Path(__file__).resolve().parents[2] / "disk-certificates/disk-322.json"
    doc = json.loads(path.read_text())
    R, T = doc["tile_sides"], doc["target_side_lengths"]
    n = len(doc["faces"])
    H = heron(R)
    require(n == 322 and heron(T) == H*n*n)
    F, J, marks, sides, unmatched = [], [], [], [], {}

    def insert(lengths, chains, cap):
        first = len(F)
        for i, (chain, length) in enumerate(zip(chains, lengths, strict=True)):
            require(len(chain) >= 2 and chain[-1] == chains[(i+1) % 3][0])
            indices = []
            for k, (u, v) in enumerate(zip(chain, chain[1:])):
                d = len(F)
                require(u != v and (u, v) not in unmatched)
                F.append(d+1)
                J.append(-1)
                indices.append(d)
                angle = (-1, 0) if k else corner(lengths, i, n if cap else 1)
                marks.append((cap, angle))
                mate = unmatched.pop((v, u), None)
                if mate is None:
                    unmatched[u, v] = d
                else:
                    J[d] = mate
                    J[mate] = d
            sides.append((length, indices))
        F[-1] = first

    for face in doc["faces"]:
        require(sorted(face["side_lengths"]) == sorted(R))
        insert(face["side_lengths"], face["side_vertices"], 0)
    next_vertex = {v: u for u, v in unmatched}
    require(len(next_vertex) == len(unmatched))
    a, b, c = doc["target_corners"]
    chains = []
    for u, v in ((a, c), (c, b), (b, a)):
        chain = [u]
        while chain[-1] != v:
            require(len(chain) <= len(next_vertex))
            chain.append(next_vertex[chain[-1]])
        chains.append(chain)
    insert(T[::-1], chains, 1)
    require(not unmatched and len(F) <= 4*n+2)
    lengths = [0]*len(F)
    while 0 in lengths:
        changed = False
        for length, indices in sides:
            left = length-sum(lengths[i] for i in indices)
            missing = [i for i in indices if not lengths[i]]
            if len(missing) == 1:
                i = missing[0]
                require(left > 0)
                lengths[i] = lengths[J[i]] = left
                changed = True
        require(changed)
    require(all(sum(lengths[i] for i in ids) == length for length, ids in sides))
    require(accepts(H, marks, F, J))
    # Make a different reverse pairing with identical lengths, keeping faces fixed.
    for i, j in itertools.combinations(range(len(F)), 2):
        if J[i] == j or lengths[i] != lengths[j]:
            continue
        other = J[:]
        other[i], other[j] = J[j], J[i]
        other[J[i]], other[J[j]] = j, i
        if not accepts(H, marks, F, other):
            break
    else:
        raise ArithmeticError("missing negative control")
    print(f"322-face disk with {len(F)} darts accepted, equal-length rewire rejected")


def main():
    # Angle arithmetic includes exact multiples of pi and cap collisions.
    flat = (-1, 0)
    require(valid_angle(3, [(1, 1)]*6, []))
    require(not valid_angle(3, [(1, 1)]*12, []))
    require(valid_angle(3, [(1, 1)]*3, [flat]))
    require(not valid_angle(3, [flat, flat], [flat, flat]))
    for R, T, n, expected in [
            ((3, 4, 5), (3, 4, 5), 1, True),
            ((1, 4, 4), (2, 2, 3), 1, False),
            ((3, 4, 5), (5, 5, 6), 2, True),
            ((2, 5, 5), (4, 5, 7), 2, False),
            ((2, 3, 4), (3, 6, 6), 3, False)]:
        checks, hits = count(R, T, n)
        require(bool(hits) == expected)
        print(f"N={n}, {R} into {T}, {hits} of {checks} labelled pairings pass")
    disk_control()


if __name__ == "__main__":
    main()
