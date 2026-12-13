"""An address-free Burnside count of the ordinary words in the Eden comparison.

Only the Python standard library is needed. No producer, array, packed address,
sweep or saved graph is read. The final regression expectations are separate
from the enumeration. See BURNSIDE.md for the alphabet and the proof.
"""
from argparse import ArgumentParser
from functools import cache
from itertools import product
from math import lcm

# First occupied lag of each letter in order, with None for an empty row.
FIRST = {
    "G": (None, 4, 3, 2, 2, 0, 0, 0),
    "O": (None, 3, 2, 1, 1, 0, 0),
    "T": (None, 3, 2, 1, 0, 0, 0, 0, 1),
    "M": (None, 2, 1, 0, 0, 1),
}
CAP = dict(G=4, O=3, T=3, M=2)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def domains(n, phase, gap):
    # For one or two leaders, fix the leader positions and leave only
    # their setwise stabilizer to act. M uses all cyclic positions.
    if phase == "G":
        return [(5, 6, 7), range(5)] + [range(4)]*(n-3) + [range(5)]
    if phase == "O":
        return [(5, 6)] + [range(5)]*(n-1)
    if phase == "M":
        return [range(6)]*n
    require(phase == "T" and 1 <= gap <= n//2, "leader separation")
    out = [range(4)]*n
    if gap == 1:
        out[0] = out[1] = (4, 5, 6, 7)
        out[2] = out[-1] = (0, 1, 2, 3, 8)
    else:
        out[0] = out[gap] = (6,)
    return out


def allowed(phase, gap, lag, selective, a, b, c, d):
    """Test the center b and the pair b,c with their two outside neighbors."""
    if selective and b == 1:
        low, high = sorted((lag[a], lag[c]))
        D = CAP[phase]
        if high < D or (phase == "G" and low < D):
            return False
        if phase in ("O", "T") and low < D-1:
            return False

    if phase in ("G", "O") and b == 6 and not (min(a,c) < 2 and max(a,c) >= 3):
        return False
    if phase == "G":
        if b == 7 and sorted((a,c)) != [0,2]:
            return False
        if b == 4 and not (min(a,c) < 2 and max(a,c) >= 5):
            return False
        if a < 2 and d < 2 and (b,c) in ((5,3),(3,5)):
            return False
    if phase == "O":
        if b == 4 and min(a,c) >= 2:
            return False
        if b == 3 and max(a,c) < 3 and min(a,c) < 2:
            return False
        if b in (3,5) and c in (3,5) and a < 2 and d < 2:
            return False
    if phase == "T" and gap == 1:
        if b == 8 and not (min(a,c) < 2 and max(a,c) == 6):
            return False
        if b == 7 and min(a,c) >= 2:
            return False
        if 4 <= b <= 7 and 4 <= c <= 7:
            if b < 6 and c < 6:
                return False
            if (b == 6 and a < 2 and c < 6) or (c == 6 and d < 2 and b < 6):
                return False
            if b == c == 6 and a < 2 and d < 2:
                return False
    if phase == "M" and b == 5 and sorted((a,c)) != [0,4]:
        return False
    return True


def count(n, phase, selective, gap=0, brute=False):
    require(n >= 7, "need disjoint flanks of an adjacent pair")
    dom = domains(n, phase, gap)
    empty = CAP[phase] + int(not selective)
    lag = tuple(empty if v is None else v for v in FIRST[phase])
    good = {q for q in product(range(len(lag)), repeat=4)
            if allowed(phase, gap, lag, selective, *q)}

    def valid(x):
        # Direct cyclic predicates for the fixed-word sums and small controls.
        if phase == "M":
            if 4 not in x or x.count(3)+x.count(4) < 3:
                return False
            for i, v in enumerate(x):
                if v == 3 and x[i-1] not in (3,4):
                    j = i
                    while x[j % n] == 3:
                        j += 1
                    if x[j % n] != 4:
                        return False
        if phase == "O" and not any(lag[j] == 1 for j in x):
            return False
        y = x+x[:3]
        if any(y[i:i+4] not in good for i in range(n)):
            return False
        heights = [lag[j] for j in x]
        charge = 0
        for level in range(max(heights)):
            charge += sum(heights[i-1] > level >= heights[i] for i in range(n))-1
        return charge <= 6

    def identity():
        # Sum over prefixes ending in the last three letters. At position
        # zero we always have a leader, so the final rise back to zero is zero.
        def leaders(seen, x):
            if phase == "O":
                return int(seen or lag[x] == 1)
            if phase == "M":
                return min(3, seen+int(lag[x] == 0))
            return 0

        def run(status, x):
            # 0 = outside, 1 = bare so far, 2 = backed. The initial 4 in
            # M backs any open run that wraps around the seam.
            if phase != "M":
                return 0
            if x == 4:
                return 2
            if x == 3:
                return max(1, status)
            return -1 if status == 1 else 0

        scaled = lcm(*range(1,n+1)) if phase == "M" else 1
        first = (4,) if phase == "M" else dom[0]
        total = 0
        for a,b,c in product(first, dom[1], dom[2]):
            @cache
            def walk(i, tail, rise, peak, seen, status, roots):
                last = tail[-1]
                if i == n:
                    if rise-peak > 6 or (phase == "M" and seen != 3):
                        return 0
                    if phase == "O" and not seen:
                        return 0
                    if not (tail+(a,) in good and tail[1:]+(a,b) in good
                            and (last,a,b,c) in good):
                        return 0
                    # Undo the extra root at a backed leader in phase M.
                    return n*scaled//roots if phase == "M" else 1
                ways = 0
                for x in dom[i]:
                    if tail+(x,) not in good:
                        continue
                    next_status = run(status,x)
                    cost = rise + max(0,lag[x]-lag[last])
                    if next_status < 0 or cost > empty+6:
                        continue
                    ways += walk(i+1, tail[1:]+(x,), cost, max(peak,lag[x]),
                                 leaders(seen,x), next_status,
                                 roots+int(phase == "M" and x == 4))
                return ways

            status = seen = 0
            for x in (a,b,c):
                status = run(status,x)
                seen = leaders(seen,x)
                if status < 0:
                    break
            if status >= 0:
                peak = max(lag[b],lag[c])
                total += walk(3, (a,b,c), peak, peak, seen, status,
                              (a,b,c).count(4) if phase == "M" else 0)
            walk.cache_clear()
        require(total % scaled == 0, "root normalization")
        return total//scaled

    def fixed(k, sign):
        # Each cycle of i -> k + sign*i must carry one common letter.
        cycles = []
        used = set()
        for start in range(n):
            if start in used:
                continue
            j, cycle = start, []
            while j not in used:
                cycle.append(j)
                used.add(j)
                j = (k+sign*j) % n
            cycles.append(cycle)
        choices = [set.intersection(*(set(dom[j]) for j in orbit)) for orbit in cycles]
        result = 0
        for values in product(*choices):
            word = [0]*n
            for orbit, v in zip(cycles,values):
                for i in orbit:
                    word[i] = v
            result += valid(tuple(word))
        return result

    # Entries are (offset, sign) for the residual symmetry group.
    group = [(0,1),(gap,-1)]
    if phase == "M":
        group = list(product(range(n),(1,-1)))
    elif phase == "T" and 2*gap == n:
        group += [(gap,1),(0,-1)]

    ident = identity()
    rotations = sum(fixed(k,s) for k,s in group if s == 1 and k)
    if phase == "M":
        # Conjugation by a rotation adds an even offset to the reflection.
        # With one axis class (odd n) or two (even n), one count per class suffices.
        reflections = n*fixed(0,-1) if n%2 else (n//2)*(fixed(0,-1)+fixed(1,-1))
    else:
        reflections = sum(fixed(k,s) for k,s in group if s == -1)
    total = ident + rotations + reflections
    require(total % len(group) == 0, "nonintegral orbit count")
    result = total//len(group)
    if brute:
        # Enumerate ordinary words directly for a tiny instance. Neither
        # the prefix recursion nor fixed-point counts are used in this test.
        representatives = set()
        words = 0
        for x in product(*dom):
            if valid(x):
                words += 1
                key = min(tuple(x[(k+s*i)%n] for i in range(n)) for k,s in group)
                representatives.add(key)
        require((words,len(representatives)) == (ident,result), "direct enumeration mismatch")
    return ident,rotations,reflections,len(group),result


def model(n, selective, brute=False, detail=False):
    out = []
    for phase in "GOTM":
        values = []
        for gap in (range(1,n//2+1) if phase == "T" else [0]):
            data = count(n,phase,selective,gap,brute)
            values.append(data[-1])
            if detail:
                print("fix",n,int(selective),phase,gap,*data)
        out.append(sum(values))
    return tuple(out)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--details", action="store_true", help="print the individual fixed-point sums")
    parser.add_argument("--self-test", action="store_true", help="compare two small direct enumerations")
    args = parser.parse_args()
    if args.self_test:
        for n, selective in [(7,True),(8,False)]:
            v = model(n,selective,True,args.details)
            print("Direct control",n,*v,sum(v))
        print("PASS: direct word and orbit controls")
        return
    for n, selective in [(12,False),(13,False),(13,True)]:
        v = model(n,selective,False,args.details)
        print("Words",n,"selective" if selective else "previous",*v,sum(v))
        if n == 13 and selective:
            print("Eligible starts",8*(v[0]+v[1]))
            print("Mask states",8*sum(v))
    print("PASS: Burnside sums and divisibility")


if __name__ == "__main__":
    main()
