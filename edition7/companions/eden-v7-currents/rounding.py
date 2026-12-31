"""Exact rounding at the three necessary pairs. Only compare each pair
against its own physical matrix. A positive test need not extend to any other pair."""
import sys,json,hashlib,time,itertools
from fractions import Fraction as Q
from pathlib import Path
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
import derive as D
assert D.digest(here/'tools/columns.py')==D.cfg['files']['tools/columns.py']
import columns as C
k=D.k
def matrix(g,x):
    k.q['shifts']=[v+u for v,u in zip(D.base,(x[0],x[1],0,x[2],0,0,0,0),strict=True)]
    k.side.cache_clear();k.terms.cache_clear();k.movement.cache_clear();C.piece.cache_clear()
    result=C.columns(*g)
    for i,j in [(0,0),(63,63),(70,74),(112,127),(158+3*g[0],158)]:
        assert k.triplet(*g,i,j)==result[j][i]
    return result
def weights(addr,n):return [(3*(x+21)+t,q)for x,t,q in D.weights(addr,n)]
def subset(g,l,r,x):
    q=matrix(g,x)
    return [(a*b,q[j][i])for i,a in weights(l,159+3*g[0])for j,b in weights(r,159)]
def raw(rec):
    g,l,r=rec['addresses']
    points=[(0,0,0),(1,0,0),(0,1,0),(0,0,1)]
    mats=[subset(g,l,r,v)for v in points]
    rows=[]
    for col in zip(*mats,strict=True):
        ((w,a),(_,b),(_,c),(_,e))=col
        assert all(z==w for z,_ in col)
        rows.append((w,a,b-a,c-a,e-a))
    assert [sum(t[0]*t[i]for t in rows)for i in range(1,5)]==[r*rec['divisor']for r in rec['terms']]
    return rows
def floor_product(values,v,bits=58):
    x,y,z=v
    return sum(w*min((1<<62)-1,((a+b*x+c*y+d*z)<<bits)//k.UNIT)for w,a,b,c,d in values)
def run():
    packed=json.loads((here/'derived.json').read_bytes())
    r=packed['rows'];rows=[e['terms']for e in r]
    m=[raw(v)for v in r]
    a=packed['integer'];(l,h),(s,t)=packed['triangle_box']
    passing=[];count=0;reasons=[0]*3
    for y,z in itertools.product(range(l,h+1),range(s,t+1)):
        v=(a-2*y-4*z,y,z)
        if min(D.margin(r,v)for r in rows)<0:continue
        count+=1
        vals=[floor_product(x,v)for x in m]
        for i,q in enumerate(vals):reasons[i]+=int(q<0)
        if min(vals)>=0:passing.append((min(vals),v))
    assert count==packed['attainers']
    probes=[packed['point'],[-25850456991,16439532796,8865455398],[-13*10**9,26*10**9,0]]
    if passing:probes.append(max(passing)[1])
    checks=[]
    for v in probes:
        V=[]
        for i,rec in enumerate(r):
            trace=matrix(tuple(rec['addresses'][0]),v)
            _,l0,r0=rec['addresses'];x0=weights(l0,len(trace[0]));y0=weights(r0,len(trace))
            before=sum(xx*yy*trace[j][i] for i,xx in x0 for j,yy in y0)
            assert before==D.margin(rec['terms'],v)*rec['divisor']
            f=floor_product(m[i],v)
            assert f==sum(xx*yy*min((1<<62)-1,(trace[j][i]<<58)//k.UNIT)for i,xx in x0 for j,yy in y0)
            assert f*k.UNIT<=before<<58
            V.append([before,f])
        checks.append(dict(point=v,raw_and_floor=V))
    print(json.dumps(dict(box=packed['triangle_box'],objective=a,attainers=count,passes=len(passing),rejections=reasons,
        shifted_tests=checks,physical_scale=k.UNIT,law=k.M),indent=1,sort_keys=True))
if __name__=='__main__':run()
