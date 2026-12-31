"""Check an exported interval certificate using fractions and the standard library.
Usage: python3.12 -IB -S verify_intervals.py FILE.json
The finite computation uses the two rates and probability estimates of the v7 paper.
This program does not run Lean or validate a rate certificate."""
import json,sys,re
from pathlib import Path
from fractions import Fraction as F
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site):
    raise SystemExit('Use python3.12 -IB -S without -O.')
C=F(6931471808,10**10)
m=F(40169171120966,10**14)
u=F(10**17,244709069338783178)
table=[1000,10000,100000,1000000,10000000,100000000,1594,3127,21440,26858,234452,255240,
       2413028,2509917,24358762,24961368,244341664,249164394]

def parse(text):
    assert type(text)is str and re.fullmatch('[0-9]{1,520}(/[1-9][0-9]{0,519})?',text)
    val=F(text)
    assert str(val)==text
    return val
def integer(text):
    x=parse(text);assert x.denominator==1 and x<=10**35
    return int(x)
def odd(x):
    assert 1<=x<=2
    t=(x-1)/(x+1)
    return 2*sum(t**i/i for i in (1,3,5))
def over(x,k):
    assert 0<k<256 and 2**(k-1)<x<=2**k
    return k*C-odd(F(2**k,x))
def check_row(w,marked):
    assert set(w)=={'n','preselected','lower','upper','k','j','p','t','r','powers','yUpper'}
    assert w['preselected']is marked
    n=integer(w['n']);assert n>0
    v=over(8*n,integer(w['k']))
    if marked:
        assert w['j']is None
        y=24*C
    else:y=over(200000*n*(n+1),integer(w['j']))
    assert parse(w['yUpper'])==y
    a,b,p,t,r=(parse(w[k])for k in ('lower','upper','p','t','r'))
    assert n*u<=p*p and v<=t*t and 2*(v+y)<=n*m*r*r
    M=(p+t)**2+n%2
    assert b>=M+y and (b-M-y)**2>=2*M*y
    i=integer(w['powers']);assert i<256
    if a:
        q=m*n/a/2**i
        assert 1<=q<2 and r+r*r/2<=i*odd(F(2))+odd(q)
    else:assert i==0
    assert 0<=a<=b
    return n,a,b
def bound(v,mark,mode,arg):
    assert set(v)=={'lo','hi','record'} and type(v['record'])is list and len(v['record'])<=2
    a,b=integer(v['lo']),integer(v['hi'])
    assert a<=b
    rows=[check_row(w,mark)for w in v['record']]
    if mode=='distance':
        assert arg.denominator==1 and arg>0
        assert rows==[(int(arg),a,b)]
    elif not arg:assert a==b==0 and rows==[]
    else:
        assert len(rows)==1+int(a>0)
        if a:assert rows[0][0]==a and rows[0][2]<=arg
        assert rows[-1][0]==b+1 and arg<rows[-1][1]
    return a,b,[n for n,x,y in rows]
def verify(report):
    assert set(report)=={'kind','input','m','u','base','small','selected','saved','requiredNewMarks','tableMarks'}
    mode=report['kind'];assert mode in ('time','distance')
    arg=parse(report['input'])
    assert 0<=arg<=10**30 and 10**8%arg.denominator==0
    assert parse(report['m'])==m and parse(report['u'])==u
    a,b,_=bound(report['base'],False,mode,arg)
    c,d,marks=bound(report['small'],True,mode,arg)
    low=max(a,c);high=min(b,d)
    assert low<=high and report['selected']=={'lo':str(low),'hi':str(high)}
    assert integer(report['saved'])==b-a-high+low
    assert report['tableMarks']==table and all(type(i)is int for i in report['tableMarks'])
    assert report['requiredNewMarks']==[str(i) for i in dict.fromkeys(marks)if i not in table]
    assert len(set(marks+table))<=41
    return mode,str(arg),low,high,len(set(marks+table))
def obj(pairs):
    d=dict(pairs);assert len(d)==len(pairs)
    return d
if __name__=='__main__':
    if len(sys.argv)!=2:raise SystemExit(__doc__)
    with Path(sys.argv[1]).open('rb')as f:q=f.read(64001)
    assert len(q)<=64000
    mode,value,low,high,total=verify(json.loads(q,object_pairs_hook=obj))
    print('Accepted rational witness',mode,value,low,high,'using',total,'preselected distances.')

