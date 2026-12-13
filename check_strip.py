"""Verify the five-column strip using only Python's standard library.

The default mode checks the 992 local inequalities directly, then separately
regenerates the prices from zero. Use --local-only for the direct proof alone.
"""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations, product
from pathlib import Path

SCALE = 1_000_000
ADVANCE_COST = 535_262
ALLOWANCE = 773_376
CELLS = tuple(product(range(5), (0, -1)))
FRONT = frozenset((x, 0) for x in range(5))
START = frozenset({(0, 0)})
FULL = frozenset(CELLS)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def arrows(state):
    """Enumerate physical oriented bonds, including separate sources."""
    for x, y in sorted(state):
        for u, v in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
            if not (0 <= u < 5 and -1 <= v <= 1) or (u, v) in state:
                continue
            if v == 1:
                retained = {(i, -1) for i, j in state if j == 0}
                target = frozenset(retained | {(u, 0)})
                kind = 'advance'
            else:
                target = state | {(u, v)}
                kind = 'horizontal' if v == y else 'vertical'
            yield kind, target, (x, y), (u, v)


def geometry():
    states = [frozenset(s) for size in range(10, 0, -1)
              for s in combinations(CELLS, size) if FRONT.intersection(s)]
    graph = {}
    counts = Counter()
    for state in states:
        outgoing = list(arrows(state))
        require(len({(p, q) for _, _, p, q in outgoing}) == len(outgoing),
                "duplicate directed bond")
        require(sum(t == 'advance' for t, *_ in outgoing) == len(state & FRONT),
                "advance count")
        for t, dest, p, q in outgoing:
            require(abs(p[0]-q[0]) + abs(p[1]-q[1]) == 1, "non-neighbor")
            require(t == 'advance' or dest > state, "internal move must add a site")
            counts[t] += 1
        graph[state] = [(int(t == 'advance'), dest) for t, dest, _, _ in outgoing]
    require(len(graph) == 992 and all(d in graph for o in graph.values() for _, d in o),
            "state inventory or closure")
    require(counts == {"horizontal": 4032, "vertical": 2480, "advance": 2560},
            "physical arrow inventory")
    print("Geometry: 992 states, 9072 arrows (4032 horizontal, 2480 vertical, 2560 advances)")
    return graph


def read_prices(path, graph):
    lines = path.read_text(encoding="ascii").splitlines()
    require(lines and lines[0] == "front rear price", "invalid price header")
    prices = {}
    for row in lines[1:]:
        front, rear, price = map(int, row.split())
        require(0 < front < 32 and 0 <= rear < 32, "invalid row mask")
        state = frozenset((x, y) for x, y in CELLS
                          if (front if y == 0 else rear) & (1 << x))
        require(state not in prices, "duplicate state")
        prices[state] = price
    require(prices.keys() == graph.keys(), "missing or unexpected states")
    return prices


def slack(graph, v, b):
    # A direct drift check. No table of next-sweep values appears here.
    return {s: sum(v[s] - v[j] + b*a for a, j in outgoing) - SCALE
            for s, outgoing in graph.items()}


def certificate(graph, v):
    gaps = slack(graph, v, ADVANCE_COST)
    require(min(gaps.values()) >= 0, "negative local slack")
    require(v[START] - min(v.values()) <= ALLOWANCE, "initial allowance")
    require(v[FULL] == min(v.values()) == 0 and max(v.values()) == ALLOWANCE,
            "normalization or price range")
    require(v[START] == ALLOWANCE, "unexpected seed price")
    print("Local certificate: 992 inequalities, min", min(gaps.values()),
          "max", max(gaps.values()), "tight", sum(x == 0 for x in gaps.values()))
    print("Bound: E C_ij <= 4.773376 + 0.535262 |i-j|")


def rebuild(graph):
    # Larger sets come first, so every internal destination is ready.
    old = dict.fromkeys(graph, 0)
    for step in range(1, 25):
        new = {}
        for state, outgoing in graph.items():
            n = SCALE + sum(old[j] if a else new[j] for a, j in outgoing)
            new[state] = -((-n) // len(outgoing))
        if step == 24:
            return old, max(new[s] - old[s] for s in old)
        old = {s: value - new[FULL] for s, value in new.items()}


def controls(graph, v):
    reduced = slack(graph, v, ADVANCE_COST - 1)
    require(sum(x < 0 for x in reduced.values()) == 250, "slope control")
    changed = v.copy()
    changed[START] -= 100
    require(slack(graph, changed, ADVANCE_COST)[START] < 0, "price control")
    # Omitting multiplicities is wrong even for equal normalized destinations.
    collapsed = {s: list(dict.fromkeys(o)) for s, o in graph.items()}
    require(sum(map(len, collapsed.values())) == 6652, "multiplicity control")
    require(any(x < 0 for x in slack(collapsed, v, ADVANCE_COST).values()),
            "collapsed graph passed the certificate")
    print("Controls: 535261 fails at 250 states, altered seed and collapsed arrows rejected")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--local-only", action="store_true", help="skip price regeneration")
    args = parser.parse_args()
    graph = geometry()
    prices = read_prices(Path(__file__).with_name("strip-potential.txt"), graph)
    certificate(graph, prices)
    if not args.local_only:
        rebuilt, bound = rebuild(graph)
        require(rebuilt == prices and bound == ADVANCE_COST, "price regeneration")
        print("Regeneration: all 992 pass-23 prices match, pass-24 increment 535262")
    controls(graph, prices)
    print("PASS: independent strip certificate")


if __name__ == "__main__":
    main()
