"""Lower bounds in blocks of c tiles for monochromatic short lifts on both F2 boards."""
from functools import cache
import json
from math import inf


@cache
def displacements(a, b, c, q):
    """Possible normalized opposite-chart vectors for q equally signed near owners."""
    vectors = set()
    for i in range(q + 1):
        for j in range(q - i + 1):
            k = q - i - j
            x, y = i - j, j - k
            u, v = a * x - b * y, b * x + (a + b) * y
            if u % c == 0 and v % c == 0:
                vectors.add((u // c, v // c))
    return vectors


def branch_floors(a, b, c, cutoff):
    d = a - b
    leaf_num, leaf_den = (91, 22) if c == 37 else (83, 13)
    pair_num, pair_den = (10, 3) if c == 37 else (39, 10)
    floors = {}
    discounted = {}

    @cache
    def bank_size(q, character, local):
        if q >= 3 * c:
            return abs(character)
        best = inf
        for x, y in displacements(a, b, c, q):
            if 2 * max(abs(x), abs(y), abs(x + y)) > c * local:
                continue
            t, remainder = divmod(character - x + y, 3)
            if remainder == 0:
                best = min(best, abs(x + t) + abs(y - t) + abs(t))
        return best

    @cache
    def branch(size):
        states = set()
        for local in range(2, size + 1):
            for degree, same, other, spent in forest(size - local):
                for charge in range(2 - local, local, 2):
                    if degree == 0 and leaf_den * local < leaf_num * abs(charge):
                        continue
                    if degree <= 1 and charge and pair_den * local <= pair_num * abs(charge):
                        continue
                    e = same + charge
                    far = c * e - d * other
                    near = d * e - c * other
                    if spent + abs(far) > c * local:
                        continue
                    states.add((e, other))
                    # The extra physical test only applies at a monochromatic parent.
                    if near:
                        q = abs(near)
                        character = far if near > 0 else -far
                        if spent + bank_size(q, character, local) <= c * local:
                            floors[q] = min(size, floors.get(q, size))
                            price = (size + abs(e) + abs(other) + 1) // 2
                            discounted[q] = min(price, discounted.get(q, price))
        return states

    @cache
    def forest(size):
        if size == 0:
            return [(0, 0, 0, 0)]
        least = {}
        for first_size in range(2, size + 1):
            for e, o in branch(first_size):
                for count, same, other, spent in forest(size - first_size):
                    key = count + 1, same + o, other + e
                    price = spent + abs(d * e - c * o)
                    least[key] = min(least.get(key, price), price)
        return [(*key, price) for key, price in least.items()]

    for size in range(2, cutoff + 1):
        branch(size)
    return floors, discounted


def hull_prices(a, b, c, limit, max_marks, first_size, floor, fallback, discount):
    cheapest = min(min(floor.values()), fallback)
    degrees = range(1, max_marks + 2)

    def cap(n):
        return 43 * c * n // 222 if c == 37 else 8 * n

    gates = [q for q in range(1, cap(limit) + 1)
             if q >= 3 * c or displacements(a, b, c, q)]
    options = {}
    for n in range(first_size, limit + 1):
        small = int(n <= 3)
        if all(n - discount + max(0, 6 - degree) * cheapest >= options.get((degree, small), inf)
               for degree in degrees):
            continue
        allowed = [q for q in gates if q <= cap(n)]
        total = c * n
        outside = [0]
        for mass in range(1, total + 1):
            outside.append(min((outside[mass - q] + min(floor.get(q, fallback), fallback)
                                for q in allowed if q <= mass), default=inf))
        inside = {0}
        for degree in degrees:
            inside |= {v + q for v in inside for q in allowed if v + q <= total}
            price = n - discount + min(outside[total - v] for v in inside)
            key = degree, small
            options[key] = min(price, options.get(key, inf))

    rows = {}
    dp = {(0, 0): 0}
    for marks in range(1, max_marks + 1):
        next_dp = {}
        for (degree, small), paid in dp.items():
            for (extra, flag), price in options.items():
                key = degree + extra, small + flag
                if key[0] <= 2 * max_marks:
                    next_dp[key] = min(next_dp.get(key, inf), paid + price)
        dp = next_dp
        rows[marks] = [min(v for (degree, small), v in dp.items()
                           if degree <= 2 * marks and small == k)
                       for k in range(marks + 1)]
    return rows


def board(a, b, c, limit):
    cutoff = 48
    floor, discounted = branch_floors(a, b, c, cutoff)
    cheapest = min(cutoff + 1, min(floor.values()))
    first_size = 2 if c == 37 else 3
    max_marks = limit // (first_size + 4 * cheapest)
    params = a, b, c, limit, max_marks, first_size
    rows = hull_prices(*params, floor, cutoff + 1, 0)
    # An unseen branch of size at least cutoff+1 has at most size//2 occupied lifts.
    after_reserve = hull_prices(*params, discounted, (cutoff + 2) // 2, 1)
    return dict(available_blocks=limit, branch_cutoff=cutoff, cheapest_branch=cheapest,
                initial_maximum=max_marks, necessary_blocks=rows,
                necessary_blocks_minus_occupied_lifts=after_reserve)


if __name__ == "__main__":
    print(json.dumps({3431: board(33, 7, 37, 91), 5063: board(35, 13, 43, 116)}, indent=2))
