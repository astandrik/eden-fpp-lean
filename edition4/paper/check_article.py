"""Check exact numerical statements at the boundary of the two certificates.
The Lean checks and the full contact calculations have separate entry points.
"""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import json,sys,ast,re
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit('Use python3.12 -IB check_article.py')
D=Path(__file__).resolve().parent
sys.path.insert(0,str(D))
import scalars40
def digest(f):return sha256(f.read_bytes()).hexdigest()
def statement_checks(source):
    """Check local TeX clauses alongside arithmetic and the separate Lean type audit."""
    text=' '.join(source.split())
    def once(fragment,where=text):
        expected=' '.join(fragment.split())
        assert where.count(expected)==1,('statement_checks',expected)
    def between(first,last):
        once(first);once(last)
        body=text.split(first,1)[1]
        assert last in body,('statement_checks',first)
        return body.split(last,1)[0]
    for key,value in [('loend',r'\frac{400150651079}{10^{12}}'),
                      ('hiend',r'\frac{10^{27}}{2439267478112032667356825409}')]:
        once(r'\newcommand{\%s}{%s}'%(key,value))
        assert len(re.findall(r'\\(?:newcommand|renewcommand|providecommand|def)\s*(?:\{\s*)?\\'+key+r'\b',text))==1,'statement_checks: macro'
    abstract=between(r'\textbf{Abstract.}',r'\hdr{1}{Results}')
    once(r'We prove \(0.40<\mu<0.41\)',abstract)
    once(r"""The two arguments yield a Lean proof of
        \(0.400150651079<\mu<0.409959141001622\).
        A finer external integer certificate gives \(0.400234239066<\mu\).""",abstract)
    base=between(r'\hdr{1}{Results}',r'\head{Theorem 1}')
    once(r"""Assign independent rate-one exponential weights to the undirected nearest-neighbor
        bonds of \(\Z^2\).""",base)
    once(r"""T_n=T(0,(n,0)),\qquad L_n=\inf_{j\in\Z}T(0,(n,j)),\qquad
        \mu=\mu(e_1)=\inf_{n\ge1}\frac{\E T_n}{n}.""",base)
    one=between(r'\head{Theorem 1}',r'\head{Theorem 2}')
    once(r'\boxed{\displaystyle \frac25<\loend<\mu\le\hiend<\frac{41}{100}.}',one)
    once(r'\(2.439267478112032667356825409\le1/\mu<10^{12}/400150651079\)',one)
    once(r"""\head{Theorem 2}
        At \(n=10^6\), on the same field of edge weights,
        \[
        \begin{aligned}
         400150.651079 &< \E T_n < 414962.108,\\
         \Pr(395000\le L_n&\le T_n\le418000)\ge 0.99998433,\\
         \Pr(389600\le L_n&\le T_n\le425250)\ge 1-10^{-54}.
        \end{aligned}
        \]""")
    prop=between(r'\hdr{8.2}{A stronger bound by external integer verification}',r'\hdr{9}{A budget for retained sites}')
    once(r'\boxed{\displaystyle 400234239066/10^{12}<\mu .}',prop)
    once(r'Its numerical checks are external to Lean.',prop)
    once(r"""[-61-\lambda_d,71],\qquad [-61,71-\min(d,9)],\qquad
         \lambda_d=\begin{cases}d&0\le d\le14,\\9&15\le d\le16.\end{cases}""",prop)
    once(r'\sum_{d=0}^{16}(156+\lambda_d)(156-\min(d,9))=415\,065',prop)
    once(r'415\,065+2\cdot135\,876=686\,817',prop)
    once(r'\eta=576/2^{59}',prop)
    once(r'v+(N+2)\eta/4<2.498436126<r=249843613/10^8.',prop)
    once(r"""=\frac{1259949201712155757}{3148029523800000000}
       >\frac{400234239066}{10^{12}}.""",prop)
    once(r"""\head{Theorem 3}
        For integers \(r\ge0\) and \(L\ge16(r+1)4^r\), a finite rational computation
        gives \(U_L\) exactly and
        \[
          U_L-2^{-r}\le\mu\le U_L. \tag{17}
        \]""")

def prove():
    s=(D/'eden-fpp-v4.tex').read_text()
    statement_checks(s)
    v=scalars40.calc(D/'src/G01Data.lean')
    assert v==json.loads((D/'scalars.json').read_bytes())
    lo=F(v['certified_lower']);hi=F(v['upper'])
    assert F(2,5)<lo<hi<F('0.409959141001622')<F(41,100)
    assert 1/hi==F('2.439267478112032667356825409') and hi-lo<F('0.009809')
    assert len(re.findall(r'^\\hdr\{',s,re.M))==26
    assert re.findall(r'\\tag\{(\d+)\}',s)==[str(k)for k in range(1,18)]
    assert re.findall(r'\\bib\{(\d+)\}',s)==[str(k)for k in range(1,14)]
    for item in ['400150651079','400234239066','2439267478112032667356825409','400150.651079',
       '414962.108','0.99998433','395000','418000','389600','425250',r'1-10^{-54}',
       r'2\,869\,209',r'153\,320',r'686\,817',r'\pr{1014}',r'\pr{897}',r'\pr{1077}',r'\#11505']:
        assert item in s,item
    assert digest(D/'external/run.py')=='d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2'
    [data]=[ast.literal_eval(v.value) for v in ast.parse((D/'external/run.py').read_bytes()).body
        if isinstance(v,ast.Assign)and any(isinstance(q,ast.Name)and q.id=='WITNESS'for q in v.targets)]
    den=data['D']
    assert len(data['P'])==19
    for edge in (data['P'][0],data['P'][-1]):
        assert edge[0][0]>0 and edge==[[edge[0][0],0,0],[0,0,0],[0,0,0]]
    assert sha256((json.dumps(data,indent=1)+'\n').encode('utf-8')).hexdigest()=='c391a37e80b6ad52909135ede7e97ba87c680ff9011484c615719ec8bd5f7c7c'
    for M,N in [(data['K'],6)]:
        for row in M+list(zip(*M)):assert sum(map(abs,row))<=N*den
    for i in range(3):
        assert sum(abs(z)for m in data['P']for z in m[i])<=2*den
        assert sum(abs(row[i])for m in data['P']for row in m)<=2*den
    assert 2*sum(map(abs,data['c']))<=5*den
    for name,cap in [('Y',3),('Z',1)]:
        vals=data[name]
        for t in {x for i,j,z in vals for x in [i,j]}:
            assert sum(abs(z)for i,j,z in vals if i==t or j==t)<=cap*den
    assert 2*12+4*3+2*5*6==96 and 4*96+4==388 and 16*12==192
    assert 12*(2*388+16*192)==46176 and 16*den**6*150*4*46176<2**560
    H=16*den**6
    assert H+2*(2**61*2**560+H*2**59)<2**639
    speed=F(sum(k*x for k,x in enumerate(data['c'],1)),den)
    sigma=F(sum(k*k*b[0][0]for k,b in enumerate(data['P'],-9)),den)
    assert speed==F(31229839552527077053319957,12500000000000000000000000)
    assert sigma==F('1.697767733890970557327')<=F('1.698')
    n=2**33; k=5950; a=185370
    assert (a-6)**2>=4*(n+1)
    assert 5*(124352-6)**2-9*(n+1)==227243
    b=(1-F(1,2*k))*F(n-a,n)/(F('2.498388')+F(n+2,4*10**13))-70*F(693147181,10**9)*k/n
    assert F('0.400147808357')<b<lo
    for u,l,j,x in [(1304,129557,48,395000),(2708,267198,204,389600)]:
        assert b*10**6*F(l,10**7)-F(u,10**5)*x>j*F('0.6931471808')
    n=196000000000;k=27000;t=F(2739,25600);r=F('2.49843613')
    assert (577000-6)**2>=n*sigma
    assert speed+F(n+2,4)*F(576,2**59)<F('2.498436126')<r
    assert F('2.498388')+F(n+2,4)*F(576,2**59)>r
    assert speed+F(n+2,4*10**15)>r
    roots=sum((156+(d if d<15 else 9))*(156-min(d,9)) for d in range(17))
    assert roots==415065 and roots+2*135876==686817
    assert (1+t+t*t/2+t**3/6)**256>4*n and 256*t==F('27.39')
    refined=(1-F(1,2*k))*F(n-577000,n)/r-2*256*t*k/n
    threshold=F('0.400234239066')
    assert refined==F(1259949201712155757,3148029523800000000)>threshold>lo
    assert threshold-lo==F('0.000083587987')
    assert 88**2*156*(156+157+158+159+172)==968867328
    assert 418000-395000==23000 and 425250-389600==35650
    assert sum(3*(133+d)for d in range(17))*399==2869209
    assert sum([28104,29439,30339,31006,34432])==153320
    assert json.loads((D/'external/claim.json').read_bytes())['interval']==['400234239066/1000000000000','503/1000']
    print('PASS formal endpoints',lo,hi)
    print('PASS finer external pricing',refined,'>',threshold)
    print('PASS physical widths, both tail budgets, drift, coefficient sizes and manuscript cross-checks')
if __name__=='__main__':prove()
