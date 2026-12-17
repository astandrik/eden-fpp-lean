"""Independent profile and pointwise checks of the finite operator calculation."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from hashlib import sha256
from itertools import product
from pathlib import Path
import json
import sys
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from witness import W,D,D2,D6,BITS,SIGNS,INPUT,DEPTHS,VN,SN,PINS,EXPECTED,sources,face,pair
from verify import contact_values,end_values,statistics

# Expand each triangular list by sequential consumption, independently of
# witness.expand(). Direct vector readings use two channels, not global cells.
def ordered(labels,kind,mask):
    coords=W[labels]
    src=iter(W[kind][mask])
    result=[]
    for i,c in enumerate(coords):
        for d in coords[i+int(kind!='SITE_CORRECTION'):]:
            z=next(src)
            if z:
                result.append((divmod(c,2),divmod(d,2),z))
    assert next(src,None) is None
    return tuple(result)
CORR=[ordered('SITE','SITE_CORRECTION',m) for m in BITS]
ROT=[ordered('Y_INDEX','Y',m) for m in BITS]
AUXROT=[ordered('Z_INDEX','Z',m) for m in BITS]
def read(f,h,p):
    t,c=p
    return f(h+t)[c]
def form(f,g,h,table,eps):
    val=0
    for p,q,w in table:
        val+=w*read(f,h,p)*read(g,h,q)
        if p!=q: val+=eps*w*read(f,h,q)*read(g,h,p)
    return val
def vatom(x,a):
    return lambda t:(int(t>=x),a*int(t==x))
def e(t):
    return (1,0)
def p_map(f):
    @lru_cache(maxsize=None)
    def apply(t):
        scalar=aux=0
        for j in range(-9,10):
            x,y=f(t+j)
            scalar+=W['SCALAR'][abs(j)]*x+W['CROSS'][j+9]*y
            aux+=W['CROSS'][9-j]*x+W['AUX'][abs(j)]*y
        return scalar,aux
    return apply
def k_map(f,state):
    h,m=state
    corr=Counter()
    for p,q,w in CORR[m]:
        corr[p]+=w*read(f,h,q)
        if p!=q: corr[q]+=w*read(f,h,p)
    @lru_cache(maxsize=None)
    def apply(t):
        scalar=D*f(t)[0] if t>=h else 0
        return scalar+corr[t-h,0],corr[t-h,1]
    return apply
def u_map(f):
    @lru_cache(maxsize=None)
    def apply(t):
        u=v=0
        for j,w in enumerate(W['SHIFT'],1):
            f1,f2=f(t+j); g1,g2=f(t-j)
            u+=w*(f1-g1); v+=w*(f2-g2)
        return u,v
    return apply
def k_difference(f,g,old,new):
    a,m=old
    b,n=new
    assert a<=b
    return (D*sum(f(y)[0]*g(y)[0] for y in range(a,b))+
            form(f,g,a,CORR[m],1)-form(f,g,b,CORR[n],1))
def by_positions(i,j):
    h,m=i
    # Direct rates from independent one-dimensional geometry.
    yield 2,(h+1,0)
    if m: yield 4,(h,0)
    if j is None:return
    k,n=j
    if m and h-1<=k and (not n or h-1!=k-1): yield 4,(h,0)
    for b in range(h+1,k+1):
        if not n or b!=k-1: yield 4,(b,int(b>h+1))
def oriented(i,j,a,b):
    h,m=i
    p=p_map(a)
    msg=(lambda y:(D2,0)) if j is None else k_map(p_map(b),j)
    q=p_map(msg)
    z=D*sum(rate*k_difference(p,q,i,post) for rate,post in by_positions(i,j))
    z+=4*D*form(p,q,h,ROT[m],-1)
    z+=4*D**3*form(a,msg,h,AUXROT[m],-1)
    uk=u_map(k_map(q,i))
    ku=k_map(u_map(q),i)
    for y in range(h-16,h+19):
        c,d=uk(y); r,s=ku(y)
        if not h-12<=y<=h+14: assert (c,d)==(r,s)
        z-=p(y)[0]*(c-r)+p(y)[1]*(d-s)
    return z
def raw_contact(d,m,n,point):
    x,a,y,b=point
    left,right=(-d,m),(0,n)
    aa,bb=vatom(x,a),vatom(y,b)
    return oriented(left,right,aa,bb)+oriented(right,left,bb,aa)
def multiply(matrix,left,right,shift=0):
    total=0
    for c,row in matrix.items():
        w=left(shift+c//2)[c%2]
        if w:
            total+=w*sum(v*right(shift+u//2)[u%2] for u,v in row.items())
    return total
def raw_checks(report):
    cases=0
    stored={}
    compressed=Counter()
    representatives=set()
    peak=report['contacts']['peak']
    endcases=0
    for m in BITS:
        table=dict(end_values(m))
        for x,a in INPUT:
            got=oriented((0,m),None,vatom(x,a),e)
            assert got==table[x,a]
            endcases+=1
    for idx,(d,m,n) in enumerate(DEPTHS):
        c=report['blocks'][idx]
        assert (d,m,n)==tuple(c[k] for k in ('d','m','n'))
        M=pair(d,m,n)
        canonical=(d,m,n) if d<=17 else (min(19,d),0,n)
        if d in (18,19) and m==0:
            stored[canonical]=M
        if d>=18:
            assert M==stored[canonical]
        a_min=-21-d if d<=17 else -30
        b_max=max(32-d,23)
        assert all(a_min<=i//2<=32 for i in M)
        assert all(-21<=j//2<=b_max for row in M.values() for j in row)
        short={}
        maxi=tuple(c['first_maximum'])
        probes={
            maxi,((-11*idx-3)%31-20,SIGNS[m],(7*idx+3)%29-13,SIGNS[n]),
            (-58,-1,-58,1),(0,1,-d,-1),(33,1,0,1),
        }
        small={}
        positives=set()
        for point,z in contact_values(M):
            x,s,y,u=point
            key=max(x,a_min-1),s,min(max(y,-22),b_max+1),u
            assert short.setdefault(key,z)==z
            if point in probes: small[point]=z
            if z>0:
                assert z==peak
                positives.add(point)
        assert len(short)==4*(35-a_min)*(b_max+24)
        if canonical==(d,m,n):
            representatives.add(canonical)
            compressed['values']+=len(short)
            compressed['positive']+=sum(int(z>0)for z in short.values())
            compressed['zero']+=sum(int(z==0)for z in short.values())
            assert max(short.values())==peak
        ref={(24,a,15,b)for a in SIGNS for b in SIGNS}
        if d==0: ref.update((15,a,24,b)for a in SIGNS for b in SIGNS)
        assert positives==ref
        assert set(small)==probes
        for point,estimated in small.items():
            x,a,y,b=point
            chk=raw_contact(d,m,n,point)
            assert chk==estimated==multiply(M,vatom(x,a),vatom(y,b)),(d,m,n,point)
            cases+=1
        assert small[maxi]==peak
    assert len(representatives)==75 and compressed['values']==951648
    assert len({v['sha256']for v in report['blocks']})==75
    return {'direct_endpoints':endcases,'direct_pairs':cases,'max_locations_in_all_blocks':True,
            'optional_reduction':{'blocks':len(representatives),**compressed}}

def outside():
    checked=0; matrix_equal=0; changes=[]; farther=[]; earlier=[]
    for m,n in product(BITS,repeat=2):
        fixed=pair(27,m,n)
        assert pair(26,m,n)==fixed
        if not m:
            gap_probe=(-3,-1,14,-1)
            bit_probe=(6,-1,14,-1)
            assert raw_contact(18,0,n,gap_probe)!=raw_contact(19,0,n,gap_probe)
            assert raw_contact(17,0,n,bit_probe)!=raw_contact(17,1,n,bit_probe)
            changes.append([n,*gap_probe])
            earlier.append([n,*bit_probe])
        for large in (28,35,71):
            other=pair(large,m,n)
            assert other==fixed,(large,m,n)
            matrix_equal+=1
        for d in (0,26,27,71):
            # Extreme thresholds are checked by direct expressions outside all matrix reads.
            for hit,rep in [(-126,-58),(119,33)]:
                for tag in SIGNS:
                    for left in BITS:
                        def point(x):
                            return (x,tag,-4,+1) if left else (-4,+1,x,tag)
                        z=raw_contact(d,m,n,point(hit))
                        assert z==raw_contact(d,m,n,point(rep))
                        if hit==119: assert z==0
                        checked+=1
        assert raw_contact(27,m,n,(32,-1,14,-1))!=0
        assert raw_contact(27,m,n,(33,-1,14,-1))==0
        farther.append((m,n,32,-1,14,-1))
    return {'matched_large_gap_matrices':matrix_equal,'exterior_threshold_checks':checked,
            'gap_18_differs_from_19':changes,'bit_matters_at_17':earlier,'nonzero_at_threshold_32':farther}

def finite_boards():
    # Independent graph construction. Rows are not identified at their ends.
    counts={}
    for L in (2,3):
        width=2*L+1
        edges=[]
        for j in range(width):
            for x in range(-L,L+1):
                if x<L: edges.append(((j,x),(j,x+1)))
                if j+1<width: edges.append(((j,x),(j+1,x)))
        assert len(edges)==2*width*(width-1)
        states=[(h,b)for h in range(L) for b in BITS if not b or h>=2]
        total=events=holes=leaps=0
        for prof in product(states,repeat=width):
            occ={(j,x)for j,(h,m) in enumerate(prof)for x in range(-L,h+1)if not m or x!=h-1}
            expected=Counter()
            for u,v in edges:
                if (u in occ)==(v in occ):continue
                (source,y),(dest,x)=(u,v) if u in occ else (v,u)
                h,m=prof[dest]
                new_h=max(h,x)
                bit=int(new_h-1!=x and (dest,new_h-1) not in occ)
                expected[dest,source,x,(new_h,bit)]+=1
                holes+=int(x<h)
                leaps+=int(x>=h+2)
            assert Counter(sources(prof))==expected
            total+=1
            events+=expected.total()
        counts[L]=dict(profiles=total,arrows=events,into_holes=holes,long_jumps=leaps)
    return counts

def profile_signal(prof):
    f=e
    for row in reversed(prof):
        f=k_map(p_map(f),row)
    return f
def F(prof):
    f=profile_signal(prof)
    length=len(prof)
    assert length>0
    L=min(0,prof[0][0]-3)
    H=max(0,max(h+6+9*j for j,(h,m)in enumerate(prof)))
    assert f(L-1)==(0,0) and f(H)==(D2**length,0)
    beta=sum(W['CROSS'])
    val=0
    for t in range(L,H+1):
        sx,sy=f(t)
        jump=sx-f(t-1)[0]
        assert jump>=abs(sy)
        val+=D*(int(t>=0)*D2**length-sx)-beta*sy
    return val
def flat(maxwidth):
    prev=0
    for w in range(1,maxwidth+1):
        prof=((0,0),)*w
        g=profile_signal(prof)
        moment=sum((t-15)**2*(g(t)[0]-g(t-1)[0]) for t in range(16,7+9*(w-1)))
        assert moment<=D2*prev+SN*D**(2*w-1)
        assert max(0,F(prof)-16*D**(2*w+1))**2<=w*SN*D**(4*w+1)
        prev=moment
    return maxwidth
def process_identity(peak):
    # Heterogeneous profiles, repeated heights, both edges and a singleton.
    tests=[((0,0),),((2,1),),((1,0),(2,1)),((2,1),(2,0)),((2,1),(2,1)),
           ((0,0),(3,1),(1,0)),((2,1),(0,0),(2,1)),((2,0),(3,1),(3,0)),
           ((1,0),(28,1),(1,0)),((29,1),(1,0),(29,0)),((0,0),(2,0),(2,1),(0,0)),
           ((7,1),(9,1),(9,0),(7,1)),((0,0),(0,0),(0,0),(0,0),(0,0))]
    t=Counter()
    edges=[face((0,m))for m in BITS]
    mats=lru_cache(maxsize=6)(pair)
    for prof in tests:
        w=len(prof)
        pot=F(prof)
        assert pot==F(prof[::-1])
        if w>1:
            assert pot>=D2*max(F(prof[1:]),F(prof[:-1]))
        assert pot>=(max(h for h,b in prof)-4)*D**(2*w+1)
        drift=0
        flux=0
        for i,(h,m)in enumerate(prof):
            left=profile_signal(prof[:i][::-1])
            right=profile_signal(prof[i+1:])
            p=p_map(left); q=p_map(right)
            jumps=Counter(new for dest,src,x,new in sources(prof) if dest==i)
            for new,mult in jumps.items():
                other=prof[:i]+(new,)+prof[i+1:]
                change=F(other)-pot
                assert change==k_difference(p,q,(h,m),new)
                drift+=mult*change
                t['distinct_row_changes']+=1
                t['arrows']+=mult
            for side in ([left]if i+1==w else [])+([right]if i==0 else []):
                flux+=sum(z*side(h+cell//2)[cell%2]for cell,z in edges[m].items())
                t['ends']+=1
            if i+1<w:
                u,n=prof[i+1]
                b=profile_signal(prof[i+2:])
                a=left
                gap=abs(u-h)
                if (h,m)>(u,n):
                    a,b=b,a
                    m,n=n,m
                flux+=multiply(mats(min(27,gap),m,n),a,b,max(h,u))
                t['interior_contacts']+=1
        # F and each increment have denominator D^(2w+1).
        assert flux==4*D*(drift-VN*D**(2*w))
        assert flux*D6<=(w+1)*peak*D**(2*w+2)
        t['profiles']+=1
    assert t['ends']==2*len(tests)
    return dict(t)

def mutations(report):
    peak=report['contacts']['peak']
    testpoints=[(0,1,1),(4,1,1),(2,1,0)]
    out={}
    for mut in ('one_hole_arrow','flip_N','flip_Y','flip_Z'):
        records=[]
        for d,m,n in testpoints:
            trial=pair(d,m,n,mut)
            stats=statistics(contact_values(trial))
            base=next(r for r in report['blocks'] if (r['d'],r['m'],r['n'])==(d,m,n))
            assert stats['sha256']!=base['sha256']
            x,a,y,b=stats['first_maximum']
            mismatch=stats['maximum']!=raw_contact(d,m,n,(x,a,y,b))
            assert stats['maximum']>peak and mismatch
            records.append({'pair':[d,m,n],'thresholds':[x,a,y,b],'exceeds_nominal_peak':stats['maximum']>peak,
                            'direct_mismatch_at_mutant_max':mismatch,'value_digest_changed':stats['sha256']!=base['sha256']})
        out[mut]=records
    # A horizontal multiplicity error must be caught even if all tested signs survive.
    bad=pair(0,1,1,'one_hole_arrow')
    hit=next(point for point,new in contact_values(bad) if point[0]<=3 and point[2]<=3 and
             new!=raw_contact(0,1,1,point))
    out['hole_direct_error_witness']=list(hit)
    exact=Q(report['bound']['rational']['lower'])
    assert EXPECTED<exact<EXPECTED+Q(1,10**12)
    assert (32*10**9-20)**2<(6*10**20+1)*Q(SN,D)
    out['plus_one_in_last_digit_fails']=True
    out['B_32_billion_fails']=True
    return out

def main():
    raw=(HERE/'verify.json').read_bytes()
    report=json.loads(raw)
    assert report['inputs']==PINS
    val={'verified_report_sha256':sha256(raw).hexdigest(),
         'profile':process_identity(report['contacts']['peak']),
         'flat_widths':flat(10),'boards':finite_boards(),
         'tails':outside(),'mutations':mutations(report),'pointwise':raw_checks(report)}
    print(json.dumps(val,indent=2,sort_keys=True))

if __name__=='__main__':
    main()
