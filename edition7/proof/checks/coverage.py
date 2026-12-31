"""Independent combinatorial inventory of the lower certificate.
Read the Lean text as data. Count real cells, marked cells, projected addresses,
nonzero labels, supplementary repairs and tree leaves separately."""
import functools,hashlib,itertools,json,sys,re
from collections import Counter
from pathlib import Path
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
def owns(m,h,x):
    return x<=h and h-x not in ((),(1,),(1,2),(2,))[m]
def force(i,h,j,v,pick):
    if i==3:return v<=h-2
    return i in (1,2) and (not owns(j,v,h) or (h==v and j in (1,2) and pick))
def keys():
    for d,u,v in itertools.product(range(17),range(4),range(4)):
        if (d==0 and u>v)or(d==16 and u!=0):continue
        for g in range(2 if d==0 and {u,v}<={1,2}else 1):
            yield f'{d:02d}{u}{v}{g}', (d,u,force(u,-d,v,0,not g)),(0,v,force(v,0,u,-d,g))
@functools.lru_cache(None)
def mask(d,m,f):
    """Derive two bitmaps. Bits are indexed by 154*t + 23 + z + 54."""
    required=packed=0
    for t in range(416):
        u=t//104
        e=(t%104)//4-12
        power=u==0 or e>=(-3 if u==3 else -2)
        centre=-d
        seen=0
        for z in range(centre-38,54):
            h=z-max(e,0)
            if f and m!=3: active=power and owns(u,h,centre)
            else:active=(not f or centre<=h+1) and (power or (h<=centre+1 if u==3 else owns(m,centre,h)))
            if active and (e!=13 or u==0): seen|=1<<(z+77)
        required|=seen<<(t*154)
        s=54-d+max(e,0)
        def run(a,b):return ((1<<max(0,b-a))-1)<<(23+a)
        if f and m!=3:
            if not power: slots=0
            elif u==3:slots=run(s,s+2)|run(s+3,108)
            else:slots=run(s,s+1)|run(s+u+1,108)
        elif e==13 and u!=0:slots=0
        else:
            a=s-1 if f else 16-d
            if power:slots=run(a,108)
            elif u==3:slots=run(a,s+2)
            elif m==3:slots=run(a,s-2)|run(s-1,s+1)
            else:slots=run(a,s-m)|run(s,s+1)
        assert seen&slots==seen,(d,m,f,t)
        if seen!=slots:assert e==13 and u and f and m in (1,2),(d,m,f,t)
        packed|=slots<<(154*t)
    return required,packed
def read_tree(text,terms,which):
    for name,a,h,b in re.findall(r'(?m)^def ([ps]\d+) : Nat := node (\w+) (\d+) (\w+)$',text):
        q=terms[a];r=terms[b]<<int(h)
        assert not (q&r) and name not in terms and q.bit_length()<=int(h),name
        terms[name]=q|r
    prefix='new'if which=='q'else''
    groups=re.findall(r'(?m)^def ('+prefix+r'(?:branch\d+|forest)) : Tree := (.+)$',text)
    assert len(groups)>0
    nodes={};hits=Counter();uses=Counter()
    for name,entry in groups:
        words=iter(re.findall(r'[.]piece|[.]branch|[.]shift|[a-z]+\d+|\d+',entry))
        def one():
            op=next(words)
            if op=='.piece':
                n=int(next(words));value=terms[next(words)]
                label=next(words);assert label.startswith(which)
                hits[label]+=1
                assert 0 < value.bit_length() <= n and (which=='q' or value.bit_length()==n),(label,n)
                return value
            if op=='.branch':
                a=one();b=one_after()
                assert not (a&b),'overlapping allocated labels'
                return a|b
            if op=='.shift':return one_after()
            uses[op]+=1
            return nodes[op]
        def one_after():
            dx=int(next(words));return one()<<dx
        assert name not in nodes
        nodes[name]=one()
        assert next(words,None)is None
    assert set(nodes)==set(uses)|{prefix+'forest'} and all(v==1 for v in uses.values())
    assert set(hits)==set(re.findall(r'(?m)^def ('+which+r'\d+) : Cut :=',text))
    data=nodes[prefix+'forest']
    assert data.bit_length()<=154*416
    return data,len(hits),sum(hits.values())
def inventory(src,sha_list):
    result=[];totals=Counter()
    def read(m):
        b=(src/(m+'.lean')).read_bytes()
        assert hashlib.sha256(b).hexdigest()==sha_list[m]['sha'],m
        return b.decode()
    for tag,left,right in keys():
        core=read('Q7SForest'+tag)
        fresh=read('Q7TriTree'+tag)
        for side,rule in [('L',left),('R',right)]:
            d,m,f=rule
            assert f'def flag{side} : Nat := mask {d} {m} {str(bool(f)).lower()}\n'in core,tag
        words={'0':0,'1':1}
        data,cuts,leaves=read_tree(core,words,'item')
        change,pairs,slices=read_tree(fresh,words,'q')
        assert data==change,tag
        a,b=mask(*left);g,h=mask(*right)
        terms=re.findall(r'(?m)^def (fix[0-9]+) : Repair := ⟨(\d+),(\d+),',fresh)
        assert ('def fixes : List Repair := ['+','.join(x for x,_,_ in terms)+']')in fresh
        repairs=0
        for key,t,j in terms:
            assert 0<=int(t)<416 and 0<=int(j)<108
            slot=int(t)*154+23+int(j)
            assert repairs&(1<<slot)==0
            repairs|=1<<slot
        assert h&repairs==repairs,tag
        row=dict(cuts=cuts,pairs=pairs,leaves=leaves,slices=slices,left=a.bit_count(),packed_left=b.bit_count(),
                right=g.bit_count(),packed_right=h.bit_count(),left_superset=int(a!=b),right_superset=int(g!=h),
                activated=(data&h).bit_count(),active_required=(data&g).bit_count(),all_labels=data.bit_count(),
                fixes=repairs.bit_count(),semantic_repairs=(repairs&g).bit_count(),pairs_full=a.bit_count()*g.bit_count(),
                pairs_pack=b.bit_count()*h.bit_count(),left_times_cuts=b.bit_count()*cuts)
        totals.update(row)
        result.append(dict(id=tag,**row))
    assert len(result)==len(set(t['id']for t in result))==257
    return {'windows':result,'totals':dict(totals)}
def main():
    src=Path(sys.argv[1]);plan=json.loads(Path(sys.argv[2]).read_bytes())
    out=Path(sys.argv[3])
    data=inventory(src,plan['modules'])
    print(data['totals'])
    with out.open('x')as f:json.dump(data,f,sort_keys=True,indent=1);f.write('\n')
if __name__=='__main__':main()
