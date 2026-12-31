"""Independent statement specifications. Expected declarations are elaborated
without importing the numerical certificates or the article. The altered
declarations must fail specifically with their own expected and actual types."""
import re,hashlib,itertools,sys
from fractions import Fraction as F
from pathlib import Path
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
HEADER="""open MeasureTheory Filter IndependentAxis Real EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
set_option maxErrors 200
"""
AX={"propext","Classical.choice","Quot.sound"}
ROWS=((397430,415830,1,5),(391230,423020,1,55),(397200,416200,616,9),(391000,423400,773,61))
def series(elements):
    return " ∧\n      ".join(elements)
def targets():
    low=40169171120966
    rate=244709083731903178
    assert F(40169095996119,10**14)<F(40169170901641,10**14)<F(low,10**14)
    assert F(408648499986,10**12)<F(10**17,rate)<F(408648499987,10**12)<F(10**17,244709030338783178)
    c="EdenAxis.mu"
    lhs=f"({low}:ℝ)/10^14 ≤ "
    rhs=f" ≤ (10^17:ℝ)/{rate}"
    limits=["(∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧ Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c))"]
    for t in ["line","passage"]:
        limits.append(f"(∀ n : ℕ, Integrable (fun w ↦ {t} n w / n) law)")
    for t in ["line","passage"]:
        limits.append(f"Tendsto (fun n : ℕ ↦ ∫ w, |{t} n w / n - c| ∂law) atTop (𝓝 0)")
    approx="Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 {})"
    estimate="∀ r n : ℕ, 16*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ {0} ∧ {0} ≤ (EdenRect.compute n : ℝ)"
    def event(a,b):
        return f"""(∀ δ : ℝ, 0 < δ →
        (∀ n : ℕ, 0 < n → 0 < {a} δ n) ∧
        Tendsto (fun n : ℕ ↦ {a} δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ {b} δ n / n) atTop (𝓝 c) ∧
        1-δ ≤ law.real {{w | ∀ n : ℕ, 0 < n →
          {a} δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ {b} δ n}})"""
    centered="""(∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n)))"""
    joint=[];separate=[]
    for a,b,m,k in ROWS:
        threshold=f"1-{m}/10^{k} ≤ law.real "
        joint.append(threshold+f"{{w | {a} ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ {b}}}")
        for t in ['line','passage']:
            separate.append("("+threshold+f"{{w | {a} ≤ {t} 1000000 w ∧ {t} 1000000 w ≤ {b}}})")
    mean=f"({low}/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100)"
    million=series([mean,*joint[:2]])
    article="∃! c : ℝ, "+series([lhs+"c","c"+rhs,f"{rate}/10^17 ≤ 1/c",f"1/c ≤ 10^14/{low}",*limits,
        approx.format('c'),"("+estimate.format('c')+")",event(f"rectA ({low}/10^14)",f"rectB (10^17/{rate})"),centered,million])
    d={"lower":lhs+c,"upper":c+rhs,"bounds":series([lhs+c,c+rhs]),
       "input_21554":"(40169095996119:ℝ)/10^14 ≤ "+c,
       "input_1329":c+" ≤ (10^17:ℝ)/244709030338783178",
       "input_bounds":"(40169095996119:ℝ)/10^14 < EdenAxis.mu ∧ EdenAxis.mu < (10^17:ℝ)/244709030338783178",
       "strict":"(4016917112:ℝ)/10^10 < EdenAxis.mu ∧ EdenAxis.mu < (408648499987:ℝ)/10^12",
       "million":million,"marginals":series(separate[:4]),"earlier_windows":series(joint[2:]),
       "effective":estimate.format(c),"converges":approx.format(c),"joint_rim":article}
    data={"EdenArticle7."+k:v for k,v in d.items()}
    data["EdenDistance.uniform_theorem"]="∃! c : ℝ, "+series(["0 < c",*limits,event("A","B"),centered])
    return data
def literal(src):
    ts=targets()
    for term,prop in ts.items():
        k=term.split('.')[-1]
        owner={'lower':'LowerV7','input_21554':'LowerV7','upper':'UpperRim7','input_1329':'UpperRim7',
               'effective':'Conclude7','converges':'Conclude7','uniform_theorem':'DistanceTheorem'}.get(k,'ArticleRim7')
        code=(src/(owner+'.lean')).read_text()
        t,=re.findall('(?ms)^theorem '+k+r'\b(.*?) :=',code)
        if k=='effective':
            t=t.strip().replace('(r n : ℕ) (h : 16*(r+1)*4^r ≤ n) :','∀ r n : ℕ, 16*(r+1)*4^r ≤ n →')
        else:
            t=t.strip().removeprefix(':')
        actual=''.join(t.split());expect=''.join(prop.split())
        if actual!=expect:
            ix=next((i for i,(x,y)in enumerate(zip(actual,expect))if x!=y),min(len(actual),len(expect)))
            raise ValueError((k,ix,actual[max(ix-20,0):ix+42],expect[max(ix-20,0):ix+42]))
    return len(ts)
def mutations(t):
    specs=[
    ('lower','40169171120966','40169171120967','increase lower numerator'),
    ('lower','10^14','10^13','lower denominator'),
    ('lower','≤','≥','lower sign'),
    ('upper','244709083731903178','244709083731903179','increase speed'),
    ('upper','10^17','10^16','time scale'),
    ('upper','≤','≥','upper sign'),
    ('bounds','40169171120966','40169170901641','different six-bin endpoint'),
    ('input_21554','40169095996119','40169095996120','input lower'),
    ('input_1329','244709030338783178','244709030338783179','input speed'),
    ('input_bounds','<','≤','strict improvement'),
    ('strict','408648499987','408648499986','inward rounding'),
    ('million','10^8','10^9','rescale mean'),
    ('million','41269196','41269195','stronger mean'),
    ('million','passage 1000000 w','line 1000000 w','inverted target'),
    ('million','397430','397431','move lower window'),
    ('million','415830','415829','move upper window'),
    ('million','10^55','10^56','smaller failure budget'),
    ('million','1000000','1000001','change distance'),
    ('marginals','line 1000000 w','passage 1000000 w','switch marginal'),
    ('earlier_windows','773/10^61','772/10^61','legacy failure budget'),
    ('effective','16*','15*','weaker stopping test'),
    ('effective','4^r','3^r','replace square'),
    ('converges','EdenAxis.mu','(1/EdenAxis.mu)','inverse time'),
    ('joint_rim','∃! c','∃ c','remove uniqueness'),
    ('joint_rim','244709083731903178/10^17','244709083731903177/10^17','different inverse rate'),
    ('joint_rim','1/c ≤','c ≤','wrong reciprocal'),
    ('joint_rim','line n w / n','passage n w / n','limit for point twice'),
    ('joint_rim','passage n w / n - c','passage n w / n + c','opposite centering'),
    ('joint_rim','0 < δ','0 ≤ δ','zero error probability'),
    ('joint_rim','0 < n','0 ≤ n','include distance zero'),
    ('joint_rim','1-δ','1-δ/2','joint probability'),
    ('joint_rim','line n w ≤ passage n w','passage n w ≤ line n w','reverse inclusion'),
    ('joint_rim','c*n + C','c*n - C','upper fluctuation sign'),
    ('joint_rim','√(n*log (8*n))','√(n*log (7*n))','change logarithm'),
    ('joint_rim','40169171120966/10^14) δ n','40169095996119/10^14) δ n','unimproved threshold'),
    ('uniform_theorem','A δ n ≤ line','A δ n ≤ passage','point only'),
    ('uniform_theorem','passage n w ≤ B','line n w ≤ B','line only')]
    for name,before,after,label in specs:
        term=('EdenDistance.'if name=='uniform_theorem'else'EdenArticle7.')+name
        assert before in t[term],(name,label)
        yield term,t[term].replace(before,after,1),label
    k='EdenArticle7.lower'
    yield k,'True → '+t[k],'extra assumption'
    yield k,'(∀ _ : Fin 65, True) → '+t[k],'hidden input bundle'
    yield k,'('+'True → '*65+t[k]+')','many hidden inputs'
    k='EdenArticle7.upper'
    yield k,t[k]+' ∧ True','unrequested qualification'
def norm(x):return hashlib.sha256(' '.join(x.split()).encode()).hexdigest()
def expand():
    ts=targets();cases=list(mutations(ts))
    content={'Expected7':'import DistanceTheorem\n'+HEADER,'Assert7':'import ArticleRim7\n'+HEADER+'namespace V7Audit\n',
             'Altered7':'import ArticleRim7\n'+HEADER,'Fixture7':'import DistanceTheorem\n'+HEADER}
    for n,(k,p)in enumerate(ts.items()):
        content['Expected7']+='#check ('+p+')\n'
        content['Assert7']+=f'theorem typed{n} :\n    {p} :=\n  {k}\n'
    content['Assert7']+='end V7Audit\n'
    for n,k in enumerate(ts):
        content['Assert7']+=f'#check {k}\n#print axioms {k}\n#print axioms V7Audit.typed{n}\n'
    bad={};control={}
    for n,(k,p,label)in enumerate(cases):
        content['Expected7']+='#check ('+p+')\n'
        for page,vars,symbol,pos in [('Altered7','',k,bad),('Fixture7',f' (hypothesis : {ts[k]})','hypothesis',control)]:
            content[page]+=f'example{vars} :\n    {p} :=\n'
            pos[content[page].count('\n')+1]=(n,k,symbol,label)
            content[page]+='  '+symbol+'\n'
    return content,bad,control
def reference(text):
    ts=targets();cases=list(mutations(ts))
    vals=[norm(v)for v in re.split(r' : Prop\n',text) if v.strip()]
    assert len(vals)==len(ts)+len(cases)==len(set(vals)),(len(vals),len(ts),len(cases),len(set(vals)))
    return dict(roots=dict(zip(ts,vals[:len(ts)],strict=True)),mutations=vals[len(ts):])
def validate(text,rc,positions,pins,file='Altered7'):
    assert type(rc)is int and rc==1
    assert not re.search(r'(?i)\bpanic\b|sorryAx|unsafe|warning:|timeout|exceeded|stack overflow|backtrace|unknown (?:identifier|module|constant)|uncaught exception|failed to synthesize|fatal error|invalid (?:header|field)|signal [0-9]',text)
    prefix=file+'.lean:'
    rows=text.split(prefix)
    assert not rows[0].strip() and len(rows)==1+len(positions),(len(positions),len(rows))
    out=[]
    for (k,(i,term,symbol,label)),piece in zip(positions.items(),rows[1:],strict=True):
        left,new=piece.split('but is expected to have type')
        msg,actual=left.split('has type')
        # The diagnostic printer shortens the name under open EdenDistance.
        shown = 'uniform_theorem' if symbol == 'EdenDistance.uniform_theorem' else symbol
        assert msg.rstrip()==f"{k}:2: error: Type mismatch\n  {shown}",(label,msg[:140])
        assert norm(actual)==pins['roots'][term] and norm(new)==pins['mutations'][i],(label,norm(actual),norm(new))
        out.append(label)
    assert len(set(out))==len(out)
    return out
def corruptions(text,positions,pins,file='Altered7'):
    prefix=file+'.lean:'
    def reject(t,code=1):
        try:validate(t,code,positions,pins,file)
        except (ValueError,AssertionError,IndexError,KeyError):return
        raise ValueError("A corrupt diagnostic was accepted")
    reject(text,0)
    for t in ('',text+'PANIC\n',text[:len(text)//2],text.replace('Type mismatch','parse error',1),
              text.replace(':2: error',':3: error',1),text.replace('has type','has type Broken',1),
              text.replace('Type mismatch','unknown constant',1)):
        reject(t)
    chunks=[v.split('but is expected to have type') for v in text.split(prefix)[1:]]
    count=0
    for i,j in itertools.combinations(range(len(chunks)),2):
        chunks[i][1],chunks[j][1]=chunks[j][1],chunks[i][1]
        reject(''.join(prefix+'but is expected to have type'.join(x) for x in chunks))
        chunks[i][1],chunks[j][1]=chunks[j][1],chunks[i][1]
        count+=1
    return dict(basic=8,swaps=count)
def asserted(text,ref):
    lines=text.splitlines();i=0;result={}
    for n,term in enumerate(targets()):
        start=i
        while i<len(lines) and not lines[i].startswith("'"):i+=1
        assert i>start and i+1<len(lines),term
        for p,key in enumerate((term,f"V7Audit.typed{n}")):
            v=re.fullmatch("'([^']+)' depends on axioms: \\[([^\\]]*)\\]",lines[i+p])
            assert v and v[1]==key and set(v[2].split(', '))==AX,(term,lines[i+p][:116])
        printed=' '.join(' '.join(lines[start:i]).split());i+=2
        if term=='EdenArticle7.effective':
            lead=term+' (r n : ℕ) (h : 16 * (r + 1) * 4 ^ r ≤ n) : '
            assert printed.startswith(lead),printed[:155]
            body='∀ (r n : ℕ), 16 * (r + 1) * 4 ^ r ≤ n → '+printed[len(lead):]
        else:
            lead=term+' : '
            assert printed.startswith(lead),printed[:155]
            body=printed[len(lead):]
        assert norm(body)==ref['roots'][term],(term,body[:140])
        result[term]=norm(body)
    assert len(lines)==i and result==ref['roots']
    return result
if __name__=='__main__':
    assert len(sys.argv)==3
    source=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir()
    code,bad,fixture=expand()
    print('exact signatures',literal(source),'mutations',len(bad))
    for k,t in code.items():(out/(k+'.lean')).write_text(t)

