"""Verify a shifted upper certificate directly, without any slope estimate or trial receipt."""
from pathlib import Path
from array import array
from fractions import Fraction
import sys,time,json,hashlib
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bands import band,legal
from checks import projected,runlib,cmp0,zeros
from grids import root,load,sha,spare,plan,audit,block,name,encode,movement,side,q,g
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
manifest=load((root/'data/input.json').read_bytes())
def pinned():
    return {k:sha((root/k).read_bytes())for k in manifest['files']}
def verify_filter(g,e,boxes):
    d,u,v=g
    assert 0<=d<=e<=20
    right=legal(min(d,4),u,v)
    assert 0<=right<1<<64
    for a in range(8):
        for b in range(8):
            if right>>(8*a+b)&1:
                left_word=band(u,a)<<(e-d)
                right_word=band(v,b)
                assert any((x&left_word)==left_word and (y&right_word)==right_word for x,y in boxes)
def check_sheet(cfg,every,control):
    z=cfg['zone'];e=cfg['d'];r=cfg['rects'];cols=cfg['cols']
    assert z and r and all(type(x)is int for t in z for x in t)
    assert type(e)is int and 0<=e<=20 and max(t[0]for t in z)==e
    assert cols==sorted(set(cols)) and all(type(k)is int and 0<=k<159 for k in cols)
    n=159+3*e
    C=array('q',[(1<<62)-1])*(n*159)
    raw=[]
    gates=[(int(p['left'],16),int(p['right'],16))for p in r]
    assert all(0<=i<1<<(44*128) and 0<=j<1<<(44*128)for i,j in gates)
    counts=Counter()
    for g0 in z:
        g0=tuple(g0)
        verify_filter(g0,e,gates)
        movement.cache_clear();side.cache_clear()
        d,u,v=g0
        b,item=block(g0)
        x=array('q',b)
        assert len(x)==(159+3*d)*159
        raw.append((x,d))
        every.update(encode(item))
        counts['entries']+=len(x);counts['triples']+=1
        for j in cols:
            for i in range(n):
                m=i*159+j
                v0=x[max(0,i-3*(e-d))*159+j]
                if v0<C[m]:C[m]=v0
    for j in set(range(159))-set(cols):C[j::159]=zeros(n)
    for x,d in raw:
        bad=zeros(2)
        assert not runlib(cmp0,n,C,x,3*(e-d),bad),(z,d,bad)
        counts['comparisons']+=len(C)
        if control:
            changed=C[:];changed[0]=x[0]+1
            assert runlib(cmp0,n,changed,x,3*(e-d),bad)==3
    for j,b in enumerate(r):
        counters=projected(C,b,e,control and j==0)
        counts.update(dict(zip(('rayEasy','rayFiltered','rayDots','columnFiltered','columnDots','columnEasy','prices'),counters)))
        counts['rays']+=len(b['groups']);counts['rectangles']+=1
    counts['classes']+=1
    every.update(C.tobytes())
    return counts
def verify():
    assert pinned()==manifest['files']
    assert len(q['shifts'])==8 and len(g['rim_pp'])==4
    v=sum((k+1)*a for s in (q['shifts'],g['rim_pp'])for k,a in enumerate(s))
    assert v==int(manifest['speed']) and v>244709069338783178
    assert load((root/'data/prices.json').read_bytes())['delta']==manifest['delta']
    assert set(manifest['files'])=={'data/prices.json','data/partitions.json','data/legacy.json'}|{str(p.relative_to(root))for p in (root/'tools').glob('*')if p.is_file()}
    audit()
    entries=load((root/'data/partitions.json').read_bytes())
    assert sorted(tuple(z)for r in entries for z in r['zone'])==plan
    start=time.monotonic()
    stats=Counter();digest=hashlib.sha256()
    for i,cfg in enumerate(entries):
        if (root/'PAUSE').exists():raise SystemExit('paused at a class boundary')
        st=check_sheet(cfg,digest,i==0)
        stats.update(st)
        if i%10==0:print('checked',i+1,stats['triples'],round(time.monotonic()-start,3),flush=True)
    assert stats['triples']==2486 and stats['entries']==74969136
    assert stats['classes']==len(entries) and stats['rectangles']>=stats['classes']
    assert stats['rayEasy']+stats['rayDots']+stats['rayFiltered']==stats['rays']*875*78
    assert stats['columnEasy']+stats['columnDots']+stats['columnFiltered']==sum(159*875*(78+s['d'])*len(s['rects'])for s in entries)
    assert stats==manifest['counts']
    assert pinned()==manifest['files']
    print(json.dumps(dict(speed=str(v),upper=str(Fraction(10**17,v)),checks=stats,integer_sha256=digest.hexdigest()),sort_keys=True))
if __name__=='__main__':verify()
