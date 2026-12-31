"""Independent integer witness checks. Requires only the generated JSON and Python stdlib."""
from fractions import Fraction as R
from pathlib import Path
import json,re,sys,copy
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
root=Path(__file__).resolve().parent
m=R(40169171120966,10**14)
u=R(10**17,244709069338783178)
C=R(6931471808,10**10)
z=24*C
def odd(y):
    q=y/(2+y)
    return 2*sum(q**i/i for i in (1,3,5))
def verify(w):
    n,k=w['n'],w['k']
    a,b,p,t,r=map(R,(w['a'],w['b'],w['p'],w['t'],w['r']))
    assert type(k)is int and type(n)is int and 0<k<100 and n>0 and w['powers']==0
    assert 2**(k-1)<8*n<=2**k and 0<=min(t,r,p)
    v=C*k-odd(R(2**k,8*n)-1)
    assert p*p>=n*u and t*t>=v and n*m*r*r>=2*(v+z)
    assert 0<a<=n*m and r+r*r/2<=odd(n*m/a-1)
    M=(p+t)**2+int(n%2)
    assert M+z<=b, 'upper sign'
    assert 2*M*z<=(b-M-z)**2, 'upper square'
def data_check(data):
    assert {k:R(q)for k,q in data['constants'].items()}==dict(m=m,u=u,z=z,log2_ceiling=C)
    assert R(1,2*10**5)+R(167,2**25)<R(1,10**5)<R(1,2*10**5)+R(171,2**25)
    expected=[10**i for i in range(3,9)]
    assert [w['n'] for w in data['distances']]==[t['time']for t in data['fronts']]==expected
    for f in data['fronts']:
        left,right=f['reached'],f['excluded']
        assert f['minimum']==left['n']<=f['maximum']==right['n']-1
        assert R(left['b'])<=f['time']<R(right['a']), 'strict exclusion'
    rows=data['distances']+[x[s]for x in data['fronts']for s in ('reached','excluded')]
    assert len(rows)==len(set(data['marks']))==18 and [w['n']for w in rows]==data['marks'] and data['unused']==23
    for w in rows: verify(w)
    return rows
def compare(data):
    old=(root/'comparison.txt').read_text()
    out={}
    for k,mode in [('Within','distances'),('Located','fronts')]:
        before=[list(map(int,q))for q in re.findall(r'^  '+k+r' (\d+) (\d+) (\d+) w',old,re.M)]
        assert len(before)==6
        records=[]
        for (n,x,y),f in zip(before,data[mode],strict=True):
            t,a,b=(f['n'],f['a'],f['b'])if k=='Within'else(f['time'],f['minimum'],f['maximum'])
            assert t==n and x<a<b<y
            records.append(dict(index=n,previous=[x,y],current=[a,b],left_gain=a-x,right_gain=y-b,
                                width_reduction=y-x-(b-a),width_fraction_saved=str(R(y-x-b+a,y-x))))
        out[mode]=records
    return out
def negatives(data):
    count=0
    for i in range(6):
        for kind in ('a','b','k','p','r','t','sign','strict','right_index','left_index','mark'):
            q=copy.deepcopy(data);direct=q['distances'][i];inverse=q['fronts'][i]
            if kind=='a':direct['a']+=1
            if kind=='b':direct['b']-=1
            if kind=='k':direct['k']-=1
            if kind in ('p','r','t'):direct[kind]=str(R(direct[kind])-R(1,10**12))
            if kind=='sign':
                M=(R(direct['p'])+R(direct['t']))**2+direct['n']%2
                direct['b']=0
                assert 2*M*z <= (M+z)**2
            if kind=='strict':inverse['excluded']['a']=inverse['time']
            if kind=='right_index':inverse['maximum']+=1
            if kind=='left_index':inverse['minimum']+=1
            if kind=='mark':q['marks'][i]=q['marks'][-1]
            try:data_check(q)
            except AssertionError as issue:
                if kind=='sign':assert str(issue)=='upper sign'
                if kind=='strict':assert str(issue)=='strict exclusion'
                count+=1
            else:raise ValueError((i,kind))
    return count
if __name__=='__main__':
    q=json.loads((root/'witnesses.json').read_bytes())
    result=dict(accepted=len(data_check(q)),rejected=negatives(q))
    if '--compare' in sys.argv:result.update(compare(q))
    print(json.dumps(result,indent=2))
