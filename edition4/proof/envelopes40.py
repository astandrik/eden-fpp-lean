"""An independent integer evaluation of every selected envelope on the
literal arrays in the Lean sources. No packed convolutions or NumPy.
This checks numerical margins. Only Lean supplies the implication for the
lattice model and the agreement with the exact contact operator.
"""
from pathlib import Path
from hashlib import sha256
from functools import lru_cache
import json,re,sys,struct,time
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT))
import coverage40
T=1<<53
Q=1<<61
def shapes(get):
    source=get('PriceCells')
    raw=source.split('def nodeWords01 : List CellWord := [',1)[1].split(']',1)[0]
    rows=re.findall(r'⟨(0x[0-9a-f]+), (0x[0-9a-f]+)⟩',raw)
    assert len(rows)==raw.count('⟨')==175
    def unpack(x,bias):
        value=int(x,16)
        assert value<1<<(69*64)
        return tuple(((value>>(64*i))&((1<<64)-1))-bias for i in range(69))
    return [(unpack(x,1<<62),unpack(r,0))for x,r in rows]

def place(cell,N,h):
    # Addresses 0..N-1 comprise N/3 successive heights. The local
    # first anchor is nine levels below the first retained height.
    m,r=cell
    middle=[];radius=[];absolute=[]
    for i in range(N):
        v=i//3+9-h
        if v< -14:continue
        if v>=9:
            if i%3==0:
                middle.append((i,T));absolute.append((i,T))
            continue
        k=3*(v+14)+i%3
        if m[k]:middle.append((i,m[k]))
        if r[k]:radius.append((i,r[k]))
        if m[k] or r[k]:absolute.append((i,abs(m[k])+r[k]))
    return middle,radius,absolute

def evaluate(get,cells,d):
    shared=d==16
    if shared:
        words=get('PriceSpread16')
        A=coverage40.table(words,'centerRows16')
        width=coverage40.table(words,'deltaRows16')
        assert all(min(r)>=0 for r in width)
        cols_delta=list(zip(*width))
        plan=get('SpreadPlan01')
    else:
        A=coverage40.table(get('PriceData'+str(d)),'matrixRows'+str(d))
        plan=get('PricePlan'+str(d))
    N=3*(133+d);M=399
    assert len(A)==N and all(len(row)==M for row in A)
    cols=list(zip(*A))
    entries=re.findall(r'\((\d+),(\d+),(\d+),(0x[0-9a-f]+)\)',plan)
    budget=(Q*T*T//10**13-(134+d)*134*T*T//2)*(2 if shared else 1)

    @lru_cache(None)
    def left(h,a):
        m,r,ab=place(cells[a],N,h)
        u=[sum(val*col[i]for i,val in m) for col in cols]
        e=[abs(uj)+sum(val*abs(col[i])for i,val in r)for col,uj in zip(cols,u)]
        w=[sum(val*col[i]for i,val in ab)for col in cols_delta]if shared else []
        return u,e,w,r
    @lru_cache(None)
    def right(k,b):
        n,s,ab=place(cells[b],M,k)
        z=[abs(sum(val*row[j]for j,val in n))for row in A]
        return n,s,ab,z
    def price(h,a,k,b):
        u,e,w,r=left(h,a)
        n,s,ab,z=right(k,b)
        main=sum(u[j]*val for j,val in n)+sum(e[j]*val for j,val in s)+sum(z[i]*val for i,val in r)
        extra=sum(w[j]*val for j,val in ab) if shared else 0
        return main+extra,main,extra

    count=0;record=None;digest=sha256()
    for hu,au,bu,bits in entries:
        h,a,b=int(hu),int(au),int(bu)
        mask=int(bits,16)
        for k in range(156):
            if not(mask>>k&1):continue
            value,main,extra=price(h,a,k,b)
            assert value<=budget,(h,a,k,b,value,budget)
            row=(value,h,a,k,b,main,extra)
            digest.update(struct.pack('>4H',h,a,k,b))
            digest.update(value.to_bytes(32,'big',signed=True))
            if record is None or value>record[0]:record=row
            count+=1
    assert record
    # Dropping the refinements at the two sensitive anchors fails the
    # sufficient envelope test even though the refined leaves pass.
    assert price(*record[1:5])==(record[0],record[5],record[6])
    if d in (3,16):
        h,k=(119,75)if d==3 else (100,82)
        assert price(h,0,k,0)[0]>budget
    result=dict(d=d,masks=len(entries),comparisons=count,maximum=record[0],location=list(record[1:5]),
        center=record[5],penalty=record[6],budget=budget,margin=budget-record[0],digest=digest.hexdigest())
    # Releasing the caches between slices bounds the footprint.
    left.cache_clear();right.cache_clear()
    return result
def run(get):
    cs=shapes(get);out=[]
    t=time.monotonic()
    for d in [0,1,2,3,16]:
        x=evaluate(get,cs,d)
        print('gap'if d<4 else'aligned',d,'comparisons',x['comparisons'],'margin',x['margin'],
              'at',x['location'],'seconds',round(time.monotonic()-t,2),flush=True)
        out.append(x)
    assert sum(a['masks']for a in out)==12531 and sum(a['comparisons']for a in out)==153320
    assert out[-1]['margin']==526801315732303862909226527801387506
    return out
if __name__=='__main__':
    info=run(lambda n:(ROOT/'src'/(n+'.lean')).read_text())
    assert info==json.loads((ROOT/'envelopes.json').read_bytes())
    print('PASS 153320 exact comparisons on the actual signed arrays')
