"""Independent rational audit of the moment, final constants and tail budgets.
This diagnostic does not replace kernel checking of the transition, transfer or
interval witnesses, the comparison inequalities or the probability model.
"""
from fractions import Fraction as F
from pathlib import Path as P
import json,sys,re,hashlib
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
def lowerlog(x,n=3):
    assert x>=0 and n>0
    q=x/(2+x)
    return sum(2*q**(2*j+1)/(2*j+1)for j in range(n))
def upperlog(x,n=12):
    q=x/(2+x)
    return lowerlog(x,n)+2*q**(2*n+1)/((2*n+1)*(1-q*q))
def calc(p):
    raw=p.read_bytes()
    s=raw.decode()
    rows=re.findall(r'def ((?:free|center|blank)01(?:_\d+)?) : Row01 :=\s+\[(.*?)\]',s,re.S)
    tags={'blank01',*(f'center01_{i:02}'for i in range(96)),*(f'free01_{i}'for i in range(4))}
    assert {n for n,_ in rows}==tags and len(rows)==101
    den=2*10**52
    drift={}
    for name,body in rows:
        pts=[tuple(map(int,t)) for t in re.findall(r'\((\d+), (-?\d+), (\d+)\)',body)]
        assert len(pts)==body.count('(') and all(0<=c<4 for _,_,c in pts)
        assert sum(v for v,_,_ in pts)==den
        mean=sum(v*z for v,z,_ in pts)
        if name.startswith('free'):
            assert mean==0
            gain=sum(v*z*z for v,z,_ in pts)
            assert min(z for _,z,_ in pts)>=-9
            assert gain==sum(v*(max(13+z-4,0)**2-9**2)for v,z,_ in pts)
        else:
            x=-2 if name=='blank01' else int(name.split('_')[1])//4-11
            assert max(x,-2)*den<=mean
            gain=sum(v*max(z-4,0)**2 for v,z,_ in pts)-den*max(x-4,0)**2
        drift[name]=F(gain,den)
    peak=max(drift,key=drift.get)
    assert peak=='free01_3' and drift[peak]==F('1.797267253975216958297')<F(9,5)
    assert max(drift[n]for n in tags if n.startswith('center'))<=F('1.797267')<drift[peak]
    l2=F('0.6931471808')
    assert upperlog(F(1))<l2<F(693147181,10**9)
    n=2**33; L=n//2; B=124352; k=5950
    assert (B-6)**2*5>=9*(n+1) and 8*L==2**35
    assert (B-7)**2*5<9*(n+1)
    s=F(1,k)
    assert s-s*s/2<=lowerlog(s)
    eta=F(1,10**13)
    speed=F(2498388,10**6)
    assert F(31229839552527077053319957,12500000000000000000000000)<=speed
    paid=speed+(n+2)*eta/4
    raw_lower=(1-s/2)*(n-B)/(n*paid)-35*F(693147181,10**9)/(s*L)
    assert raw_lower==F(40880627258365486734100496107861,102163090696064563111002112000000)
    lo=F(400150651079,10**12)
    hi=F(10**27,2439267478112032667356825409)
    assert F(2,5)<lo<raw_lower<lo+F(1,10**12)
    assert raw_lower<hi<F('0.409959141001622')<F(41,100)
    # Expected time at n = 1,000,000.
    a=F(122,10000); p=F(12126179797,10**12)
    shell=F(15201805,10**6)
    assert lowerlog(a)>=p and 22*l2-lowerlog(F(2**22,4000000)-1)<=shell
    mlo=lo*10**6;mhi=F(414962108,1000)
    assert 2*(hi*a*500000+shell)/p<mhi
    # For a positive tilt use exp(u) <= 2^(-m) when u <= -m*log(2).
    budgets=[]
    for threshold,tilt,lb,m in ((395000,1304,129557,48),(389600,2708,267198,204)):
        t=F(tilt,100000);l=F(lb,10000000)
        assert lowerlog(t)>=l
        margin=mlo*l-threshold*t-m*l2
        assert margin>0
        if threshold==389600:assert F(40014,10**5)*10**6*l<threshold*t+m*l2
        budgets.append(margin)
    # For a negative tilt double 1-t before applying the positive series.
    fast1=F(8000000,2**48); fast2=F(8000000,2**204)
    a=F(724,100000); l=F(-72663364,10**10)
    assert lowerlog(1-2*a,8)-l2<l<=lowerlog(1-2*a,9)-l2
    late1=F(1564,10**8);q=late1*2**16-1
    assert -(a*418000+l*mhi)<F(-110657,10000)<=lowerlog(q)-16*l2
    a=F(2419,100000);l=F(-24488,10**6)
    assert lowerlog(1-2*a,5)-l2<l<=lowerlog(1-2*a,6)-l2<=lowerlog(1-2*a,8)-l2
    margin=a*425250+l*mhi-180*l2
    assert margin>0
    budgets.append(margin)
    late2=F(1,2**180)
    assert 1-fast1-late1==F(214745000032058903,214748364800000000)>F(99998433,10**8)
    assert fast2+late2==F(48393,2**195)<F(1,10**54)
    return dict(states=len(tags),data_sha256=hashlib.sha256(raw).hexdigest(),peak=peak,drift=str(drift[peak]),
        B=B,N=n,s=str(s),eta=str(eta),numerical_lower=str(raw_lower),certified_lower=str(lo),upper=str(hi),
        mean=[str(mlo),str(mhi)],narrow=[395000,418000,str(1-fast1-late1)],
        wide=[389600,425250,str(1-fast2-late2)],margins=[str(q)for q in budgets])
if __name__=='__main__':
    root=P(__file__).resolve().parent
    report=calc(root/'src'/'G01Data.lean')
    assert report==json.loads((root/'scalars.json').read_bytes())
    print('PASS',json.dumps(report,ensure_ascii=False))
