"""Independent source-level accounting of arrays, row intervals and masks.
The proof obligations themselves are checked by Lean, not by this extractor.
"""
from pathlib import Path as P
from hashlib import sha256
from functools import lru_cache
import json,re,struct,sys
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
ROOT=P(__file__).resolve().parent
def words(text,name):
    m=re.search(r'\bdef '+name+r' : ℕ :=\s+(0x[0-9a-f]+)',text)
    assert m is not None
    return int(m[1],0)

def membership(get):
    source=get('PriceTree01')
    mask=words(source,'membershipWord');child=words(source,'childWord');leaf=words(source,'leafWord')
    members=[(mask>>(88*k))%(1<<88)for k in range(175)]
    assert mask>>(88*175)==child>>(16*175)==leaf>>(8*88)==0
    assert members[0]==(1<<88)-1
    leaves=set();visited=set()
    def visit(i):
        assert i<175 and i not in visited
        visited.add(i)
        a,b=(child>>(16*i))%256,(child>>(16*i+8))%256
        if a==b==i:
            assert members[i].bit_count()==1
            leaves.add(i)
        else:
            visit(a);visit(b)
            assert not members[a]&members[b] and members[a]|members[b]==members[i]
    visit(0)
    assert len(visited)==175 and len(leaves)==88
    for j in range(88):
        k=(leaf>>(8*j))%256
        assert k in leaves and members[k]==1<<j
    return members

def cards(data,d,members):
    # Each address (h,k) stores 88x88 bits. The Cartesian product of
    # descendants of A and B is represented by exactly one such bitset.
    @lru_cache(None)
    def rectangle(a,b):
        return sum(members[b]<<(88*i)for i in range(88)if members[a]&(1<<i))
    seen=[[0]*156 for _ in range(156+d)]
    total=0
    for h,a,b,msk in data:
        assert 0<=h<156+d and 0<=a<175 and 0<=b<175 and 0<msk<1<<156
        rect=rectangle(a,b)
        while msk:
            bit=msk&-msk;k=bit.bit_length()-1
            assert not seen[h][k]&rect,('duplicate',h,k,a,b)
            seen[h][k]|=rect
            msk^=bit;total+=1
    allbits=(1<<(88*88))-1
    for h,row in enumerate(seen):
        assert all(v==allbits for v in row),('omission',d,h)
    return total,(156+d)*156*88*88

def plan(get,label,members):
    is_shared=label=='Spread';d=16 if is_shared else int(label)
    code=get('SpreadPlan01' if is_shared else 'PricePlan'+label)
    group='spreadGroup' if is_shared else 'group'+label+'_'
    name='spreadPlan' if is_shared else 'plan'+label
    expr=re.search(r'\bdef '+name+r' : List [^\n]+:=\s+(.*?)\n\n',code,re.S)[1]
    parts=re.split(r'\s+\+\+\s+',expr)
    jobs=[];checks={};thms=[]
    for i,part in enumerate(parts):
        assert part==group+f'{i:02}'
        block=re.search(r'\bdef '+part+r' : List .+? := \[(.*?)\]',code,re.S)[1]
        rows=[(int(h),int(a),int(b),int(ms,16))for h,a,b,ms in re.findall(
            r'\((\d+),(\d+),(\d+),(0x[0-9a-f]+)\)',block)]
        assert 0<len(rows)==block.count('(')<=96 and (i==len(parts)-1 or len(rows)==96)
        key=f'PriceArithmetic{label}G{i:02}'
        body=get(key)
        call='spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16)' if is_shared else f'quickJob {label} (fromRows matrixRows{label})'
        actual=[(int(h),int(a),int(b),int(ms,16))for h,a,b,ms in re.findall(
            re.escape(call)+r' (\d+) (\d+) (\d+) (0x[0-9a-f]+)',body)]
        assert rows==actual,(label,i)
        jobs.extend(rows)
        checks[key]=body.count('by decide +kernel')
        assert checks[key]==(len(rows)+3)//4
        thms.append(f'verified{label}_{i:02}')
        assert 'theorem '+thms[-1]+' :'in body
    assert re.findall(r'^import (\w+)',get('PriceNumbers'+label),re.M)==list(checks)
    active,count=cards(jobs,d,members)
    def should_fail(modified):
        try:cards(modified,d,members)
        except AssertionError:return
        raise ValueError('corrupt plan accepted')
    should_fail(jobs+[jobs[0]])
    should_fail(jobs[1:])
    return dict(groups=len(parts),masks=len(jobs),lanes=active,covered=count),checks,thms

def table(text,label):
    cells=[]
    names=re.search(r'\bdef '+label+r' : List Triple :=\s+([^\n]+)',text)[1].split(' ++ ')
    assert len(names)==len(set(names))
    for name in names:
        start=text.index('def '+name+' : List Triple := [')
        block=text[start:text.index(']',start)]
        raw=re.findall('⟨([^⟩]*)⟩',block)
        assert raw and len(raw)==block.count('⟨')
        for trip in raw:
            row=[0]*399
            parts=trip.split(', ')
            assert len(parts)==3
            for c,value in enumerate(parts):
                assert re.fullmatch(r'0x[0-9a-f]+|\(-0x[0-9a-f]+\)',value)
                z=int(value.strip('()'),0)
                for j in range(133):
                    v=(z+(1<<255))%(1<<256)-(1<<255)
                    assert -(1<<59)<=v<1<<59
                    row[3*j+c]=v
                    z=(z-v)>>256
                assert not z
            cells.append(row)
    return cells

def prove_counts(get):
    members=membership(get)
    counts={};names=[];plans={};proofs=[]
    for label in ['0','1','2','3','Spread']:
        ans,num,thms=plan(get,label,members)
        counts.update(num);plans[label]=ans;proofs.extend(thms)
    assert [sum(x[key] for x in plans.values())for key in ['groups','masks','lanes','covered']]==[133,12531,153320,968867328]
    assert sum(counts.values())==3136
    packed=get('PriceSpread16')
    center=table(packed,'centerRows16');delta=table(packed,'deltaRows16')
    assert len(center)==len(delta)==447
    lows=[[1<<60]*399 for _ in range(447)]
    highs=[[-(1<<60)]*399 for _ in range(447)]
    matrices=[]
    for d in range(17):
        a=table(get('PriceData'+str(d)),'matrixRows'+str(d))
        assert len(a)==3*(133+d)
        h=sha256()
        for t in a:h.update(struct.pack('<399q',*t))
        if d>=4:
            pad=3*(16-d)
            for i in range(447):
                v=a[i-pad] if i>=pad else [0]*399
                lows[i]=list(map(min,lows[i],v))
                highs[i]=list(map(max,highs[i],v))
        if d==4:
            assert a[144][152]==0 and center[180][152]==-135 and delta[180][152]==135
            assert abs(2*a[168][152]-center[180][152])>delta[180][152]
        merges=get(f'AllRows{d:02}')
        deps=re.findall(r'^import (\w+)',merges,re.M)
        assert len(deps)==9
        at=0
        for dep in deps:
            assert dep==f'CheckGap{d:02}At{at:03}'
            source=get(dep)
            names.append(f'rows{d:02}_{at:03}')
            assert 'theorem '+names[-1]+' :' in source
            blocks=re.findall(r'blockCheck01 matrixRows(\d+) \((reducedTarget|tailTarget) (\d+) secondTable(\d+)\) (\d+) (\d+) = true := by decide \+kernel',source)
            assert blocks and len(blocks)==source.count('by decide +kernel')
            counts[dep]=len(blocks)
            for m,method,b,c,i,n in blocks:
                assert int(m)==int(b)==int(c)==d and int(i)==at and 0<int(n)<=7
                assert (method=='tailTarget')==(at>=225+3*d)
                at+=int(n)
        assert at==len(a)
        matrices.append(dict(gap=d,rows=at,sha256_int64le=h.hexdigest()))
    for i in range(447):
        assert center[i]==list(map(int.__add__,lows[i],highs[i]))
        assert delta[i]==list(map(int.__sub__,highs[i],lows[i]))
    assert sum(x['rows']for x in matrices)==7191 and sum(counts.values())==4405
    gates=dict(prices=proofs,rows=names,counts=counts)
    return dict(matrices=matrices,plans=plans),gates
if __name__=='__main__':
    record,gates=prove_counts(lambda n:(ROOT/'src'/(n+'.lean')).read_text())
    assert record==json.loads((ROOT/'coverage.json').read_bytes())
    assert gates==json.loads((ROOT/'catalog.json').read_bytes())['bindings']
    print('PASS 17 matrices, 7191 rows and 2869209 signed entries, including alignment')
    print('PASS 12531 masks, 153320 comparisons, 968867328 leaf pairs and ten negative controls')
