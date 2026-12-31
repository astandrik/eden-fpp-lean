"""Match the public certificate to a numeric extract, optional Lean inputs and Section 18.2, without executing run.py."""
import ast
import base64
import hashlib
import itertools
import json
import lzma
import re
import sys
from fractions import Fraction
from pathlib import Path

if not (__debug__ and sys.flags.isolated and sys.flags.no_site):
    raise SystemExit("Use python3.12 -IB -S match_upper.py")

root = Path(__file__).resolve().parent
candidate = root / "upper"
N = 244709083731903178


def read(file, digest):
    raw = file.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, file
    return raw.decode()


def unique(pattern, text):
    result, = re.findall(pattern, text, flags=re.M)
    return result


def projection(lean):
    data = read(lean/"W7Data.lean", "753fceab3d41cd205d685e22b72f08288bf8a18f8f5f251db0d085bdfced1658")
    gauge = read(lean/"W7Gauge.lean", "d794b87b3474459c683c9945784fe42f2ef95b40c94452e242de7b9cb610a1db")
    def vector(key):
        value = unique(r"^def " + key + r" : List (?:Nat|Int) := (.*)$", data)
        return ast.literal_eval(value)

    def scalar(key):
        return int(unique(r"^def " + key + r" : (?:Nat|Int) := (\d+)$", data))

    aux = ast.literal_eval(unique(r"^def auxSpecs : [^=]+= (\[[^\]]+\])", gauge))
    matrices={}
    def number(literal):
        tag, value = literal.strip().split()
        assert tag in ("Int.ofNat", "Int.negSucc")
        n = int(value, 0)
        assert n >= 0
        return n if tag == "Int.ofNat" else -n-1

    def matrix(name, u):
        names = unique(r"^  \| " + str(u) + r" => \[(entry" + name + r"\d+_[^\]]+)\]$", data)
        result = []
        for row in names.split(", "):
            assert re.fullmatch(r"entry" + name + r"\d+_\d+", row)
            result.append(entries[row])
        return result

    entries = {k: list(map(number, v.split(","))) for k, v in
               re.findall(r"^private def (entry[KXZ]\d+_\d+) : List Int := \[(.+)\]$", data, re.M)}

    assert len(entries)==11*(len(vector("sites"))+len(vector("skew"))+len(vector("raw")))
    for name in ("K","X","Z"):
        matrices[name]=[matrix(name,u)for u in range(11)]
    steps=[]
    for i,j in itertools.product(range(3),repeat=2):
        taps = unique(r"^  \| " + str(i) + ", " + str(j) + r" => (.+)$", data)
        steps.append(ast.literal_eval(taps))
    values={k:scalar(k) for k in ("D","b","stepUnit","Lam","depth","count")}
    values.update({k:vector(k)for k in ("masks","theta","shifts","pp","aux","raw","sites","skew")})
    return dict(parameters=values,auxiliary=[list(q)for q in aux],matrices=matrices,taps=steps)

def compare(bundle, revised, manuscript, q, changes):
    def vector(k):return bundle["parameters"][k]
    def scalar(k):return bundle["parameters"][k]
    assert [scalar(k) for k in ("D", "b", "stepUnit", "Lam")] == [10**12, 10**17, 10**16, 1]
    assert q["masks"] == vector("masks") and q["bias"] == vector("theta")
    assert q["depth"] == scalar("depth") == 5 and scalar("count") == 11
    literal = unique(r"^def revised : Change :=\s*⟨([0-9\s,\-]+)⟩$", revised)
    assert changes == [int(n) for n in literal.split(",")]
    assert len(changes) == 12
    parts = re.findall(r"^([1-4])&\\\((-?\d+)\\\)&\\\((-?\d+)\\\)&([5-8])&\\\((-?\d+)\\\)\\\\$", manuscript, re.M)
    assert len(parts) == 4
    for k, row in enumerate(parts, 1):
        assert list(map(int, row)) == [k, changes[k-1], changes[k+7], k+4, changes[k+3]]

    g = q["ALIEN_UPPER_GAUGE_V3"]
    coeffs = vector("shifts") + vector("pp")
    start = q["shifts"] + g["rim_pp"]
    assert [x+y for x, y in zip(start, changes, strict=True)] == coeffs
    weights = [*range(1, 9), *range(1, 5)]
    def dot(v):
        return sum(x*y for x, y in zip(v, weights, strict=True))
    assert dot(start) == 244709030338783178
    assert dot(changes) == 53393120000 and dot(coeffs) == N
    aux = bundle["auxiliary"]
    assert len(aux) == 33 and [list(v[:3]) for v in aux] == g["RAW_SPECS"]
    assert [v[-1] for v in aux] == g["rim_raw"] == vector("aux")
    for i, j in itertools.product(range(3), repeat=2):
        taps = bundle["taps"][3*i+j]
        assert [m[i][j] for m in q["steps"]] == taps
    assert len(q["steps"]) == 15

    sites = [3*k+i for k in range(-3, 7) for i in range(3) if i == 0 or k in (2, 3)]
    skew = [3*k+i for k in range(-4, 9) for i in range(3) if i == 0 or 0 <= k <= 6]
    raw = sorted(set(range(3, 21)) | set(range(-18, 28, 3)))
    assert raw == q["rawSupport"] == vector("raw") and q["rawMultiplier"] == 1
    assert vector("sites") == sites and vector("skew") == skew
    assert sum(len(t) for data in bundle["matrices"].values() for t in data) == 11*(len(sites) + len(skew) + len(raw))
    for u in range(11):
        assert bundle["matrices"]["K"][u] == q["sites"][u]
        for key, support, column in [("X", skew, "flux"), ("Z", raw, "rawFlux")]:
            lookup = {x: i for i, x in enumerate(support)}
            pairs = [(i, j) for i, j in itertools.combinations(support, 2)
                     if key == "Z" or i//3 <= 4 or i % 3 or j % 3]
            expected = [[0]*len(support) for _ in support]
            for (s, t), val in zip(pairs, q[column][u], strict=True):
                i, j = lookup[s], lookup[t]
                expected[i][j], expected[j][i] = val, -val
            assert bundle["matrices"][key][u] == expected
    return 11 * sum(len(a)**2 for a in (sites, skew, raw))


def main():
    run = read(candidate/"run.py", "b868860c4dd5c61a56ca5b29d3d8f8a933f7a08d2f4125e58c3e300d8c15c582")
    src = ast.parse(run)
    def literal(key):
        entry, = [a for a in src.body if isinstance(a, ast.Assign) and
                  len(a.targets) == 1 and getattr(a.targets[0], "id", None) == key]
        return ast.literal_eval(entry.value)
    compressed = base64.b64decode(literal("ENCODED"), validate=True)
    raw = lzma.decompress(compressed, memlimit=64 << 20)
    assert hashlib.sha256(raw).hexdigest() == "d9b92700584a62db4b7fbd66453e246f00a9784fd392b24303699e08adbc0bb1"
    if len(sys.argv) not in (1,2):
        raise SystemExit("Usage: match_upper.py [path-to-assembled-current-src]")
    bundle = json.loads(read(root/"parameters.json", "f0b2d33e3f91c97f11d0b4862d611390af854618da2e6b92b75049f8e1e90d29"))
    if len(sys.argv)==2:
        assert projection(Path(sys.argv[1]).resolve())==bundle
        print("Reconstructed W7Data and W7Gauge agree with the numeric extract.")
    revised = (root/"CurrentRadius7.lean").read_text()
    text = (root/"eden-fpp-v7.tex").read_text()
    cells = compare(bundle, revised, text, json.loads(raw), literal("CHANGE"))
    claim = json.loads((candidate/"claim.json").read_bytes())
    assert claim == {"interval": ["3/10", str(Fraction(10**17, N))]}
    assert "ea7a125c0040b7586f3b02e620bf318d6b5acf57" in text
    print("Matched 12 increments, 135 stencil entries, 33 auxiliary coefficients and",
          cells, "matrix entries. Upper endpoint", claim["interval"][1])


if __name__ == "__main__":
    main()
