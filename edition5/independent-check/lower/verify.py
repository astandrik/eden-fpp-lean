"""Exhaustive signed contact sweep and final exact lower inequality for candidate 12926."""
from decimal import Decimal, localcontext
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json
import sys
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
sys.path.insert(0,str(Path(__file__).resolve().parent))
from witness import D,D2,D6,LEVELS,BITS,SIGNS,DEPTHS,VN,SN,PINS,EXPECTED,cone,face,pair,support,transpose

def contact_values(M):
    # Descending cumulative scalar/scalar, scalar/mark and mark/scalar sums.
    lo,hi=support(M)
    assert lo>=-57 and hi<=32
    top={}
    for x in reversed(LEVELS):
        for i,z in M.get(2*x,{}).items():
            top[i]=top.get(i,0)+z
        marked=M.get(2*x+1,{})
        ss=ms=0
        for y in reversed(LEVELS):
            ss+=top.get(2*y,0)
            ms+=marked.get(2*y,0)
            sm=top.get(2*y+1,0)
            mm=marked.get(2*y+1,0)
            yield (x,-1,y,-1), ss-ms-sm+mm
            yield (x,-1,y,+1), ss-ms+sm-mm
            yield (x,+1,y,-1), ss+ms-sm-mm
            yield (x,+1,y,+1), ss+ms+sm+mm

def end_values(m):
    E=face((0,m))
    assert all(-57<=i//2<=32 for i in E)
    suffix=0
    for x in reversed(LEVELS):
        suffix+=E.get(2*x,0)
        for s in SIGNS:
            yield (x,s), D2*(suffix+s*E.get(2*x+1,0))

def statistics(items):
    top=bottom=None
    count=zeros=pos=nmax=0
    enc=sha256()
    for key,v in items:
        count+=1
        enc.update(v.to_bytes(96,'big',signed=True))
        zeros+=int(v==0)
        pos+=int(v>0)
        if top is None or v>top:
            top=v; arg=key; nmax=1
        elif v==top:
            nmax+=1
        if bottom is None or v<bottom: bottom=v
    return dict(count=count,positive=pos,zero=zeros,negative=count-pos-zeros,
                maximum=top,minimum=bottom,first_maximum=arg,multiplicity=nmax,
                sha256=enc.hexdigest())
def dec(q,precision=35):
    with localcontext() as ctx:
        ctx.prec=precision
        return str(Decimal(q.numerator)/Decimal(q.denominator))

def bound(peak):
    L=3*10**20
    width=2*L+1
    B=33*10**9
    tilt=Q(9,10**10)
    eta=Q(peak,D6)
    v=Q(VN,D); variance=Q(SN,D)
    r=v+Q(width+1,4)*eta
    assert 0<tilt<2 and 20<=B<L and r>0
    square_margin=(B-20)**2-width*variance
    assert square_margin>=0
    assert Q(65,24)>Q(27,10) and 27**50>8*L*10**50
    assert 0<=eta<Q(746,10**32)
    prefactor=(1-tilt/2)*(1-Q(B,L))
    defect=Q(50,L)/tilt
    exact=prefactor/r-defect
    assert exact>EXPECTED
    # Cross multiplication after clearing all powers of D, L and the tilt.
    num=(2*10**10-9)*(L-B)*4*D6*9-50*10**10*2*10**10*(4*VN*D**5+(width+1)*peak)
    den=2*10**10*L*(4*VN*D**5+(width+1)*peak)*9
    assert num>0 and den>0 and Q(num,den)==exact
    assert num*10**12>den*400137598881
    limit=(prefactor/(EXPECTED+defect)-v)*4/(width+1)
    assert eta<limit and prefactor/(v+(width+1)*limit/4)-defect==EXPECTED
    values={'variance':variance,'beta_flat_square_margin':square_margin,
            'v':v,'eta':eta,'critical_eta_for_same_tilt':limit,
            'r':r,'tilt':tilt,'lower':exact,'claimed':EXPECTED,
            'slack':exact-EXPECTED}
    return {'L':L,'W':width,'B':B,
            'floor_lower_times_1e12':exact.numerator*10**12//exact.denominator,
            'rational':{k:str(v)for k,v in values.items()},
            'display_only':{k:dec(v) for k,v in values.items()}}

def audit():
    cones=cone()
    ends={str(m):statistics(end_values(m))for m in BITS}
    assert all(r['count']==184 and r['maximum']==0 for r in ends.values())
    cases=[]
    chain=sha256()
    for d,m,n in DEPTHS:
        M=pair(d,m,n)
        if d==0 and m==n: assert transpose(M)==M
        rec=statistics(contact_values(M))
        assert rec['count']==184**2
        chain.update(bytes((d,m,n))+bytes.fromhex(rec['sha256']))
        cases.append({'d':d,'m':m,'n':n,'support':support(M),'nnz':sum(map(len,M.values())),**rec})
    total={k:sum(v[k] for v in cases)for k in ('count','positive','zero','negative')}
    assert len(cases)==111 and total['count']==3758016
    top=max(cases,key=lambda a:a['maximum'])
    peak=max(0,top['maximum'],*(r['maximum']for r in ends.values()))
    assert peak==top['maximum']>0
    total.update({'peak':peak,'maximizers':sum(r['multiplicity']for r in cases if r['maximum']==peak),
                  'pair_at_peak':[top[k]for k in ('d','m','n')],'atoms_at_peak':top['first_maximum'],
                  'sha256_ordered_blocks':chain.hexdigest()})
    return {'inputs':PINS,'cone':cones,'exposed':ends,'contacts':total,'bound':bound(peak),'blocks':cases}

if __name__=='__main__':
    print(json.dumps(audit(),sort_keys=True,indent=2))
