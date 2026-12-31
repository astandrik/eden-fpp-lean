"""Three necessary contact tests under shifts of c1, c2 and c4.
Evaluate their four affine coefficients from the field by contraction.
No precomputed slopes, optimization packages or candidate verification logs."""
import sys,hashlib,json,math
from pathlib import Path
from functools import lru_cache
from fractions import Fraction as Q
from itertools import product
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
root=Path(__file__).resolve().parent
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
inputfile=root/'data/input.json'
assert digest(inputfile)=='63d3ae908f63c9fcba5354fb4a8cb1fb1589865b3e4a5e1bdb8b03a746de462d'
cfg=json.loads(inputfile.read_bytes())
for path in ['data/legacy.json','tools/kernel.py','tools/codes.py','tools/filter.py','tools/read_witness.py']:
    assert digest(root/path)==cfg['files'][path]
sys.path.insert(0,str(root/'tools'))
import kernel as k,filter as mask
base=[int(x) for x in cfg['shifts']]
codes=mask.book()
assert k.q['shifts']==[base[0]-13*10**9,base[1]+26*10**9,*base[2:]]
rows=[((4,5,8),(37,153),(42,430)),((1,8,8),(44,126),(38,150)),((0,8,8),(43,421),(43,588))]
def weights(addr,size):
    shift,index=addr;assert 0<=3*shift<size+75 and index in mask.authored()
    v=codes[index]
    assert len(v)==78 and min(v)>=0 and sum(v)==k.M
    r={}
    for j,w in enumerate(v):
        i=max(j+3*shift-75,0)
        if w and i<size:r[i]=r.get(i,0)+w
    return tuple((i//3-21,i%3,value)for i,value in r.items())
def permission(g,a,b):
    d,u,v=g
    assert g in k.plan
    def label(side,af):
        h,c=af;x,p,col=mask.meta[c]
        return mask.sig(side,p,max(-4,min(4,h-43)),mask.gate(x,col))
    s,t=label(u,a),label(v,b)
    assert s and t and not mask.unlinked(min(d,4),u,v,s,t)
    assert any(s in l and t in r for l,r in mask.rect(min(d,4),u,v))
    return [s,t]
def features(u,weights):
    @lru_cache(None)
    def values(z):
        return [sum(c*fn(x,y,z) for x,y,c in weights)for fn in
                (lambda x,y,t:k.ext(t-3*x,y),k.atom,
                 lambda x,y,t:k.PG(u,x,y,t),lambda x,y,t:k.G(u,x,y,t))]
    return values
def make_row(key):
    g,l,r=key;d,u,v=g;labels=permission(g,l,r)
    p=features(u,weights(l,159+3*d));q=features(v,weights(r,159))
    def contact(dx):
        # For each new input recompute the four forms and their transposes.
        k.q['shifts']=[a+b for a,b in zip(base,dx,strict=True)]
        k.side.cache_clear();k.terms.cache_clear();k.movement.cache_clear()
        def half(d,u,v,x,y):
            _,a,b,c=k.terms(u)
            terms=((k.side(u,v,d),0,2),(a,1,3),(b,1,2),(c,0,3))
            return sum(value*x(i)[i0]*y(j-3*d)[j0]for matrix,i0,j0 in terms
                       for (i,j),value in matrix.items())
        return half(d,u,v,p,q)+half(-d,v,u,q,p)
    def vec(values):return (values[0],values[1],0,values[2],0,0,0,0)
    original=contact((0,)*8)
    r=[original]+[contact(vec(e))-original for e in ((1,0,0),(0,1,0),(0,0,1))]
    assert original>0
    unit=math.gcd(*r);prim=[x//unit for x in r]
    for point in [(-13*10**9,26*10**9,0),(-25850456991,16439532796,8865455398),
                    (2**40,-2**41,-2**39),(-25850482843,16439549237,8865464264)]:
        assert contact(vec(point))==unit*margin(prim,point)
    return dict(terms=prim,divisor=unit,addresses=key,labels=labels)
def margin(row,point):return row[0]+sum(a*b for a,b in zip(row[1:],point,strict=True))
def det(a,b):return a[0]*b[1]-b[0]*a[1]
def dual(data):
    # Fix h=x+2y+4z. Project the inequalities onto (y,z) and take 2x2 minors.
    r=[item['terms']for item in data]
    basis=[(p-2*b,q-4*b)for a,b,p,q in r]
    weights=[det(basis[(j+1)%3],basis[(j+2)%3])for j in range(3)]
    if weights[0]<0:weights=[-t for t in weights]
    assert min(weights)>0
    h=math.gcd(*weights);weights=[t//h for t in weights]
    N,A,B,C=[sum(w*x for w,x in zip(weights,coefs,strict=True))for coefs in zip(*r,strict=True)]
    D=-A;assert D>0 and B==-2*D and C==-4*D
    score=N//D
    assert D*score<=N<D*(score+1)
    rhs=[-a-score*b for a,b,p,q in r]
    triangle=[]
    for i in range(3):
        j=(i+1)%3
        div=det(basis[i],basis[j])
        y=Q(rhs[i]*basis[j][1]-rhs[j]*basis[i][1],div)
        z=Q(rhs[j]*basis[i][0]-rhs[i]*basis[j][0],div)
        assert min(margin(t,(score-2*y-4*z,y,z))for t in r)>=0
        triangle.append((y,z))
    ranges=[(math.ceil(min(values)),math.floor(max(values)))for values in zip(*triangle,strict=True)]
    counts=0;best=None
    for y,z in product(*(range(i,j+1)for i,j in ranges)):
        p=score-2*y-4*z,y,z
        least=min(Q(margin(t,p),t[0])for t in r)
        if least>=0:
            counts+=1
            if best is None or least>best[0]:best=(least,p)
    assert best and min(margin(t,best[1])for t in r)>0
    assert sum(a*b for a,b in zip((1,2,4),best[1],strict=True))==score
    limit=Q(10**17,244709030338783178+Q(N,D))
    assert limit>Q(4086485,10**7)
    return dict(rows=data,weights=weights,numerator=N,denominator=D,integer=score,point=best[1],
        triangle_box=ranges,attainers=counts,comparisons=math.prod(j-i+1 for i,j in ranges),
        lower_possible_quotient=str(limit),minimum=str(best[0]))
if __name__=='__main__':
    print(json.dumps(dual([make_row(q)for q in rows]),sort_keys=True,indent=1))
