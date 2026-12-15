"""Ordered three-slot traversal of the exact 16-tile T-junction example.

Run with Python 3.10+ beside decode.py and fingerprint.py. No dependencies
outside the standard library. The decoder takes only n, index and parameters.
"""
from collections import Counter
import json
from math import comb

import decode as ticket


def count(n):
    return comb(3*(n+1), n) * 12**n


def rank_slots(m, slots):
    """Lexicographic rank of a subset, with inclusion before exclusion."""
    rank, left = 0, len(slots)
    for j in range(m):
        if left == 0:
            break
        if j in slots:
            left -= 1
        else:
            rank += comb(m-j-1, left-1)
    assert left == 0
    return rank


def plan_at(n, index):
    """TernaryIndex.planAt. Digits follow the order of occupied slots."""
    if n < 0 or not 0 <= index < count(n):
        raise ValueError("Invalid plan index")
    rank, letters = divmod(index, 12**n)
    m, left = 3*(n+1), n
    slots = {}
    for j in range(m):
        if not left:
            break
        take = comb(m-j-1, left-1)
        if rank < take:
            letters, slots[j] = divmod(letters, 12)
            left -= 1
        else:
            rank -= take
    assert (left, rank, letters) == (0, 0, 0)
    return slots


def encode(rows):
    """Convert the encoder's depth-first walk to its ordered slot sequence."""
    n = len(rows)-1
    index = ticket.encode(rows)
    letters = index >> (2*n)
    next_slot = [0]
    slots = {}
    position = 0
    for move in range(2*n):
        if (index >> move) & 1:
            letters, digit = divmod(letters, 36)
            p, branch = divmod(digit, 12)
            assert next_slot[-1] <= p
            position += p - next_slot[-1]
            slots[position] = branch
            position += 1
            next_slot[-1] = p+1
            next_slot.append(0)
        else:
            position += 3-next_slot.pop()
    position += 3-next_slot.pop()
    assert not next_slot and position == 3*(n+1) and len(slots) == n
    rank = rank_slots(position, slots)
    packed = rank * 12**n + sum(b * 12**j for j, b in enumerate(slots.values()))
    assert plan_at(n, packed) == slots
    return packed


def plan_ticket(n, index):
    """TernaryRead.unroll followed by Small.pack, including early termination."""
    slots = plan_at(n, index)
    p, position, stack = 0, 0, []
    moves, letters = [], []
    while True:
        if p == 3:
            if not stack:
                break
            p = stack.pop()
            moves.append(0)
        elif position == 3*(n+1):
            break
        else:
            if position in slots:
                letters.append(12*p + slots[position])
                moves.append(1)
                stack.append(p+1)
                p = 0
            else:
                p += 1
            position += 1
    # Trailing false moves and default letters produce zero high digits.
    assert len(moves) <= 2*n and len(letters) <= n
    shape = sum(v << j for j, v in enumerate(moves))
    digits = sum(d*36**j for j, d in enumerate(letters))
    return (digits << (2*n)) + shape


def decode(n, index, parameters):
    return ticket.decode(n, plan_ticket(n, index), parameters)


def main():
    rows = ticket.original_rows()
    n = len(rows)-1
    points = ticket.junctions(rows[1:])
    assert n == 16 and points == [(1, 2), (2, 1)]
    index = encode(rows)
    slots = plan_at(n, index)
    old_index = plan_ticket(n, index)
    assert old_index == ticket.encode(rows)
    decoded = decode(n, index, ticket.PARAMETERS)
    expected = [tuple((ticket.SCALE*x, ticket.SCALE*y) for x, y in t) for t in rows]
    assert decoded[0] == expected[0] and Counter(decoded[1:]) == Counter(expected[1:])
    result = ticket.verify(decoded)
    assert all(result.values())

    wrong_sign = index ^ 1
    sign_result = ticket.verify(decode(n, wrong_sign, ticket.PARAMETERS))
    assert sign_result == dict(determinants=True, congruent=True, marked_endpoints=False)
    # Select the last subset. All n discoveries lie beyond the empty root,
    # so the reader terminates early and raw recovery fills every tile with it.
    missing = count(n) - 12**n + index % 12**n
    assert plan_ticket(n, missing) == 0
    missing_result = ticket.verify(decode(n, missing, ticket.PARAMETERS))
    assert missing_result == dict(determinants=False, congruent=True, marked_endpoints=False)
    # Keep only one discovery reachable. The root and the one genuine tile
    # have different side lengths, so all three checks now fail.
    blocked = rank_slots(3*(n+1), [0, *range(2*n+4, 3*(n+1))]) * 12**n + index % 12**n
    blocked_result = ticket.verify(decode(n, blocked, ticket.PARAMETERS))
    assert not any(blocked_result.values())
    try:
        decode(n, count(n), ticket.PARAMETERS)
    except ValueError:
        pass
    else:
        raise AssertionError("Out-of-range plan accepted")

    print(json.dumps(dict(
        n=n, index=str(index), exclusive_limit=str(count(n)),
        subset_rank=index // 12**n, occupied_slots=list(slots),
        base_12_digits_least_significant_first=list(slots.values()),
        ticket_index=str(old_index), parameters=list(map(str, ticket.PARAMETERS)),
        original_T_junctions=points, all_16_tiles_recovered=True, verification=result,
        flipped_first_sign=dict(index=str(wrong_sign), verification=sign_result),
        empty_root=dict(index=str(missing), verification=missing_result),
        one_reachable_child=dict(index=str(blocked), verification=blocked_result),
        out_of_range_rejected=True,
    ), indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    main()
