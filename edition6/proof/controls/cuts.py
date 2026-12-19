#!/usr/bin/env python3
"""Recompute the one-step gains in (9) and test the omitted-row convention."""
import argparse
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit('Run python3 -IB -S cuts.py path/to/src')
sys.path.insert(0,str(Path(__file__).resolve().parent))
from lazycheck import insert,read_input
DEN=2*200**108*10**104
K=2**60

def tables(src):
    text=(src/'TrCashData.lean').read_text()
    packed=re.findall(r'^def c([01])([0123])([0123]) : ℕ := (0x[0-9a-f]+)$',text,re.M)
    assert len(packed)==32
    cells={}
    for k,s,t,w in packed:
        x=int(w,16)
        for i in range(72,-73,-1):
            cells[int(k),int(s),int(t),i]=x%(2**1536)
            x >>=1536
        assert x==0
    assert len(cells)==32*145
    tail=0
    for (kind,s,t,i),x in cells.items():
        assert 0<=x<=DEN and x+cells[kind,t,s,-i]==DEN
        if i<72:
            y=cells[kind,s,t,i+1]
            assert x<=y
            if i>=(27,36)[kind]:
                assert 200*(DEN-y)==197*(DEN-x)
                tail+=1
    return cells,tail

def gains(src,values,rows,den):
    raw,=re.findall(r'^def gainTab : List \(List ℕ\) :=\s*([0-9\[\], ]+)$',
                    (src/'GainCode.lean').read_text(),re.M)
    offers=json.loads(raw)
    assert len(offers)==3 and all(len(a) in [100,104] for a in offers)
    work=hard=0
    for u in range(3):
        for y in range(-12,14):
            for j in range(4):
                if y==-12:
                    w=rows[f'empty{u}']
                elif y==13:
                    w=[(r,y+a,c) for r,a,c in rows[f'free01_{j}']]
                else:
                    w=rows[f'line{u}_{4*(y+11)+j:02}']
                assert sum(p for p,_,_ in w)==den and all(-2<=a<=22 for _,a,_ in w)
                gain=offers[u][4*(y+12)+j] if y<13 else 0
                assert 0<=gain<=K
                floor=K
                for x in range(-50,51):
                    unit=DEN*197**abs(x)*den//(K*200**abs(x))
                    assert unit*K*200**abs(x)==DEN*197**abs(x)*den
                    for i in range(4):
                        target=den*(values[1,i,j,y-x]-DEN//250000000000)
                        got=sum(p*values[0,i,c,a-x] for p,a,c in w)
                        assert got>=target+unit*gain
                        floor=min(floor,(got-target)//unit)
                        work+=1
                hard+=int(floor==gain)
    assert work==126048 and hard==300
    return work,hard

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('src',type=Path)
    src=parser.parse_args().src
    files={f:hashlib.sha256((src/(f+'.lean')).read_bytes()).hexdigest()
           for f in ['TrData','TrCashData','GainCode']}
    assert files=={
        "TrData":"5bc0081f7954143b971d99f3fc11dce9f3620a69503cef702d965bb0ec57b4dd",
        "TrCashData":"494b5fd3b62474827a34f67af3bb9d8db6f68eeb824b9a0bc09f0b104c600013",
        "GainCode":"5a715c97eefba34fe803e4f45147f5d8cddc3c24929dbf5f6cb3a8ef1a0ebcef"}
    _,rows,den,_=read_input(src/'TrData.lean')
    values,tail=tables(src)
    work,tight=gains(src,values,rows,den)
    first=insert({None:1},rows)
    second=insert(first,rows)
    assert sum(first.values())==den and sum(second.values())==den**2
    # For 3 flat rows and the second contact, both unprocessed inputs are blank.
    # The ordinary cut instead uses the left output of the first insertion.
    third=insert(second,rows)
    def price(a,b):
        if a is None:return DEN if b is not None else DEN//2
        if b is None:return 0
        return values[0,a[1],b[1],b[0]-a[0]]
    def avg(left,right):
        return F(sum(w*u*price(a,b) for a,w in left.items() for b,u in right.items()),
                 sum(left.values())*sum(right.values())*DEN)
    blank={None:1}
    correct=avg(blank,second)-avg(third,blank)
    wrong=avg(first,second)-avg(third,blank)
    assert sum(third.values())==den**3 and correct==1
    assert F(503558,10**6)<wrong<F(503559,10**6)
    # A zero cutoff would lose a positive contribution to the next excess.
    excess=F(sum(w*max(y-9,0)for (y,_),w in second.items()),den**2)
    assert excess>0
    def reached(h,m,x,neighbors):
        return x<=h and (x==h or x<h-m or all(z>=x for z in neighbors))
    assert not reached(0,0,1,[1,1]) and reached(2,1,1,[1,1])
    assert not reached(2,1,1,[1,0])
    print(json.dumps(dict(inputs=files,probes=work,sharp_gains=tight,tail_tests=tail,
        ordinary_cut_floor_at_1e12=int(wrong*10**12),omitted_row=int(correct),
        second_excess_positive=excess>0),indent=2,sort_keys=True))

if __name__=='__main__':
    main()
