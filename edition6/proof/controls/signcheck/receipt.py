"""Expand the label tree and check the two partitions of each verified rectangle."""
from array import array
from collections import Counter
import re
from lean_inputs import KEYS, N, atlas, groups, mask_pair, name


def inventory(src):
    expected = {'S6Forest', 'S6Stamp', 'SepOr'}
    cases = {'k'+name(k)+str(g) for k in KEYS for g in groups(k)}
    for stem in expected:
        present = {f.stem for f in src.path.glob(stem+'k*.lean')}
        assert present == {stem + c for c in cases}, stem
    for stem in ('SepClose', 'S6Raw'):
        present = {f.stem for f in src.path.glob(stem+'[0-9]*.lean')}
        assert present == {stem+name(k) for k in KEYS}, stem
    for d in range(17):
        key = f'SepSector{d:02}'
        data = src.read(key)
        names = [name(k) for k in KEYS if k[0] == d]
        assert re.findall(r'^import SepClose(\d+)$', data, re.M) == names, key
        assert re.findall(r'^  · exact done(\d+)$', data, re.M) == names, key
        assert data.count('· omega') == 9-len(names), key


class Forest:
    def __init__(self, text, width):
        self.words = {'1': 1}
        self.branches = {}
        self.syntax = {}
        self.cuts = []
        for line in text.splitlines():
            if line.startswith('def item'):
                key, body, a, b = re.fullmatch(
                    r'def item(\d+) : Cut := ⟨(.+),(\d+),(\d+),0⟩', line).groups()
                assert int(key) == len(self.cuts)
                assert int(a) < 1 << 61 and int(b) < 1 << 61
                row = array('q', (x-(1 << 63) for x in atlas(body, width//4)))
                row.extend([int(a), int(b)])
                assert len(row) == width+2
                self.cuts.append(row)
            elif line.startswith('def wforest'):
                key, left, s, right = re.fullmatch(
                    r'def (wforest\d+) : Nat := node (\S+) (\d+) (\S+)', line).groups()
                assert key not in self.words and 0 < int(s) < 154*312
                a = self.words[left]
                b = self.words[right] << int(s)
                # After excluding coincident digits, one bit per 160-bit lane suffices.
                assert not (a & b) and b.bit_length() <= 154*312
                self.words[key] = a | b
            elif line.startswith(('def branchforest','def forest :')):
                key, expr = re.fullmatch(r'def (branchforest\d+|forest) : Tree := (.+)', line).groups()
                assert key not in self.syntax
                self.syntax[key] = expr
                tokens = iter(expr.replace('(', ' ( ').replace(')', ' ) ').split())
                self.branches[key] = self.decode(tokens)
                assert next(tokens, None) is None
        assert 0 < len(self.cuts) <= 256
        assert 'theorem clean : guard forest = true := by decide +kernel' in text
        self.leaves = self.branches['forest']
        assert 0 < len(self.leaves) <= 4096
        self.labels = self.expand()

    def decode(self, tokens):
        item = next(tokens)
        if item == '(':
            out = self.decode(tokens)
            assert next(tokens) == ')'
            return out
        if item == '.piece':
            length = int(next(tokens))
            word = self.words[next(tokens)]
            ray = int(re.fullmatch(r'item(\d+)', next(tokens)).group(1))
            assert length == word.bit_length() and word & 1 and ray < len(self.cuts)
            return [(0, length, word, ray)]
        if item == '.shift':
            shift = int(next(tokens))
            part = self.decode(tokens)
            return [(p+shift, n, w, j) for p,n,w,j in part]
        if item == '.branch':
            a = self.decode(tokens)
            dx = int(next(tokens))
            b = self.decode(tokens)
            return a + [(p+dx, n, w, j) for p,n,w,j in b]
        return self.branches[item]

    def expand(self):
        marks = array('H', [0]) * N
        for p, n, w, j in self.leaves:
            assert 0 <= p and p+n <= 154*312
            while w:
                lane = (w & -w).bit_length()-1
                t, k = divmod(p+lane, 154)
                assert 0 <= t < 312 and 23 <= k < 131
                i = (k-23)*312+t
                assert marks[i] == 0, 'two leaves assigned to one position'
                marks[i] = j+1
                w &= w-1
        assert set(marks)-{0} == set(range(1, len(self.cuts)+1))
        return marks


def partitions(text, forest, tag, d, width):
    """Walk the proof tree backwards from the complete interval. Check all references."""
    key = tag[1:5]
    assert f'import S6Forest{tag}\nimport S6Raw{key}\n' in text
    assert f'namespace EdenSix.R{tag}\n' in text
    assert f'theorem colsCount : c{key}.length = {width} := by decide +kernel\n' in text
    assert 'theorem funds : under forest book paymentR flagR = true := by decide +kernel\n' in text
    assert (f'theorem complete : Complete forest book {d} paymentL paymentR flagL flagR c{key} :=\n'
            f'  tagFinish colsCount clean funds okforest part0to{width}\n') in text
    left, right = {}, {}
    internal_left, internal_right = set(), set()
    left_blocks = 0
    for line in text.splitlines():
        if line.startswith('theorem ok'):
            a, b, c, term = re.fullmatch(
                r'theorem ok(\w+) : LeftTag \(leftPass book paymentL (\d+) flagL\) (\w+) := (.+)', line
            ).groups()
            assert a == c and b == str(d) and a in forest.branches and a not in left
            if term == '⟨by decide +kernel⟩':
                left[a] = len(forest.branches[a])
                left_blocks += 1
            elif term.startswith('tagShift '):
                shift, j = re.fullmatch(r'tagShift \(k:=(\d+)\) ok(\w+)', term).groups()
                assert forest.syntax[a] == f'.shift {shift} {j}' and j not in internal_left
                internal_left.add(j)
                left[a] = left[j]
            else:
                shift, j, k = re.fullmatch(r'tagTree \(k:=(\d+)\) ok(\w+) ok(\w+)', term).groups()
                assert forest.syntax[a] == f'(.branch {j} {shift} {k})'
                assert j != k and not internal_left.intersection([j,k])
                internal_left.update([j,k])
                left[a] = left[j]+left[k]
            assert left[a] == len(forest.branches[a])
        elif line.startswith('theorem part'):
            a, b, c, q, i, size, term = re.fullmatch(
                r'theorem part(\d+)to(\d+) : RegionTag forest book (\d+) flagR c(\d+) (\d+) (\d+) := (.+)',
                line).groups()
            a,b,i,size = map(int, [a,b,i,size])
            assert c == str(d) and q == key and (a,b) == (i,i+size) and 0 <= a < b <= width
            assert not (a % 2 or b % 2) and (a,b) not in right
            if term == '⟨by decide +kernel⟩':
                right[a,b] = [range(a,b)]
            else:
                u,j,k,v = map(int, re.fullmatch(
                    r'tagJoin part(\d+)to(\d+) part(\d+)to(\d+)', term).groups())
                assert (u,v) == (a,b) and a < j == k < b
                assert not internal_right.intersection([(u,j),(k,v)])
                internal_right.update([(u,j),(k,v)])
                right[a,b] = right[u,j]+right[k,v]
    assert set(left)-internal_left == {'forest'}
    assert set(right)-internal_right == {(0,width)}
    assert left['forest'] == len(forest.leaves)
    blocks = right[0,width]
    assert [i for r in blocks for i in r] == list(range(width))
    return dict(left_blocks=left_blocks, right_blocks=len(blocks), column_pairs=width//2)


def connection(src, key, g):
    d,m,n = key
    k = name(key)
    tag = 'k'+k+str(g)
    group = str(bool(g)).lower()
    text = src.read('SepClose'+k)
    assert f'import TriRawFit{k}\n' in text
    assert f'import S6Stamp{tag}\nimport SepOr{tag}\n' in text
    assert text.count('theorem rect') == len(groups(key))
    assert text.count('Raw.fitted'+k) == len(groups(key))+1
    assert f'theorem done{k} : Account {d} {m} {n} :=' in text
    if len(groups(key)) == 2:
        assert f'common Raw.fitted{k} rectk{k}0 rectk{k}1' in text
    else:
        assert f'separate Raw.fitted{k} (by unfold shared; omega) rectk{k}0' in text
    assert (f'theorem rect{tag} : ∃ rs, Rectangle {d} {m} {n} {group} rs :=\n'
            f'  instance_done (d:={d}) (m:={m}) (n:={n}) (g:={group}) (u:=EdenSix.R{tag}.forest)\n'
            f'    (l:=EdenSix.R{tag}.inkL) (r:=EdenSix.R{tag}.inkR)\n'
            f'    (by decide +kernel) Raw.fitted{k} i{tag}L i{tag}R EdenSix.R{tag}.complete') in text
    orient = src.read('SepOr'+tag)
    assert f'open EdenSix.R{tag} (inkL inkR)\n' in orient
    assert f'theorem i{tag}L : Strips inkL (bonus (left {d} {m}) (left 0 {n})) := by' in orient
    assert f'theorem i{tag}R : Strips inkR (bonus (left 0 {n}) (left {d} {m})) := by' in orient


class Panel:
    def __init__(self, src, key, g, raw):
        d,m,n = key
        self.key = key
        self.group = g
        self.tag = 'k'+name(key)+str(g)
        self.width = 4*(69+d)
        self.src = src
        self.raw = raw
        connection(src, key, g)
        text = src.read('S6Forest'+self.tag)
        assert f'namespace EdenSix.R{self.tag}\n' in text
        tree = Forest(text, self.width)
        self.parts = partitions(src.read('S6Stamp'+self.tag), tree, self.tag, d, self.width)
        self.labels = tree.labels
        self.cuts = tree.cuts
        self.parts['pieces'] = len(tree.leaves)
        self.parts['rays'] = len(tree.cuts)
        self.parts['ray_coefficients'] = len(tree.cuts) * self.width
        self.masks = []
        self.supply = []
        for side in ('L', 'R'):
            rhs = side == 'R'
            (k,a,forced), mask = mask_pair(key,g,rhs)
            assert f'def flag{side} : Nat := mask {k} {a} {str(forced).lower()}\n' in text
            self.masks.append(mask)
            encoded, = re.findall(r'^def supply'+side+r' : Atlas := (.+)$', text, re.M)
            paid = atlas(encoded, 131)
            coords = (0,n,-d,m) if rhs else (-d,m,0,n)
            assert paid == src.supply(*coords)
            assert f'def ink{side} : Four := fun c ↦ supply{side} c\n' in text
            assert f'def payment{side} : Nat := price book.head book.bank ink{side}\n' in text
            self.supply.append(array('q', paid))
        assert not any(x and not b for x,b in zip(self.labels,self.masks[1]))
        self.parts['positions'] = N
        self.parts['selected'] = sum(bool(x) for x in self.labels)
        self.parts['active_unselected'] = self.masks[1].count(1)+self.masks[1].count(2)-self.parts['selected']
        self.parts['active_unselected_canonical'] = sum(
            b == 1 and not x for x,b in zip(self.labels,self.masks[1]))
        self.parts['active_unselected_extra'] = self.parts['active_unselected']-self.parts['active_unselected_canonical']
        for key,mask in zip(('left','right'),self.masks):
            self.parts[key+'_inactive'] = mask.count(0)
            self.parts[key+'_canonical'] = mask.count(1)
            self.parts[key+'_extra'] = mask.count(2)


def count_pairs(base):
    """Count the two shared-donor alternatives as a union."""
    answer = Counter()
    def product(a, b):
        return a*b
    for title, pred in [('tested', bool), ('canonical', lambda x: x == 1)]:
        total, overlap, with_cut, both_cuts = 0, 0, 0, 0
        for p in base:
            left,right = p.masks
            x = sum(map(pred,left))
            total += product(x,sum(map(pred,right)))
            with_cut += x*sum(pred(y) and bool(t) for y,t in zip(right,p.labels))
        if len(base) == 2:
            a,b = base
            l = sum(pred(i) and pred(j) for i,j in zip(a.masks[0],b.masks[0]))
            r = sum(pred(i) and pred(j) for i,j in zip(a.masks[1],b.masks[1]))
            overlap = l*r
            both_cuts = l*sum(pred(i) and pred(j) and bool(x) and bool(y)
                              for i,j,x,y in zip(a.masks[1],b.masks[1],a.labels,b.labels))
        answer[title+'_with_repetitions'] = total
        answer[title+'_overlap'] = overlap
        answer[title+'_distinct'] = total-overlap
        answer[title+'_distinct_with_cut'] = with_cut-both_cuts
        answer[title+'_distinct_no_cut'] = total-overlap-with_cut+both_cuts
    answer['extra_distinct'] = answer['tested_distinct']-answer['canonical_distinct']
    answer['inactive_distinct'] = N*N-answer['tested_distinct']
    return answer
