"""Finite-distance arithmetic for the four vertical interval estimates.

Run python3 -IB -S bands.py with no external input. This checks sufficient
rational inequalities given the axial bounds and the moment and charging
lemmas. It does not prove those lemmas or the two axial bounds.
"""
from fractions import Fraction as Q
from math import factorial

if not __debug__:
    raise SystemExit('Enable Python assertions')

m = Q(401430268786, 10**12)
u = Q(10**17, 244506386786418781)
M = Q(41303255, 100)
N = 10**6
C = Q(6931471808, 10**10)


def P(x, terms=3):
    """Lower bound for log(1+x) from the positive odd series."""
    assert x >= 0
    w = Q(x, 2+x)
    return sum(2*w**(2*j+1)/(2*j+1) for j in range(terms))


def price(exponent, q, k):
    """Check exp(exponent) < q/(10000 * 2^k)."""
    coeff = Q(q, 10000)
    assert coeff >= 1 and k >= 0
    assert exponent < P(coeff-1) - k*C
    return coeff / 2**k


# Tail of 2*atanh(1/3) starting with degree 21.
assert P(1, 10) + Q(2, 21*3**21)/(1-Q(1, 9)) < C
# The polynomial multiplying exp(-3x) is (1+x+x^2/2)^2.
c = sum(Q(v*factorial(k), 4*3**(k+1)) for k, v in enumerate([4, 8, 8, 4, 1]))
assert c == Q(65, 81)
assert m*N == Q(401430268786, 10**6)

L, g, J, s = 500000, 135, 3811, Q(9365, 10**6)
ell, size = Q(9321420259, 10**12), Q(8939713, 10**6)
assert N == 2*L and 2*J+7 == 7629 and 7629+563 == 2**13
assert ell <= P(s) and 13*C - P(Q(563, 7629)) <= size
assert ell*m*g > Q(1, 2) and m*g*J - M/2 > 13
assert ell*(M/2-c*(g-1)) - s*L*u - size > Q(373487, 10**10)
print('Mean bounds verified')

# Early line threshold, late point threshold, width, cutoff, decimal tilts,
# early and late dyadic pairs, numerator and decimal power for failure.
rows = [
    (397200, 416200, 240, 4168, 1041, 761, 10460, 31, 14819, 18, 1, 5),
    (391000, 423400, 95, 10528, 2658, 2449, 14005, 198, 12890, 185, 1, 55),
    (395000, 418000, 155, 6453, 1612, 1188, 12561, 74, 11873, 43, 136, 15),
    (389600, 425250, 84, 11906, 3028, 2873, 18542, 256, 12669, 256, 39, 74),
]
for A, b, g, J, S, T, qe, ke, ql, kl, num, power in rows:
    s, t = Q(S, 10**5), Q(T, 10**5)
    assert g > 0 and s > 0 and 0 < t < Q(1, 2)
    assert N+g <= g*J and 3*P(s)*m*g >= 1
    D = m*N - c*(g-1)/2
    assert D > 0
    early = (2*J+7)*price(s*A - P(s)*D, qe, ke)
    lo = P(1-2*t, 9) - C
    # Use precisely the downward-rounded log(1-t) bound used by Lean.
    lo = Q(lo*10**13 // 1, 10**13)
    late = price(-t*b - M*lo, ql, kl)
    assert early+late <= Q(num, 10**power)
    print(f'[{A},{b}]   joint failure <= {num}/10^{power}')
