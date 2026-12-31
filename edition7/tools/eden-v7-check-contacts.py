"""Check complete coverage of the four-row filter in either of the two v7 integer packets.

Use python3.12 -IB -S check_contacts.py FILE.zip. Only two pinned input archives
are accepted. No C++ library, saved verdict, optimization package or network is used.
The geometric checks are additional to the separate numerical sign verification.
"""
from pathlib import Path as P
from functools import cache
from collections import Counter
from itertools import product
from tempfile import TemporaryDirectory
import hashlib,zipfile,json,sys
assert __debug__ and sys.flags.dont_write_bytecode and sys.flags.no_site and sys.flags.isolated
PINS={
   '81444ddf44b780d28cdeb5c3e8165382601b40752286c4dbfbfce3c8dc47a0bf':(244709069338783178,483,495),
   '9fb747a13091917c0932527d00007488a2dfaa6302f1b3f3868a3df8a2b28511':(244709083731903178,503,515)}
mask=(8,9,10,11,12,13,14,15,0,4,6)
tags=(0,1,3,9,17,33,51,129)
bits=tuple(frozenset(i for i in range(3) if a>>i&1)for a in range(8))
@cache
def occ(u,i):return i==0 or (1<=i<=4 and (mask[u]>>(i-1))%2==0)
@cache
def row(u,s):
    return all(occ(u,x)and all(not occ(u,x+dx)or x+dx in bits[s]for dx in (-1,1))for x in bits[s])
@cache
def link(d,u,a,b):
    return all(x+d<4 and (not occ(u,x+d)or x+d in bits[b])for x in bits[a])
@cache
def side(u,w,h,x):
    labels=set()
    for a,b in product(range(8),repeat=2):
        if not(row(u,a)and row(w,b)and link(h,w,a,b)and link(-h,u,b,a)):continue
        if not all(-j>x+3 for j in bits[b]):continue
        if not a and b:return 0
        labels.add(a)
    assert 0 in labels
    return sum(1<<i for i in labels)
@cache
def both(d,u,v,l,r):
    if not l or not r:return False
    for a,b in product(range(8),repeat=2):
        if not(a or b)or not (l>>a&1 and r>>b&1):continue
        if link(d,v,a,b)and link(-d,u,b,a):return False
    return True
def actual_meta():
    ordinary=[(t,u,j)for t in range(-10,15)for u in range(11)for j in range(3)]
    ordinary.extend((15,0,j)for j in range(3))
    extra=[]
    for u in range(11):
        for p in range(-5,2):
            if any(occ(u,k)and not occ(u,k+1)and p-2< -k<=p+3 for k in range(3)):extra.append((p,u,3))
    assert (len(ordinary),len(extra))==(828,47)
    return tuple(ordinary+extra)
def masses(q,book,meta):
    """No code is made by averaging tags. Rebuild every scalar and marked mass directly."""
    A=10**12;B=10**17;D=10**16
    assert q['bias']==[0,-4284,-1999999839013]
    sites=(-9,-6,-3,0,3,6,7,8,9,10,11,12,15,18)
    @cache
    def incoming(p,c,i):
        t,h=divmod(i,3);x=t-p
        ans=A*sum(m[h][0]for j,m in enumerate(q['steps'],-7)if j<=x)
        if c!=3 and -7<=x<=7:
            v=q['steps'][x+7][h]
            for j in (1,2):
                eta=1 if c<j else (-j if c==j else 0)
                ans+=(A*eta-q['bias'][j])*v[j]
        return ans
    @cache
    def output(p,c,u,i):
        if i in sites:
            return sum(v*incoming(p,c,j)for j,v in zip(sites,q['sites'][u][sites.index(i)],strict=True))
        return B*incoming(p,c,i)if i>=21 and i%3==0 else 0
    assert len(book)==len(meta)==875
    for no,(p,u,c)in enumerate(meta):
        expected=[]
        for t in range(-3,23):
            d=output(p,c,u,3*t)-output(p,c,u,3*t-3)
            a=A*output(p,c,u,3*t+1)+q['bias'][1]*d
            b=A*output(p,c,u,3*t+2)+q['bias'][2]*d
            expected.extend([2*A*d+3*a+b,2*A*d-3*a+b,2*A*d-2*b])
        assert tuple(expected)==book[no] and min(expected)>=0
        assert sum(expected)==6*B*A*A*D
    assert output(-2,3,3,-9)==32781766502587188170210361433669000000000000
def clipped(h):return min(4,max(-4,h))
def exposed(x,c):return x if c==3 else x-5
def key(w,x,c):return 4*w+min(-3,max(-6,exposed(x,c)))+6
def check(api,rate,classes,products,folder):
    cfg=api.q
    assert tuple(cfg['masks'])==mask and cfg['depth']==5 and cfg['scale']==10**17
    assert sum(j*x for q in (cfg['shifts'],cfg['ALIEN_UPPER_GAUGE_V3']['rim_pp'])
        for j,x in enumerate(q,1))==rate
    assert api.TAGS==tags
    seen=set();lookup={}
    for u in range(11):
        local=set()
        for w,h,x in product(range(11),range(-4,5),range(-6,-2)):
            sig=side(u,w,h,x)
            assert sig==api.sig(u,w,h,x)
            assert sig in tags
            lookup[u,w,h,x]=sig
            local.add(sig)
        assert sorted(local)==api.tags(u)and local<=set(api.TAGS)
        seen|=local
    assert len(lookup)==4356 and seen==set(tags)
    def complete(signatures):
        assert len(signatures)==len(set(signatures))
        for u in range(11):
            assert set(api.tags(u))<=set(signatures)
        assert seen==set(signatures)
    complete(api.TAGS)
    omissions=0
    for q in tags:
        try:complete(tuple(k for k in api.TAGS if k!=q))
        except AssertionError:omissions+=1
        else:raise AssertionError(('missing signature accepted',q))
    assert omissions==8
    meta=actual_meta();assert tuple(api.meta)==meta
    masses(cfg,api.book(),meta)
    bands={};counts={};slots=0
    for u in range(11):
        data=[0]*8
        for w,x,s in product(range(11),range(-6,-2),range(98)):
            val=lookup[u,w,clipped(s-43),x]
            data[tags.index(val)]|=1<<(128*(4*w+x+6)+s)
        for i,v in enumerate(data):
            assert api.band(u,i)==v
            bands[u,i]=v
        lengths=Counter()
        for s in range(98):
            for j,(x,w,c)in enumerate(meta):
                i=tags.index(side(u,w,s-43,exposed(x,c)))
                a=key(w,x,c);bit=128*a+s
                assert (data[i]>>bit)&1 and 0<=a<44
                assert api.gate(x,c)+6+4*w==a and api.clamp(s-43)==clipped(s-43)
                lengths[i]+=1;slots+=1
            if s>=77:counts[u,s-77]=tuple(lengths[a]for a in range(8))
    assert slots==943250
    layers=json.loads((folder/'data/partitions.json').read_bytes())
    assert len(layers)==classes and sum(len(m['rects'])for m in layers)==products
    visited=set();total=admissible=keypairs=0
    for layer in layers:
        e=layer['d'];assert e==max(x[0]for x in layer['zone'])
        rectangles=[(int(r['left'],16),int(r['right'],16))for r in layer['rects']]
        for d,u,v in layer['zone']:
            assert (d,u,v)not in visited and 0<=d<=e<=20
            visited.add((d,u,v));mask2=api.legal(min(d,4),u,v)
            work=0
            for i,j in product(range(8),repeat=2):
                ok=both(d,u,v,tags[i],tags[j])
                assert ok==bool(mask2>>(8*i+j)&1)
                if not ok:continue
                keypairs+=1
                left=bands[u,i]<<(e-d);right=bands[v,j]
                assert any((a&left)==left and (b&right)==right for a,b in rectangles),(d,u,v,i,j)
                work+=counts[u,d][i]*counts[v,0][j]
            total+=875*875*78*(78+d);admissible+=work
    assert visited=={(d,u,v)for d in range(21)for u in range(11)for v in range(11)if d or u<=v}
    assert 0<admissible<total
    # Recount with the program's clamped row function and disjoint products.
    groups={}
    for u in range(11):
        row_counts=Counter()
        for s in range(98):
            row_counts.update(api.signature_row(u,api.clamp(s-43)))
            if s>=77:groups[u,s-77]=row_counts.copy()
    other=0
    for d,u,v in visited:
        cells=set()
        for ls,rs in api.rect(min(4,d),u,v):
            for l in ls:
                for r in rs:
                    assert (l,r)not in cells
                    cells.add((l,r))
                    other+=groups[u,d][l]*groups[v,0][r]
    assert other==admissible
    assert total==sum((78+d)*78 for d,u,v in visited)*len(meta)**2
    # The color of an ordinary code may change its mass without changing its connectivity.
    def value(code):
        h,q=divmod(code-13,875);x,w,c=meta[q]
        return side(7,w,h-43,exposed(x,c))
    assert [both(0,7,7,value(x),value(13))for x in (41102,40536,40537,40538)]==[True,False,False,False]
    def geometry(code):
        h,q=divmod(code-13,875);x,w,c=meta[q]
        return h-43,w,exposed(x,c)
    assert geometry(34552)==geometry(34553)!=geometry(35428)
    return dict(rate=rate,classes=classes,mask_products=products,distinct_tags=sorted(seen),
                side_inputs=len(lookup),omissions_rejected=omissions,catalogue_entries=875*78,
                label_slots=slots,raw_triples=len(visited),pair_signature_tests=64*len(visited),
                permitted_signature_cells=keypairs,total_label_pairs=total,allowed_label_pairs=admissible)
def main(archive):
    with archive.open('rb')as stream:
        pin=hashlib.file_digest(stream,'sha256').hexdigest()
        assert pin in PINS,'This check accepts only the exact v7 archives specified in PINS.'
        stream.seek(0)
        with TemporaryDirectory()as work,zipfile.ZipFile(stream)as z:
            d=P(work).resolve();files=z.namelist()
            assert len(set(files))==len(files)
            for n in ('kernel','read_witness','filter','witness','codes','bands'):
                (d/'tools').mkdir(exist_ok=True)
                (d/'tools'/(n+'.py')).write_bytes(z.read('tools/'+n+'.py'))
            (d/'data').mkdir()
            for n in ['legacy.json','partitions.json','prices.json']:
                full='data/'+n
                if full in files:(d/full).write_bytes(z.read(full))
            sys.path.insert(0,str(d/'tools'))
            import bands
            assert bands.root==d and all(P(sys.modules[n].__file__).parent==d/'tools'
                for n in ('kernel','read_witness','filter','witness','codes','bands'))
            data=check(bands,*PINS[pin],d)
    print(json.dumps(dict(input=pin,**data),sort_keys=True))
if __name__=='__main__':
    assert len(sys.argv)==2
    main(P(sys.argv[1]))

