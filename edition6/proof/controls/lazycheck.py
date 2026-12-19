#!/usr/bin/env python3
"""Independent integer and rational controls for the flat-start comparison.

Usage: python3 -IB -S lazycheck.py path/to/TrData.lean
The input may also be the directory containing TrData.lean. Only this file
is read. The finite examples test the calculation but do not replace the
formal all-width theorem or establish the separate local window comparisons.
"""
import argparse
from collections import defaultdict
from fractions import Fraction as F
import hashlib
import json
from math import comb, isqrt
from pathlib import Path
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit('Run python3 -IB -S lazycheck.py path/to/TrData.lean')


def read_input(path):
    raw = path.read_bytes()
    text = raw.decode('utf-8')
    pattern = r'^def scalar .*? := \(\[([\d, ]+)\] : List ℕ\)'
    weights, = re.findall(pattern, text, re.M)
    law = dict(enumerate(map(int, weights.split(',')), start=-9))
    assert len(law) == 19 and sum(law.values()) == 10**26
    assert all(law[z] == law[-z] > 0 for z in law)
    denom, = map(int, re.findall(r'^def den01 : ℕ := (\d+)$', text, re.M))
    assert denom == 2*10**52
    rows = {}
    for label, payload in re.findall(r'def (\w+) : Row01 :=\s*\[([^\]]+)\]', text):
        assert label not in rows
        triple = r'\((\d+), (-?\d+), (\d+)\)'
        assert not re.sub(triple,'',payload).replace(',','').strip()
        parts = [tuple(map(int,p)) for p in re.findall(triple,payload)]
        assert parts and sum(w for w,_,_ in parts) == denom
        assert all(w>0 and c in range(4) for w,_,c in parts)
        rows[label] = parts
    assert len(rows) == 295
    return law, rows, denom, hashlib.sha256(raw).hexdigest()


def insert(dist, rows):
    out = defaultdict(int)
    for atom, mass in dist.items():
        base = 0
        if atom is None or atom[0] <= -12:
            key = 'empty0'
        elif atom[0] >= 13:
            base = atom[0]
            key = 'free01_%d' % atom[1]
        else:
            key = 'line0_%02d' % (4*(atom[0]+11)+atom[1])
        for weight,y,mark in rows[key]:
            out[base+y,mark] += mass * weight
    return out


def fold(dist):
    out = defaultdict(int)
    for (x,_), mass in dist.items():
        out[x] += mass
    return out


def direct(m,x):
    return F(sum(abs(x+j)*comb(2*m,m+j) for j in range(-m,m+1)), 4**m)


def ordinates(m,n):
    # All values have denominator 4^m. Recover the heights from second differences.
    a = comb(2*m,m)
    values = [m*a]
    slope = a
    for x in range(n):
        values.append(values[-1]+slope)
        a, residual = divmod(a*(m-x),m+x+1)
        assert residual == 0
        slope += 2*a
    assert values[n] >= n*4**m
    k = min(79,n)
    assert direct(m,k) == F(values[k],4**m)
    return values


def harmonic(n):
    return sum(F(1,j+1) for j in range(n))


def transfer(N, law, rows, denom):
    dist = insert({None:1}, rows)
    t = denom
    levels = fold(dist)
    assert max(levels) <= 9
    for j in range(N+1):
        n = N-j
        m = 172*(n+1)
        assert sum(levels.values()) == t
        y = ordinates(m,7*max(100,max(levels)+20))
        z = F(sum(w*y[7*max(x-9,0)] for x,w in levels.items()), t*4**m)
        budget = z+53*harmonic(n)
        if j == 0:
            initial = budget
            assert initial == direct(m,0)+53*harmonic(n)
        else:
            actual = sum(a*b*y[7*max(x+v-9,0)] for x,a in prior.items() for v,b in law.items())
            even = sum(a*b*y[7*abs(max(x-9,0)+v)] for x,a in prior.items() for v,b in law.items())
            divisor = before*10**26*4**m
            assert z == F(actual,divisor) <= F(even,divisor) <= previous-53*harmonic(n)
        if j < N:
            prior,before,previous = levels,t,budget
            dist = insert(dist,rows)
            levels = fold(dist)
            t *= denom
    price = 2+F(sum(w*x for x,w in levels.items()),t)
    assert price <= 11+initial/7


def small_checks(law,V):
    # Every second difference over the full support and three exterior positions.
    pulse = {0:1}
    checked = 0
    for m in range(41):
        assert sum(pulse.values()) == 4**m
        assert all(comb(2*m,m+j) == q for j,q in pulse.items())
        assert all((m+1)*abs(pulse.get(x,0)-pulse.get(x+1,0)) <= 4**m
                   for x in range(-m-1,m+1))
        heights = []
        for x in range(-m-3,m+4):
            y = sum(abs(x+v)*w for v,w in pulse.items())
            if x == 0:
                assert y == m*pulse[0]
            elif x > 0:
                assert heights[-1] <= y <= heights[-1]+4**m
            heights.append(y)
            if len(heights) >= 3:
                assert y+heights[-3]-2*heights[-2] == 2*pulse.get(x-1,0)
                checked += 1
        pulse = {x:pulse.get(x-1,0)+2*pulse.get(x,0)+pulse.get(x+1,0)
                 for x in range(-m-1,m+2)}
    assert checked == 1845
    # A variance comparison alone misses a positive gap at (172,21).
    diff = sum(w*direct(172,21+7*v) for v,w in law.items())/10**26-direct(344,21)
    assert diff > F(47,1000)
    # At 171 steps even the proposed correction is insufficient.
    J = 44826624
    m = 171*J
    assert m == 87552**2 and 0 < J-1 < 31496581530
    bad = (49*V-F(171,2))/(2*isqrt(m))-63*49*V/(m+1)-F(53,J)
    assert bad > F(595,10**9)
    # The smaller central constant fails at this particular split point.
    q = 3073*F(comb(2048,1024),4**1024)**2
    assert F(318335,10**6) < q/3 < F(318336,10**6)
    # The coefficient 0.318334 is valid with a different split at 1100.
    t = F(comb(2200,1100),4**1100)**2
    assert 1100*t < F(318238,10**6) and 3301*t < F(955002,10**6)
    return dict(second_differences=checked, omitted_error_gap=diff,
                steps171_violation_lower_bound=bad, Q1024=q, Q1100=3301*t)


def endpoint(V):
    R = 3149658153
    T = 5*R
    n = 2*T
    D = 4*R
    L = D-1179755
    B = 187887
    assert n <= 2**35 and 49*V <= 86
    assert 86*63 + F(172*171,8) < 53*172 and 53*36 == 1908
    m = 172*(n+1)
    assert m == 5417412023332
    bound = F(318336,10**6)*m
    assert (7*(B-12)-1908)**2 < bound <= (7*(B-11)-1908)**2
    eps = F(1024+58*2,2**61)+F(6,4096*250000000000)
    assert eps == F(894213798957,140737488355328000000000000)
    speed = F(249075553320840493662526434,10**26)
    r = speed + F(4,10**6)+F(3,16384)+F(T,2)*eps
    assert r == F(4279492819507716305275647733993650481,1717986918400000000000000000000000000)
    u = F(1,39632)
    w = u/(u+2)
    ell = 2*(w+w**3/3+w**5/5)
    cap, gap = F(1609457914,10**9), F(1195,100)
    dx = ell*(L-B)/r-cap
    dy = ell*(D-B)/r-cap-gap
    target = F(401430268786,10**12)
    cost = target*u*L
    assert 40 <= cost <= min(dx,dy) <= max(dx,dy) < cost+u*L/10**12
    return dict(start_bound=B, starting_width=n+1, squared_room=F((7*(B-11)-1908)**2)-bound,
                horizontal_room=dx-cost, vertical_room=dy-cost, conditional_endpoint=target)


def decimal_floor(x):
    num = x*10**16
    assert num >= 0
    a,b = divmod(num.numerator//num.denominator,10**16)
    return f'{a}.{b:016d}'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input',type=Path,help='TrData.lean or its containing directory')
    parser.add_argument('--expected-input',help='require this SHA-256 digest of TrData.lean')
    args = parser.parse_args()
    path = args.input/'TrData.lean' if args.input.is_dir() else args.input
    law,rows,denom,digest = read_input(path)
    if args.expected_input and args.expected_input != digest:
        raise SystemExit('Unexpected TrData.lean digest')
    variance = F(sum(x*x*w for x,w in law.items()),10**26)
    assert variance == F(87688809832696100242846573,5*10**25)
    for N in (1,4,10):
        transfer(N,law,rows,denom)
    result = dict(input_sha256=digest, variance=variance, physical_steps=15,
                  **small_checks(law,variance), **endpoint(variance))
    result['display'] = 'Fractional values rounded down to 16 decimal places after the exact checks'
    print(json.dumps({k:decimal_floor(v) if isinstance(v,F) else v for k,v in result.items()},
                     indent=1,sort_keys=True))


if __name__ == '__main__':
    main()
