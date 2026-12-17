"""Eden FPP v5. Run with Python 3.12, no input files.

Check only the scalar arithmetic. The local certificates, corrected moment
drift, probabilistic estimates and their hypotheses are proved separately
in Lean. A failed last-digit probe concerns the stated rational relaxation.
"""
from fractions import Fraction as F

if not __debug__:
    raise SystemExit("Run without -O")


def odd(x, terms=3):
    """Lower bound on log(1+x) from the positive odd series."""
    assert x >= 0
    y = F(x) / (x + 2)
    return sum(2*y**k / k for k in range(1, 2*terms, 2))


def report(label, value):
    print(f"{label}\t{value}")


# Upper speed. The Lean normalization multiplies all eight shifts by 36.
coeff = (17251883998979025486161373369, 1585125221639287964240049605,
         1400888352315091654420631544, -126522834545211796154836750,
         52031177553074419848808780, 40515865848388599739863611,
         -29468063462297882468399847, -2562097895166140435700935)
N = sum(k*w for k, w in enumerate(coeff, 1))
assert N == 24395186016480318590202839368
assert 36*N == 878226696593291469247302217248
upper = F(10**28, N)
assert upper * F(36*N, 36000000000000000 * 10**13) == 1
ceiling = F(409916939894, 10**12)
assert ceiling - F(1, 10**12) < upper < ceiling
report("upper_speed_numerator", N)
report("upper_scaled_numerator", 36*N)
report("upper_exact", upper)
report("upper_decimal_slack", ceiling - upper)

# Lower projection rounding, including both input masses at every gap.
T, Q, K = 2**53, 2**72, 1000799917193443
assert divmod(2**59, 576) == (K, 320)
assert F(1, K+1) < F(576, 2**59) < F(1, K)
report("eta_increase", F(1, K) - F(576, 2**59))
assert 2*Q * (2**87 * 5**156) == 16 * 10**156
for d in range(17):
    error = (134+d)*134*T**2
    cap = 4718592*T**2 - error//2
    assert cap >= 0 and F(2*cap + error, 2*Q*T**2) == F(576, 2**59)
    assert K*(2*cap + error) <= 2*Q*T**2 < (K+1)*(2*cap + error)

# Every row costs at most 16980 in 10000*sq + mark, initially zero.
L, B, tangent = 98000000000, 576902, 576994
W = 2*L + 1
mark = (0, 17, -17, -995, 995)
moment = F(16980*W - min(mark), 10000)
initial = 4 + 2 + (moment + tangent**2) / (2*tangent)
assert B-1 < initial < B
report("initial_price_cap", initial)

# The omitted log(2) series is bounded by a geometric tail.
log2 = F(6931471808, 10**10)
assert odd(1, 9) + 2*F(1, 3)**19 / (19*(1-F(1, 9))) < log2
fee, s, discount = F(27387676, 10**6), F(1, 26760), F(3736850956134, 10**17)
assert fee - F(1, 10**6) < 40*log2 - odd(F(2**40, 8*L)-1) < fee
assert discount < odd(s) < discount + F(1, 10**17)
v = F(249838716420216616426559656, 10**26)
assert v == F(31229839552527077053319957, 12500000000000000000000000)
rate = v + F(W+1, 4*K)
bound = (discount * (2*L-B) / (2*rate) - fee) / (s*L)
lower = F(400234241705, 10**12)
assert F(400234239066, 10**12) < lower < bound < lower + F(1, 10**12)
assert F(N, 10**28) == 1/upper < 1/lower == F(10**12, 400234241705)
assert upper - lower < F(96827, 10**7)
report("interval_width", upper - lower)
report("reciprocal_closed_lower", 1/upper)
report("reciprocal_open_upper", 1/lower)
assert bound - discount / (2*rate*s*L) < lower  # B+1
report("lower_rate", rate)
report("lower_rational", bound)
report("lower_decimal_slack", bound-lower)

# Point mean from the rectangle price at half the distance.
n, tilt, M = 10**6, F(122, 10000), F(41491965, 100)
shell, gain = F(15201805, 10**6), F(12126179797, 10**12)
assert shell - F(1, 10**6) < 22*log2 - odd(F(2**22, 4*n)-1) < shell
assert gain < odd(tilt) < gain + F(1, 10**12)
mean_cap = (upper*tilt*n + 2*shell) / gain
assert n*lower == F(400234241705, 10**6)
assert M - F(1, 1000) < mean_cap < M
report("mean_lower", n*lower)
report("mean_upper_rational", mean_cap)
report("mean_upper_slack", M-mean_cap)

# Each row specifies side, endpoint, tilt, log floor times 10^12, q and k.
# Compare exp(u) with q/2^k. Only early tails have the extra factor 8n.
tails = []
for early, a, t, z, q, k in (
    (True,  395000, F(1325, 100000),  13162986526, F(8, 7),       50),
    (False, 418000, F(737, 100000),   -7397292954, F(1501, 1000), 17),
    (True,  389600, F(273, 10000),    26934001240, F(10, 7),     208),
    (False, 425250, F(2429, 100000), -24589868162, F(10, 7),     183),
):
    g = F(z, 10**12)
    estimate = odd(t) if early else odd(1-2*t, 9) - log2
    assert 0 < t < 1 and g < estimate < g + F(1, 10**12)
    u = a*t - g*n*lower if early else -a*t - g*M
    slack = odd(q-1) - k*log2 - u
    assert 0 < slack < log2  # k+1 fails this comparison
    assert odd(q-1-F(1, q.denominator)) - k*log2 < u
    tails.append((8*n if early else 1)*q / 2**k)
    report(f"exponent_slack_{a}", slack)
    report(f"tail_{a}", tails[-1])

narrow = 1 - tails[0] - tails[1]
wide_error = tails[2] + tails[3]
assert F(99998854, 10**8) < narrow < F(99998855, 10**8)
assert F(144, 10**57) < wide_error < F(145, 10**57)
report("narrow_joint_lower", narrow)
report("wide_joint_error", wide_error)
