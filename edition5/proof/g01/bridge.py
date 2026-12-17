#!/usr/bin/env python3
"""Compare the G01 operators to the edition 5 integer tables. No code is imported from either input."""
from __future__ import annotations

import argparse
import ast
import copy
import hashlib
import json
import re
from decimal import Decimal, localcontext
from fractions import Fraction
from functools import cache
from pathlib import Path
from typing import Callable

CANDIDATE = "d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2"
LITERAL = "70cfbaa64a2020e7bb80053e48e3a1e1446462098b838378b36ac7ad88cc714f"
PAYLOAD = "8e49161a9c5bcad810b101959a9a08f70c92b561f7eb8ce4aacba2d01f448cd3"
TABLE_FILES = ("G01Data", "JoinData01", "FluxData01", "SkewData01")
DEFINITIONS = ("Machine40", "G01Facts", "G01Law", "JoinLift01", "Glue01",
               "Current01", "Inc01", "Integer01", "Abstract40", "EdgeTails01",
               "PairTails01", "Gap01", "Shift01", "CurrentTails01", "PairViews01", "Views01")
D = 10**26
DEN = 2*D**2
FD = DEN*D**2
CD = DEN*FD
TAGS = ((-1, 0), (1, 0), (0, -1), (0, 1))
Atom = tuple[int, int] | None
Signal = Callable[[int], int]


class Mismatch(ValueError):
    """A failed input, table, or operator identity."""


def require(condition: bool, label: str) -> None:
    if not condition:
        raise Mismatch(label)


def same(got, expected, label: str) -> None:
    if got != expected:
        raise Mismatch(f"{label}: got {str(got)[:200]}, expected {str(expected)[:200]}")


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def witness(data: bytes) -> dict:
    same(sha(data), CANDIDATE, "candidate digest")
    text = data.decode()
    fields = [s.value for s in ast.parse(text).body if isinstance(s, ast.Assign)
              and len(s.targets) == 1 and isinstance(s.targets[0], ast.Name)
              and s.targets[0].id == "WITNESS"]
    same(len(fields), 1, "literal count")
    same(sha(ast.get_source_segment(text, fields[0]).encode()), LITERAL, "WITNESS digest")
    return ast.literal_eval(fields[0])


def payload(root: Path) -> tuple[dict[str, str], dict[str, str]]:
    require(root.is_dir() and not root.is_symlink(), "expected released src directory")
    modules = {}
    hashes = {}
    for path in sorted(root.rglob("*.lean"), key=lambda p: p.relative_to(root).as_posix()):
        name = path.relative_to(root).as_posix()
        require(path.resolve() == root.resolve()/name and path.is_file(), "indirect path " + name)
        data = path.read_bytes()
        hashes[name] = sha(data)
        if name in {n + ".lean" for n in TABLE_FILES}:
            modules[path.stem] = data.decode()
    same(len(hashes), 485, "released source count")
    canonical = "".join(f"{digest}  {name}\n" for name, digest in hashes.items())
    same(sha(canonical.encode()), PAYLOAD, "released source digest")
    return modules, {n+".lean": hashes[n+".lean"] for n in TABLE_FILES+DEFINITIONS}


def literal(text: str, name: str):
    # Only integer/list/tuple syntax occurs in the pinned data declarations.
    marker = "\ndef " + name + " : "
    same(text.count(marker), 1, "definition " + name)
    data = text.split(marker)[1].split("\n\n", 1)[0].split(":=", 1)[1].strip()
    require(re.fullmatch(r"[\s\d,()\[\]\-]+", data) is not None, "syntax " + name)
    return ast.literal_eval(data)


def grid(text: str, name: str, prefix: str, size: int, width: int = 1) -> list:
    header = "\ndef " + name + " : "
    same(text.count(header), 1, "grid name " + name)
    refs = text.split(header)[1].split("\n\n", 1)[0].split(":=", 1)[1].strip()
    names = [prefix+str(i).zfill(width) for i in range(size)]
    same(re.sub(r"\s", "", refs), "["+",".join(names)+"]", "grid order " + name)
    return [literal(text, n) for n in names]


def atoms(lo: int, hi: int) -> list[tuple[int, int]]:
    return [(x,s) for x in range(lo, hi+1) for s in range(4)]


class Tables:
    """Independent transcription of the pinned lookups and integer score formulas."""

    def __init__(self, texts: dict[str, str]):
        g, join, current, skew = (texts[k] for k in TABLE_FILES)
        same(literal(g, "den01"), DEN, "den01")
        same(literal(join, "joinDen01"), D, "joinDen01")
        self.blank = literal(g, "blank01")
        self.free = [literal(g, "free01_"+str(s)) for s in range(4)]
        self.center = grid(g, "rows01", "center01_", 96, 2)
        self.joins = literal(join, "joinGrid01")
        self.speed = literal(current, "speedInt01")
        self.fluxes = grid(current, "j01Grid", "j01Row_", 59)
        self.skew = grid(skew, "s01Grid", "s01Row_", 101)
        same([len(r) for r in self.joins], [16]*17, "join dimensions")
        same([len(r) for r in self.fluxes], [16]*59, "flux dimensions")
        same([len(r) for r in self.skew], list(range(100, -1, -1)), "skew dimensions")

    @cache
    def row(self, i: int, a: Atom) -> tuple:
        shift = i
        if a is None or a[0]-i < -11:
            entries = self.blank
        elif a[0]-i <= 12:
            entries = self.center[4*(a[0]-i+11)+a[1]]
        else:
            shift, tag = a
            entries = self.free[tag]
        return tuple((w,(h+shift,s)) for w,h,s in entries)

    def join(self, a: Atom, b: Atom) -> int:
        if a is None:
            return 0 if b is None else b[0]*D
        if b is None:
            return a[0]*D
        x,s = a
        y,t = b
        adjust = self.joins[y-x+8][4*s+t] if abs(y-x)<=8 else 0
        return max(x,y)*D + adjust

    def flux(self, a: Atom, b: Atom) -> int:
        cap = D*self.speed
        if a is None:
            return 0 if b is None else cap
        if b is None:
            return -cap
        x,s = a
        y,t = b
        if y<x:
            return -cap if x-y>=59 else -self.fluxes[x-y][4*t+s]
        return cap if y-x>=59 else self.fluxes[y-x][4*s+t]

    @staticmethod
    def slot(i: int, a: Atom) -> int:
        if a is None or a[0]-i < -11:
            return 0
        if a[0]-i > 13:
            return 101
        return 1+4*(a[0]-i+11)+a[1]

    def correction(self, i: int, a: Atom, b: Atom) -> int:
        x,y = self.slot(i,a), self.slot(i,b)
        if x==y or max(x,y)>=101:
            return 0
        if x<y:
            return self.skew[x][y-x-1]
        return -self.skew[y][x-y-1]

    @cache
    def joined(self, i: int, a: Atom, b: Atom) -> int:
        return sum(w*self.join(a,t) for w,t in self.row(i,b))

    def inc(self, i: int, k: int, a: Atom, b: Atom) -> int:
        return self.joined(k,a,b) - self.joined(i,a,b)

    @cache
    def edge(self, i: int, a: Atom, b: Atom) -> int:
        return (2*D*(self.inc(i,i+1,a,b) + self.correction(i,a,b))
                - sum(w*self.flux(a,t) for w,t in self.row(i,b))
                - sum(w*self.flux(b,t) for w,t in self.row(i,a)))

    def part(self, i: int, j: int, a: Atom, b: Atom) -> int:
        return sum(w*(self.edge(i,a,t) + 4*D*sum(self.inc(i,k,a,t) for k in range(i+1,j+1)))
                   for w,t in self.row(j,b))

    def contact(self, i: int, j: int, a: Atom, b: Atom) -> int:
        return self.part(i,j,a,b) + self.part(j,i,b,a)


@cache
def raw(a: Atom) -> Signal:
    if a is None:
        return lambda q: int(q%3==0)
    x,s = a
    def atom(q):
        t,j = divmod(q,3)
        if j==0:
            return int(t>=x)
        return TAGS[s][j-1] if t==x else 0
    return atom


def coords(lo: int, hi: int) -> range:
    return range(3*lo, 3*(hi+1))


def skew_form(entries, i: int, a: Signal, b: Signal) -> int:
    offset = 3*i
    return sum(z*(a(x+offset)*b(y+offset)-a(y+offset)*b(x+offset)) for x,y,z in entries)


class Operators:
    """Evaluate the five integer arrays as operators, independent of Lean lookups."""

    def __init__(self, w: dict):
        same(set(w), {"a","D","P","K","Y","Z","c"}, "WITNESS keys")
        same((w["a"],w["D"]), (-2,D), "block origin and unit")
        p,k = w["P"], w["K"]
        same(len(p),19,"P length")
        require(all(len(m)==3 and all(len(r)==3 for r in m) for m in p), "P shape")
        require(len(k)==18 and all(len(r)==18 for r in k), "K shape")
        require(all(m[u][v]==p[18-n][v][u] for n,m in enumerate(p)
                    for u in range(3) for v in range(3)), "P transpose")
        require(all(k[u][v]==k[v][u] for u in range(18) for v in range(18)), "K transpose")
        same([sum(m[u][0] for m in p) for u in range(3)], [D,0,0], "blank fixed")
        require(all(m[u][v]==0 for m in (p[0],p[-1]) for u in range(3)
                    for v in range(3) if u or v), "extreme taps")
        self.taps = [[(3*(n-9)+j,b) for n,m in enumerate(p) for j,b in enumerate(m[c]) if b]
                     for c in range(3)]
        self.block = [[(j,b) for j,b in enumerate(r) if b] for r in k]
        self.c,self.y,self.z = w["c"], w["Y"], w["Z"]
        same((len(self.c),len(self.y),len(self.z)), (50,91,120), "array lengths")
        for matrix in (self.y,self.z):
            require(all(-9<=u<v<=12 and b!=0 for u,v,b in matrix), "skew support")
            same(len(set((u,v) for u,v,b in matrix)), len(matrix), "skew uniqueness")
        self.speed = sum(j*c for j,c in enumerate(self.c,1))

    def convolve(self, f: Signal) -> Signal:
        @cache
        def apply(q):
            t,u = divmod(q,3)
            return sum(b*f(3*t+j) for j,b in self.taps[u])
        return apply

    def cutoff(self, i: int, f: Signal) -> Signal:
        start = 3*(i-2)
        @cache
        def apply(q):
            if q<start:
                return 0
            if q>=start+18:
                return D*f(q) if q%3==0 else 0
            return sum(b*f(start+j) for j,b in self.block[q-start])
        return apply

    def shift_sum(self, f: Signal) -> Signal:
        @cache
        def apply(q):
            return sum(c*(f(q+3*j)-f(q-3*j)) for j,c in enumerate(self.c,1))
        return apply

    @cache
    def p(self, a: Atom) -> Signal:
        if a is None or a[0]==0:
            return self.convolve(raw(a))
        x,s = a
        base = self.p((0,s))
        return lambda q: base(q-3*x)

    def row(self, i: int, a: Atom) -> Signal:
        return self.cutoff(i,self.p(a))

    def masses(self, i: int, a: Atom) -> list[tuple[int, Atom]]:
        g = self.row(i,a)
        last = i+4 if a is None else max(i+4,a[0]+9)
        entries = []
        previous = 0
        for t in range(i-2,last+1):
            level,one,two = (g(3*t+j) for j in range(3))
            remainder = level-previous-abs(one)-abs(two)
            require(remainder>=0, f"negative residual at {a} level {t}")
            weights = (remainder+2*max(-one,0),remainder+2*max(one,0),
                       2*max(-two,0),2*max(two,0))
            entries.extend((w,(t,s)) for s,w in enumerate(weights) if w)
            previous=level
        same(previous,D**2,"row tail")
        same(sum(w for w,p in entries),DEN,"row mass")
        return entries

    def join(self,a: Atom,b: Atom) -> int:
        require(a is not None or b is not None,"two blanks do not have a finite join sum")
        x = max(z[0] for z in (a,b) if z is not None)
        pa,right = self.p(a),raw(b)
        # Add the reference step at max(x,y) in place of the step at zero.
        return x*D + sum(D*int(t>=x) - sum(pa(q)*right(q) for q in coords(t,t))
                         for t in range(x-9,x+10))

    @cache
    def u_shape(self, s: int) -> list[tuple[int,int]]:
        f=self.shift_sum(raw((0,s)))
        return [(q,f(q)) for q in coords(-50,50) if f(q)]

    def current(self,a: Atom,b: Atom) -> int:
        if b is None:
            return 0
        y,s=b
        pa=self.p(a)
        return sum(c*pa(3*y+q) for q,c in self.u_shape(s))

    def correction(self,i: int,a: Atom,b: Atom) -> int:
        return 4*(skew_form(self.y,i,self.p(a),self.p(b))+D**2*skew_form(self.z,i,raw(a),raw(b)))

    def k_row(self, i: int, q: int):
        start = 3*(i-2)
        if q<start:
            return ()
        if q<start+18:
            return tuple((start+j,b) for j,b in self.block[q-start])
        return ((q,D),) if q%3==0 else ()

    def p_row(self,q: int):
        t,c=divmod(q,3)
        return tuple((3*t+j,b) for j,b in self.taps[c])

    def middle(self, include_current: bool) -> dict:
        # D(2 H + 4 Y) - [U,K], with K at height zero. The nonconstant
        # block has levels -2 through 3, and U reaches 50 levels either way.
        mat = {}
        for q in coords(-52,53):
            row = mat[q] = {}
            for height,factor in ((0,2*D),(1,-2*D)):
                add_scaled(row,self.k_row(height,q),factor)
            if include_current:
                for k,c in enumerate(self.c,1):
                    add_scaled(row,self.k_row(0,q+3*k),-c)
                    add_scaled(row,self.k_row(0,q-3*k),c)
                for col,b in self.k_row(0,q):
                    for k,c in enumerate(self.c,1):
                        add_scaled(row,((col+3*k,c),(col-3*k,-c)),b)
        add_skew(mat,self.y,4*D)
        return compact(mat)

    def increment_matrix(self) -> dict:
        # A unit change of the leader, before the two edge decorations.
        delta = {}
        for q in coords(-2, 4):
            row = delta[q] = {}
            add_scaled(row, self.k_row(0, q), 1)
            add_scaled(row, self.k_row(1, q), -1)
        right = multiply(compact(delta), self.p_row)
        return transpose(multiply(transpose(right), self.p_row))

    def edge_matrix(self, include_current: bool) -> dict:
        # Form P M P from both sides, with M in units of D^2.
        m = self.middle(include_current)
        right = multiply(m,self.p_row)
        both = transpose(multiply(transpose(right),self.p_row))
        add_skew(both,self.z,4*D**3)
        return compact(both)

    def part(self, form: Folded, i: int, j: int, a: Signal, b: Signal) -> int:
        # Feed an actual K_j P image through the other face, including all arrows.
        g = self.cutoff(j,self.convolve(b))
        edge = form.apply(i,a,g)
        if j<=i:
            return edge
        pa,pg = self.convolve(a), self.convolve(g)
        base = self.cutoff(i,pg)
        vertical = 0
        for k in range(i+1,j+1):
            other = self.cutoff(k,pg)
            vertical += sum(pa(q)*(base(q)-other(q)) for q in coords(i-2,k+3))
        return edge + 4*D*vertical


def add_scaled(row: dict, items, weight: int) -> None:
    for q,b in items:
        row[q]=row.get(q,0)+weight*b


def add_skew(mat: dict, entries, weight: int) -> None:
    for u,v,c in entries:
        add_scaled(mat.setdefault(u,{}), ((v,c),), weight)
        add_scaled(mat.setdefault(v,{}), ((u,c),), -weight)


def compact(mat: dict) -> dict:
    return {x:{y:z for y,z in r.items() if z} for x,r in mat.items() if any(r.values())}


def transpose(mat: dict) -> dict:
    answer={}
    for x,r in mat.items():
        for y,z in r.items():
            answer.setdefault(y,{})[x]=z
    return answer


def multiply(mat: dict, right_row: Callable) -> dict:
    answer={}
    get_row=cache(right_row)
    for i,r in mat.items():
        row={}
        for x,n in r.items():
            add_scaled(row,get_row(x),n)
        answer[i]=row
    get_row.cache_clear()
    return compact(answer)


def support(mat: dict) -> list[int]:
    cols={q for row in mat.values() for q in row}
    return [min(mat)//3,max(mat)//3,min(cols)//3,max(cols)//3]


class Folded:
    """Convert the scalar rows and columns to suffix sums for exact CDF pairings."""

    def __init__(self, mat: dict):
        lo,hi,left,right=support(mat)
        require(min(lo,left)>=-61 and max(hi,right)<=62, "edge support")
        self.span=coords(-61,62)
        self.m=[[mat.get(x,{}).get(y,0) for y in self.span] for x in self.span]
        for x in range(len(self.span)-6,-1,-3):
            self.m[x]=[a+b for a,b in zip(self.m[x],self.m[x+3],strict=True)]
        for r in self.m:
            for y in range(len(r)-6,-1,-3):
                r[y]+=r[y+3]

    def digits(self,i: int,f: Signal) -> list[tuple[int,int]]:
        previous=0
        terms=[]
        for j,q in enumerate(self.span):
            value=f(q+3*i)
            if q%3==0:
                value,previous=value-previous,value
            if value:
                terms.append((j,value))
        return terms

    def apply(self,i: int,a: Signal,b: Signal) -> int:
        left,right=self.digits(i,a),self.digits(i,b)
        return sum(u*sum(self.m[x][y]*v for y,v in right) for x,u in left)


def verify_components(op: Operators, tab: Tables) -> dict:
    same(op.speed,tab.speed,"velocity")
    require(op.speed>0,"positive speed")
    inputs = [None]+atoms(-12,13)
    aligned = set()
    for a in inputs:
        entries = op.masses(0,a)
        same(list(tab.row(0,a)),entries,f"transition {a}")
        anchor = 0 if a is None else max(0,a[0])
        aligned.add(tuple((w,t-anchor,s) for w,(t,s) in entries))
    levels = [h for r in aligned for _,h,_ in r]
    templates = [tab.blank]+tab.center+tab.free
    heights = [h for r in templates for _,h,_ in r]
    same((len(aligned),min(levels),max(levels)),(88,-14,9),"aligned shapes")
    same((min(heights),max(heights)),(-9,21),"Lean template bounds")
    # The extreme scalar taps and the constant tails reduce every other case.
    for a in atoms(0,0):
        p=op.p(a)
        same([p(q) for q in coords(-10,-10)], [0,0,0],"low P tail")
        same([p(q) for q in coords(9,9)], [D,0,0],"high P tail")
        same(sum(h*(p(3*h)-p(3*(h-1))) for h in range(-9,10)),0,"centered P")
        for b in [None]+atoms(-9,9):
            same(tab.join(a,b),op.join(a,b),f"join {a} {b}")
        for b in [None]+atoms(-59,59):
            same(tab.speed*D+tab.flux(a,b),op.current(a,b),f"current {a} {b}")
    for a in atoms(-1,1):
        same(tab.join(None,a),op.join(None,a),"left blank join")
        same(tab.join(a,None),op.join(a,None),"right blank join")
        same(tab.speed*D+tab.flux(None,a),op.current(None,a),"left blank current")
        same(tab.speed*D+tab.flux(a,None),op.current(a,None),"right blank current")
    same(tab.join(None,None),0,"two blank join convention")
    same(tab.flux(None,None),0,"two blank centered current")
    same(op.current(None,None),0,"two blank operator current")
    require(tab.speed*D+tab.flux(None,None)!=op.current(None,None),"two blank exception")
    slots=[None]+atoms(-12,14)
    for a in slots:
        for b in slots:
            same(tab.correction(0,a,b),op.correction(0,a,b),f"correction {a} {b}")
    return dict(transition_rows=len(templates), transition_terms=sum(map(len,templates)),
                transition_comparisons=len(inputs), aligned_rows=len(aligned),
                aligned_levels=[min(levels),max(levels)], template_levels=[min(heights),max(heights)],
                join_entries=sum(map(len,tab.joins)), flux_entries=sum(map(len,tab.fluxes)),
                skew_entries=sum(map(len,tab.skew)), ordered_correction_comparisons=len(slots)**2,
                velocity_numerator=op.speed)


def check_edge(tab: Tables, form: Folded, delta_form: Folded) -> int:
    # Include both seam values and one next-level control in every channel.
    points=[None]+atoms(-61,63)
    digits=[form.digits(0,raw(a)) for a in points]
    outputs=sorted({p for a in points for i in (0,1) for _,p in tab.row(i,a)})
    index={p:j for j,p in enumerate(outputs)}
    rowids={}
    for a in points:
        rowids.setdefault(tab.row(0,a),len(rowids))
    rows=[[(w,index[p]) for w,p in r] for r in rowids]
    mapping=[rowids[tab.row(0,a)] for a in points]
    # Precompute the current contractions for both orderings of a pair.
    currents=[]
    for a in points:
        values=[tab.flux(a,p) for p in outputs]
        currents.append([sum(w*values[k] for w,k in r) for r in rows])
    diffs=[]
    for b in points:
        delta={}
        for w,p in tab.row(1,b):
            delta[p]=delta.get(p,0)+w
        for w,p in tab.row(0,b):
            delta[p]=delta.get(p,0)-w
        diffs.append([(w,index[p]) for p,w in delta.items() if w])
    for i,a in enumerate(points):
        join=[tab.join(a,p) for p in outputs]
        vector=[sum(w*form.m[k][j] for k,w in digits[i]) for j in range(len(form.span))]
        jump=[sum(w*delta_form.m[k][j] for k,w in digits[i]) for j in range(len(form.span))]
        for j,b in enumerate(points):
            inc=sum(w*join[k] for w,k in diffs[j])
            same(inc,2*sum(jump[k]*w for k,w in digits[j]),f"increment {a} {b}")
            computed=(2*D*(inc+tab.correction(0,a,b))
                      -currents[i][mapping[j]]-currents[j][mapping[i]])
            direct=sum(vector[k]*w for k,w in digits[j])
            same(computed,2*direct,f"edge {a} {b}")
            if b is None:
                require(computed<=0, f"end sign {a}")
    return len(points)**2


def translate(mat: dict, i: int) -> dict:
    return {x+3*i:{y+3*i:z for y,z in r.items()} for x,r in mat.items()}


def add_matrix(target: dict, matrix: dict, sign: int) -> None:
    for x,r in matrix.items():
        add_scaled(target.setdefault(x,{}),r.items(),sign)


def seam_difference(op: Operators, plain: dict, d: int) -> dict:
    """Return the full coefficient difference T_d - T_(d+1) in units D^6, d >= 15."""
    require(d>=15, "gap difference range")
    i=-d
    delta={}
    for q in coords(i-3,i+3):
        row=delta[q]={}
        add_scaled(row,op.k_row(i,q),1)
        add_scaled(row,op.k_row(i-1,q),-1)
    delta=compact(delta)
    def at_zero(q):
        return op.k_row(0,q)
    # This product kills both the vertical difference and the combined commutator.
    same(multiply(multiply(delta,op.p_row),at_zero),{},f"seam product {d}")
    lower=translate(plain,i)
    add_matrix(lower,translate(plain,i-1),-1)
    result=multiply(multiply(compact(lower),at_zero),op.p_row)
    other=multiply(plain,lambda q:delta.get(q,{}).items())
    add_matrix(result,transpose(multiply(other,op.p_row)),1)
    return compact(result)


def decimal(n: int, d: int) -> dict:
    with localcontext() as ctx:
        ctx.prec=32
        return {"exact":str(Fraction(n,d)), "decimal":str(Decimal(n)/Decimal(d))}


def require_parts(op: Operators,tab: Tables,form: Folded,i: int,j: int,a: Atom,b: Atom) -> int:
    total=0
    for x,y,u,v in ((i,j,a,b),(j,i,b,a)):
        direct=op.part(form,x,y,raw(u),raw(v))
        table=tab.part(x,y,u,v)
        same(table,4*direct,f"face {x} {y} {u} {v}")
        total+=table
    return total


def view_parts(op: Operators,tab: Tables,form: Folded,i: int,j: int,a,b) -> int:
    def exterior(view):
        if view is None:
            return (lambda q:D**2*raw(None)(q)),((DEN,None),)
        h,z=view
        return op.row(h,z),tab.row(h,z)
    f,u=exterior(a)
    g,v=exterior(b)
    total=0
    for x,y,left,right,p,r in ((i,j,f,g,u,v),(j,i,g,f,v,u)):
        direct=op.part(form,x,y,left,right)
        table=sum(w*z*tab.part(x,y,l,t) for w,l in p for z,t in r)
        same(table,16*direct,f"view face {x} {y} {a} {b}")
        total+=table
    require(total*1000799917193443<=CD*DEN**2,"sampled view allowance")
    return total


def check_contacts(op: Operators,tab: Tables,form: Folded,plain: dict) -> dict:
    samples={}
    for d in range(18):
        i=-d
        pairs=[(None,None),((i,2),(0,2)),((i-11,d%4),(12,(d+1)%4)),
               ((i+13,(d+2)%4),(-12,(d+3)%4))]
        if d in (0,8,16):
            pairs.extend([(None,(1,3)),((i-61,0),(71,1)),((i-60,2),(72,3)),
                          ((71,0),(-61,0)),((72,3),None)])
        for a,b in pairs:
            samples[i,0,a,b]=require_parts(op,tab,form,i,0,a,b)
    for i,j,a,b in [(4,11,(8,1),(5,2)),(-31,0,None,None),(-16,0,(0,2),None)]:
        samples[i,j,a,b]=require_parts(op,tab,form,i,j,a,b)
    same(samples[-31,0,None,None],samples[-16,0,None,None],"gap 31")
    x=samples[0,0,(0,2),(0,2)]
    require(16231606904*CD < 10**13*x < 16231606905*CD,"positive raw example")
    v15,v16,v17=(samples[-d,0,None,None] for d in (15,16,17))
    require(v15>v16,"strict gap 15")
    same(v16,v17,"blank gaps 16 and 17")
    diff=seam_difference(op,plain,15)
    blank=sum(z for q,r in diff.items() if q%3==0 for k,z in r.items() if k%3==0)
    same(v15-v16,4*blank,"full matrix difference on blanks")
    diff16=seam_difference(op,plain,16)
    same(diff16,{},"full matrix equality at 16 and 17")
    # View data are either a blank or (leader, input atom).
    views=[(0,0,(0,(0,2)),(0,(0,2))),
           (-1,0,None,(3,(11,1))),(-7,0,(-6,(-8,0)),None),
           (-15,0,(-12,None),(2,None)),(-16,0,(-12,None),(2,None)),
           (-17,0,(-12,None),(2,None))]
    checked=[view_parts(op,tab,form,*args) for args in views]
    same(checked[-2],checked[-1],"image gaps 16 and 17")
    return dict(raw_contact_pairs=len(samples),filtered_contact_pairs=len(views),
                raw_equal_height_minus_e2=decimal(x,CD),
                image_equal_height_minus_e2=decimal(checked[0],CD*DEN**2),
                blank_gap15=decimal(v15,CD),blank_gap16=decimal(v16,CD),blank_gap17=decimal(v17,CD),
                blank_difference=decimal(v15-v16,CD),
                gap15_difference_entries=sum(map(len,diff.values())),gap16_difference_entries=len(diff16))


def controls(w: dict, op: Operators, table: Tables, form: Folded) -> list[str]:
    """In-memory perturbations after hashing. No temporary input file is needed."""
    rejected=[]
    def reject(label: str, check: Callable) -> None:
        try:
            check()
        except Mismatch:
            rejected.append(label)
            return
        raise Mismatch("negative control accepted: "+label)

    a,b=(0,0),(1,0)
    p=copy.deepcopy(w)
    p["P"][9][1][1]+=1   # retains transpose symmetry and P e = e
    other_p=Operators(p)
    reject("P central auxiliary tap",lambda:same(other_p.join(a,a),table.join(a,a),"join"))
    k=copy.deepcopy(w)
    k["K"][0][0]+=1
    other_k=Operators(k)
    reject("K first diagonal",lambda:same(other_k.masses(0,None),list(table.row(0,None)),"row"))
    c=copy.deepcopy(w)
    c["c"][0]+=2
    c["c"][1]-=1
    other_c=Operators(c)
    same(other_c.speed,op.speed,"velocity-neutral control")
    reject("velocity-neutral c update",lambda:same(other_c.current(a,b),op.current(a,b),"flux"))
    for name in ("Y","Z"):
        params=copy.deepcopy(w)
        params[name][0][2]+=1
        other=Operators(params)
        reject(name+" first coefficient",
               lambda:same(other.correction(0,None,(-2,0)),table.correction(0,None,(-2,0)),"skew"))

    bad=copy.deepcopy(table)
    w0,x0,s0=bad.center[0][0]
    w1,x1,s1=bad.center[0][1]
    bad.center[0][0]=(w0+1,x0,s0)
    bad.center[0][1]=(w1-1,x1,s1)
    reject("mass-preserving transition error",
           lambda:same(list(bad.row(0,(-11,0))),op.masses(0,(-11,0)),"transition"))
    bad.joins[8][0]+=1
    reject("join integer",lambda:same(bad.join(a,a),op.join(a,a),"join"))
    bad.fluxes[1][0]+=1
    reject("flux integer",lambda:same(bad.flux(a,b)+D*bad.speed,op.current(a,b),"flux"))
    bad.skew[0][0]+=1
    reject("correction integer",
           lambda:same(bad.correction(0,None,(-11,0)),op.correction(0,None,(-11,0)),"skew"))
    reject("two blank currents equated",
           lambda:same(table.flux(None,None)+D*table.speed,op.current(None,None),"blank convention"))
    reject("vertical moves omitted",
           lambda:same(table.part(-1,0,None,None),
                       sum(n*table.edge(-1,None,p) for n,p in table.row(0,None)), "face"))
    reject("gap saturated at 15",
           lambda:same(table.contact(-15,0,None,None),table.contact(-16,0,None,None),"gap"))
    reject("unfiltered pair claimed admissible",
           lambda:require(table.contact(0,0,(0,2),(0,2))*1000799917193443<=CD,"raw contact"))
    reject("edge normalization halved",
           lambda:same(table.edge(0,a,b),form.apply(0,raw(a),raw(b)),"edge unit"))
    return rejected


def run(source: Path,input_path: Path) -> dict:
    modules,hashes=payload(source)
    w=witness(input_path.read_bytes())
    op,table=Operators(w), Tables(modules)
    components=verify_components(op,table)
    plain=op.edge_matrix(False)
    full=op.edge_matrix(True)
    same(support(plain),[-12,13,-12,13],"current-free support")
    same(support(full),[-61,62,-61,62],"edge support")
    form=Folded(full)
    increment = op.increment_matrix()
    count=check_edge(table,form,Folded(increment))
    contacts=check_contacts(op,table,form,plain)
    negatives=controls(w,op,table,form)
    return {
        "scope":"Offline integer comparison and selected contact tests. No Lean run.",
        "hashes":{"candidate":CANDIDATE,"WITNESS_literal":LITERAL,
                  "released_485_sources":PAYLOAD,"table_and_definition_files":hashes},
        "components":components,
        "two_blank_currents":{"operator":"0", "current01":str(Fraction(table.speed,D))},
        "edge":{"ordered_pairs":count,"increment_pairs":count,"exposed_end_signs":len(atoms(-61,63))+1,
                "unit_increment_levels":support(increment),
                "without_current_levels":support(plain),"with_current_levels":support(full),
                "nonzero_entries":sum(map(len,full.values()))},
        "contacts":contacts,
        "mutations_rejected":negatives,
    }


def main() -> None:
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--src", required=True, type=Path, help="released src (485 .lean files)")
    parser.add_argument("--input", required=True, type=Path, help="original candidate 11505 run.py, read only")
    args=parser.parse_args()
    try:
        result=run(args.src,args.input)
    except (Mismatch, OSError, SyntaxError) as exc:
        raise SystemExit(f"G01 comparison failed: {exc}") from exc
    print(json.dumps(result,sort_keys=True,indent=2))


if __name__=="__main__":
    main()
