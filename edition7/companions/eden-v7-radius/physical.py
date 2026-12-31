"""Integer contacts from the original 1329 data. No optimizer, projection prices or stored slopes."""
from pathlib import Path
from itertools import product
from functools import cache
import hashlib,json,math,sys
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here/'tools'))
import kernel as k
import filter as f
assert k.root==here and f.root==here
start=tuple(k.q['shifts']+k.g['rim_pp'])
directions=(1,2,3,4,5,6,7,8,1,2,3,4)
def dot(a,b):
    return sum(u*v for u,v in zip(a,b,strict=True))
assert dot(start,directions)==244709030338783178
def occ(m,i):
    return i==0 or (1<=i<=4 and k.MASK[m] & 1<<(i-1)==0)
NODES=[tuple(b for b in range(3)if z&(1<<b))for z in range(8)]
def active(a,b,u,v,h):
    return all(i+h<4 and (not occ(v,i+h) or i+h in b) for i in a)
def closed(block,rows,shifts):
    for s,u in zip(block,rows,strict=True):
        for i in s:
            if not occ(u,i) or any(occ(u,j) and j not in s for j in (i+1,i-1)):return False
    for a,b,h in shifts:
        if not active(block[a],block[b],rows[a],rows[b],h):return False
        if not active(block[b],block[a],rows[b],rows[a],-h):return False
    return True
def permission(d,u,v,h,l,t,r):
    assert (d,u,v)in k.plan and 0<=h<78+d and 0<=t<78 and 0<=l<875 and 0<=r<875
    w0,w,m=f.meta[l];z0,z,n=f.meta[r]
    x=w0-(0 if m==3 else 5);y=z0-(0 if n==3 else 5)
    # The no-exit definition in the four physical rows, before clamping.
    for block in product(NODES,repeat=4):
        if not any(block):continue
        if not all(-a>x+3 for a in block[1])or not all(-a>y+3 for a in block[3]):continue
        assert not closed(block,[u,w,v,z],[(0,1,h-43),(2,3,t-43),(0,2,d)]),block
    a=f.sig(u,w,f.clamp(h-43),f.gate(w0,m))
    b=f.sig(v,z,f.clamp(t-43),f.gate(z0,n))
    assert a and b and not f.unlinked(min(4,d),u,v,a,b)
    return [a,b]
def atomdata(u,h,index,length):
    q=f.book()[index]
    assert len(q)==78 and min(q)>=0 and sum(q)==k.M
    args=[]
    for j,w in enumerate(q):
        i=max(0,3*h+j-75)
        if i<length and w:args.append((i//3-21,i%3,w))
    @cache
    def image(t):
        return (sum(w*k.ext(t-p*3,b)for p,b,w in args),
            sum(w*k.atom(p,b,t)for p,b,w in args),
            sum(w*k.PG(u,p,b,t)for p,b,w in args),
            sum(w*k.G(u,p,b,t)for p,b,w in args))
    return image
def evaluate(d,u,v,left,right):
    def orient(i,j,a,L,R):
        _,z,lr,rl=k.terms(i)
        return sum(w*L(x)[p]*R(y-3*a)[q]for H,p,q in
          [(k.side(i,j,a),0,2),(z,1,3),(lr,1,2),(rl,0,3)] for (x,y),w in H.items())
    return orient(u,v,d,left,right)+orient(v,u,-d,right,left)
def recover(items,controls):
    cells=[]
    for item in items:
        d,u,v,h,l,t,r=item['addr']
        assert permission(*item['addr'])==item['label']
        cells.append((d,u,v,atomdata(u,h,l,159+3*d),atomdata(v,t,r,159)))
    def measure(v):
        k.q['shifts']=list(v[:8]);k.g['rim_pp']=list(v[8:])
        k.side.cache_clear();k.terms.cache_clear()
        return [evaluate(*cell)for cell in cells]
    # Determine the intercept and all directions by independent substitutions.
    ctr=measure(start)
    bydir=[]
    for j in range(12):
        point=list(start);point[j]+=1
        bydir.append([u-v for u,v in zip(measure(point),ctr,strict=True)])
    for i,q in enumerate(items):
        y=[ctr[i]]+[v[i]for v in bydir]
        div=math.gcd(*y)
        assert div==q['scale'] and y==[div*x for x in [q['a'],*q['r']]]
    for x in [list(map(int,(-d for d in start))),*controls]:
        assert measure([u+v for u,v in zip(start,x,strict=True)])==[
          (item['a']+dot(x,item['r']))*item['scale'] for item in items]
    measure(start)
    print('Physical checks',len(items),'rows,',4096*len(items),'subsets,',len(items)*(14+len(controls)),'contacts')
if __name__=='__main__':
    def read(n):return json.loads((here/n).read_bytes())
    k.audit()
    recover(read('seven.json')['rows'],[read(n)['x']for n in ('int-box.json','found-3.json')])

