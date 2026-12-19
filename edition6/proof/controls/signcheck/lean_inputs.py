"""Decode certificate numerals from a flat directory of Lean sources.

This reader only accepts the data grammar used by the v6 proof. It neither
executes the input files nor uses a solver output, an olean, or a build log.
"""
from array import array
from functools import lru_cache
from pathlib import Path
import hashlib
import json
import re
import struct
import sys

if not __debug__ or sys.byteorder != 'little':
    raise RuntimeError('Use a non-optimized Python on a little-endian host')
K = 1 << 60
N = 312 * 108
KEYS = [(d, m, n) for d in range(17) for m in range(3) for n in range(3)
        if (d or m <= n) and (d != 16 or m == 0)]
assert len(KEYS) == 144


def groups(key):
    d, m, n = key
    return [0, 1] if d == 0 and m and n else [0]


def name(key):
    return '%02d%d%d' % key


def sha(data):
    return hashlib.sha256(data).hexdigest()


def atlas(text, count):
    """Read four channel words. The first 3072-bit limb is the least significant."""
    pat = r'\(edenPanel% (\d+) \[(0x[\da-f]+(?:,0x[\da-f]+)*)\]\)'
    assert re.sub(pat, '#', text) == '(quad # # # #)'
    result = [None] * (count * 4)
    for c, (n, packed) in enumerate(re.findall(pat, text)):
        limbs = [int(x, 16) for x in packed.split(',')]
        assert int(n) == count and len(limbs) == (count + 47) // 48 and count <= 192
        words = b''.join(x.to_bytes(384, 'little') for x in limbs)
        assert not any(words[count * 8:])
        result[c::4] = struct.unpack_from('<%dQ' % count, words)
    return result


def raw_matrix(text, key):
    tag = 'c' + name(key)
    pattern = 'def ' + tag + ' : List Atlas := [\n'
    assert text.count(pattern) == 1
    body, close = text.split(pattern)[1].split(']\n\nend EdenSix')
    assert not close.strip()
    lines = body.splitlines()
    assert len(lines) == 4 * (69 + key[0])
    out = []
    for j, line in enumerate(lines):
        assert line.startswith('  (quad ') and line.endswith(',' if j < len(lines)-1 else ')')
        fields = atlas(line[2:].rstrip(','), 69)
        assert max(fields) < 1 << 62
        out.append(array('q', (x - (1 << 61) for x in fields)))
    return out


def owns(h, m, x):
    return x == h or x < h - m


def classify(t):
    u, j = divmod(t, 104)
    return u, j // 4 - 12, j % 4


@lru_cache(None)
def bitmap(h, m, must):
    """The two descriptions use separate membership tests and coordinate orders.

    0 is inactive. 1 is admissible. 2 is an extra active test for delta 13.
    """
    result = bytearray(N)
    for t in range(312):
        u, j = divmod(t, 104)
        j //= 4
        center = 54 + h
        first = center + max(0, j - 12)
        strong = u == 0 or j >= 10
        if must:
            bands = [range(first, first + 1), range(first + u + 1, 108)] if strong else []
        elif j == 25 and u:
            bands = []
        elif strong:
            bands = [range(h + 16, 108)]
        else:
            bands = [range(h + 16, center - m), range(center, center + 1)]
        for band in bands:
            for z in band:
                assert 0 <= z < 108 and result[z * 312 + t] == 0
                result[z * 312 + t] = 2
    for u in range(3):
        for delta in range(-12, 14):
            if delta == 13 and u:
                continue
            for z in range(h - 38, 54):
                leader = z - max(0, delta)
                incoming = z + min(0, delta)
                strong = not u or incoming + 2 >= leader
                if not (strong or owns(h, m, leader)):
                    continue
                if must and not (strong and owns(leader, u, h)):
                    continue
                at = 312 * (z + 54) + 104 * u + 4 * (delta + 12)
                assert result[at:at+4] == b'\2' * 4
                result[at:at+4] = b'\1' * 4
    for q, v in enumerate(result):
        if v == 2:
            u, delta, _ = classify(q % 312)
            assert must and u and delta == 13
    # Strong inputs comprise 26+15+15 offsets. Weak inputs require ownership.
    canonical = 10928 - 224*h if must else 224*(92-h) + 80*(39-m)
    assert result.count(1) == canonical
    assert result.count(2) == (316 - 8*h if must else 0)
    return bytes(result)


def mask_pair(key, g, rhs):
    d, m, n = key
    i, a, j, b = (0, n, -d, m) if rhs else (-d, m, 0, n)
    need = bool(a and (not owns(j, b, i) or (i == j and b and bool(g) == rhs)))
    return (-i, a, need), bitmap(i, a, need)


def decode_rows(text):
    """Finite probabilities in source order. The row denominator is 2 times 10^52."""
    den = 2 * 10**52
    assert f'def den01 : ℕ := {den}\n' in text
    rows = {}
    triple = r'\((\d+), (-?\d+), (\d+)\)'
    for label, body in re.findall(r'def (\w+) : Row01 :=\s*\[([^\]]+)\]', text):
        assert label not in rows
        assert not re.sub(triple, '', body).strip().replace(',', '').strip()
        entries = [tuple(map(int, a)) for a in re.findall(triple, body)]
        assert entries and sum(q for q, _, _ in entries) == den
        assert all(q > 0 and 0 <= c < 4 for q, _, c in entries)
        rows[label] = entries
    assert len(rows) == 295
    basis = []
    for t in range(312):
        m, j, c = classify(t)
        if j == -12:
            label, shift = 'empty%d' % m, 0
        elif j == 13:
            label, shift = 'free01_%d' % c, 0
        else:
            label, shift = 'line%d_%02d' % (m, 4*(j+11) + c), max(j, 0)
        vec = [0] * 96
        used = set()
        for q, y, col in rows[label]:
            i = 4 * (y - shift + 14) + col
            assert 0 <= i < 96 and i not in used
            used.add(i)
            vec[i] = q*K // den
        assert 0 <= K-sum(vec) <= 29
        basis.append(vec)
    return basis


@lru_cache(None)
def decay(n):
    return K * 197**n // 200**n


class Source:
    def __init__(self, path):
        self.path = Path(path).resolve(strict=True)
        self.hashes = {}
        self.invariants()
        self.basis = decode_rows(self.read('TrData'))
        self.active = [[(k//4 - 14, k%4, w) for k, w in enumerate(b) if w] for b in self.basis]
        self.alpha = json.loads(self.read('GainCode').split(
            'def gainTab : List (List ℕ) :=', 1)[1].split('def gain (', 1)[0])
        assert len(self.alpha) == 3
        assert all(len(g) == 104 and g[-4:] == [0]*4 for g in self.alpha)
        assert all(0 <= a <= K for row in self.alpha for a in row)
        self.head, self.height = self.bank()

    def read(self, module):
        assert re.fullmatch(r'[A-Za-z0-9]+', module)
        p = self.path / (module + '.lean')
        assert p.is_file() and not p.is_symlink() and p.stat().st_size <= 64000000, module
        body = p.read_bytes()
        sig = sha(body)
        assert self.hashes.setdefault(module, sig) == sig, module
        return body.decode('utf-8')

    def root(self):
        entries = ''.join(f'{self.hashes[x]}  {x}.lean\n' for x in sorted(self.hashes))
        return sha(entries.encode())

    def invariants(self):
        # These checks catch the old scale and other common wrong-input errors.
        # They are not intended as a general parser or checker for Lean.
        fragments = {
            'S6Checks': ['def feeCap : Int := 1024', 'measure w.bank (panel 0 (2^61) x)',
                         'col d r i + 2^80*col d r (i+1)', 'select 78 nLanes'],
            'S6Numeric': ['def unit : Int := 2^60', 'def nLanes : Nat := 154*312',
                          'x + (y <<< (160*n))', 'select 56 nLanes', 'panel d (2^63)'],
            'S6Tree': ['def short (n w : Nat)', 'def everyCut', 'def under', 'count u ≤ 4096'],
            'S6Mask': ['def raster', '160*154*12', 'digitMark', 'let center := 54-d'],
            'S6Expand': ['q >>> (64*n)', 'x <<< (160*i)', 'return mkRawNatLit value'],
            'S6Literals': ['return mkRawNatLit v'],
            'S6Tag': ['structure RegionTag', 'theorem tagJoin', 'theorem tagFinish'],
            'S6Seal': ['far : twin u b d mr 0 xs = true'],
            'GainRound': ['def E : ℤ := 1024', 'def M : ℤ := 2^61', 'def K : ℤ := 2^60'],
            'SepCost': ['def bonus', 'def bill', '/ 2048'],
            'SepMask': ['def must', 'def shared', 'def admiss'],
            'TriRawFit': ['structure Fitted', '|atCap', '≤ 2^61']}
        for module, parts in fragments.items():
            text = self.read(module)
            assert all(s in text for s in parts), module

    def eta(self, m, h, x, c):
        return 0 if x >= h+13 else self.alpha[m][4*max(x-h+12, 0)+c]*decay(abs(h))//K

    def bank(self):
        book = self.read('S6Book')
        encoded = {}
        for label, body in re.findall(
                r'^def (\w+) : (?:Int|Nat) := \(edenWord% 24640 \[(.+)\]\)$', book, re.M):
            assert label not in encoded
            encoded[label] = [int(x, 16) for x in body.split(',')]
        assert set(encoded) == {'basis'+str(c) for c in range(4)} | {
            f'{kind}{k:02}' for k in range(26) for kind in ['fee', 'weight']}
        for c in range(4):
            fields = encoded['basis'+str(c)]
            assert len(fields) == 312
            for t, w in enumerate(fields):
                assert w == sum(self.basis[t][4*k+c] << (160*(23-k)) for k in range(24))
        head, height = array('q',[0])*N, array('q',[0])*N
        for kind, dest in [('fee', head), ('weight', height)]:
            for j in range(26):
                data = encoded[f'{kind}{j:02}']
                assert len(data) == 12
                for r, w in enumerate(data):
                    t = 12*j+r
                    m, offset, c = classify(t)
                    for zz in range(108):
                        z = zz-54
                        x = z + min(offset, 0)
                        dest[312*zz+t] = self.eta(m, z-max(0,offset), x, c) if kind == 'fee' else (
                            decay(max(abs(z)+2,abs(x))))
                    assert w == sum(a << (160*(23+i)) for i, a in enumerate(dest[t::312]))
            labels = ', '.join(f'{kind}{j:02}' for j in range(26))
            assert f'def {kind}Book : Nat := (pack 295680 [{labels}])' in book
        assert 'def book : Chart := ⟨quad basis0 basis1 basis2 basis3, feeBook, weightBook⟩' in book
        return head, height

    def supply(self, h, m, j, n):
        row = []
        for x in range(-68, 63):
            for c in range(4):
                t = 104*m + 4*(min(13,max(-12,x-h))+12) + c
                p = max(x,h)
                pushed = sum(a*self.eta(n,j,p+y,r) for y,r,a in self.active[t])
                row.append(self.eta(m,h,x,c)+pushed//K)
        return row
