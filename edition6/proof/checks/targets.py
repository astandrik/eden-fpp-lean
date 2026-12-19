"""Independent source-level targets. No statement is read from ArticleV6 or its proof modules."""
import hashlib
import itertools
import re
from fractions import Fraction

HEADER="""open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 36000
set_option maxErrors 300
"""
# A power of ten below is the original denominator. No cancellation changes its scale.
ROWS=(
    (397200,416200,1,5,8343,10460,31,14819,18),
    (391000,423400,1,55,21063,14005,198,12890,185),
    (395000,418000,136,15,12913,12561,74,11873,43),
    (389600,425250,39,74,23819,18542,256,12669,256),
)
def join(x):
    return " ∧\n    ".join(x)
def specs():
    base="(401430268786:ℝ)/10^12 ≤ "
    upper=" ≤ (10^17:ℝ)/244506386786418781"
    mu="EdenAxis.mu"
    p="passage 1000000 w"
    l="line 1000000 w"
    limit=["(∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c))",
       "(∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law)",
       "Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0)"]
    speed=["(244506386786418781:ℝ)/10^17 ≤ 1/c","1/c ≤ (10^12:ℝ)/401430268786"]
    mean="(401430268786/10^6 ≤ (∫ w, "+p+" ∂law) ∧ (∫ w, "+p+" ∂law) < 41303255/100)"
    windows=[];separate=[];tails=[]
    for a,b,num,mult,span,q,e,r,k in ROWS:
        check=Fraction(num,10**mult)
        assert Fraction(span*q,10000*(2**e))+Fraction(r,10000*(2**k))<=check
        threshold=f"1-{num}/10^{mult}"
        windows.append(f"{threshold} ≤ law.real {{w | {a} ≤ {l} ∧ {l} ≤ {p} ∧ {p} ≤ {b}}}")
        separate.append(f"({threshold} ≤ law.real {{w | {a} ≤ {l} ∧ {l} ≤ {b}}} ∧ {threshold} ≤ law.real {{w | {a} ≤ {p} ∧ {p} ≤ {b}}})")
        tails.append(f"(law.real {{w | {l} < {a}}} ≤ {span} * (({q}/10000)/2^{e}) ∧ law.real {{w | {b} < {p}}} ≤ ({r}/10000)/2^{k})")
    first=join([mean,*windows[:2]])
    concrete="(EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ {0} ∧ {0} ≤ (EdenRect.compute L : ℝ)"
    limit_r="Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 {0})"
    prop={
      "lower":base+mu,
      "upper":mu+upper,
      "bounds":join([base+mu,mu+upper]),
      "strict":"(40143:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271516:ℝ)/10^12",
      "original_request":join(["(401401002706:ℝ)/10^12 < "+mu,mu+upper]),
      "axial":"∃! c : ℝ, "+join([base+"c","c"+upper,*speed,*limit]),
      "million":first,
      "previous_windows":join(windows[2:]),
      "marginals":join(separate[:2]),
      "previous_marginals":join(separate[2:]),
      "tails":join(tails),
      "effective":"∀ r L : ℕ, 16*(r+1)*4^r ≤ L → "+concrete.format(mu),
      "converges":limit_r.format(mu),
      "common":"∃! c : ℝ, "+join([base+"c","c"+upper,*limit,limit_r.format("c"),
            "(∀ r L : ℕ, 16*(r+1)*4^r ≤ L → "+concrete.format("c")+")",first]),
      "lower_requested":"(401401002706:ℝ)/10^12 < EdenAxis.mu",
      "lower_strict":"(40143:ℝ)/10^5 < EdenAxis.mu"
    }
    return {"EdenSix."+k:v for k,v in prop.items()}

def changes(t):
    rules=[
        ("lower","401430268786","401430268787","lower digit"),
        ("lower","≤","<","lower strictness"),
        ("upper","244506386786418781","244506386786418782","upper denominator"),
        ("upper","10^17","10^16","upper unit"),
        ("upper","≤","<","upper strictness"),
        ("strict","40143","40144","lower simplification"),
        ("strict","408987271516","408987271515","upper decimal"),
        ("original_request","401401002706","401401002707","original lower"),
        ("bounds"," ∧"," ∨","two simultaneous estimates"),
        ("axial","∃! c","∃ c","unique deterministic limit"),
        ("axial","1/c ≤","1/c <","reciprocal endpoint"),
        ("axial","≤ 1/c","≤ c","time versus speed"),
        ("axial","244506386786418781:ℝ","244506386786418780:ℝ","velocity numerator"),
        ("axial","∀ᵐ w ∂law","∀ᵐ w ∂(law+law)","almost sure measure"),
        ("axial","passage n w / (n:ℝ)","line n w / (n:ℝ)","passage observable"),
        ("axial","passage n w / (n:ℝ)","passage n w / ((n:ℝ)+1)","point denominator"),
        ("axial","(∀ n : ℕ, Integrable","(∃ n : ℕ, Integrable","integrability scope"),
        ("axial","|passage n w / (n:ℝ) - c|","|passage n w - c|","L1 denominator"),
        ("axial","∂law) atTop (𝓝 0)","∂law) atTop (𝓝 1)","L1 target"),
        ("axial","(n:ℝ)) law","(n:ℝ)) (law+law)","integrability law"),
        ("million","401430268786/10^6","401430268786/10^5","mean scale"),
        ("million","41303255/100","41303254/100","mean upper digit"),
        ("million","< 41303255","≤ 41303255","mean upper strictness"),
        ("million","1-1/10^5 ","1-1/10^6 ","first confidence"),
        ("million","1-1/10^55","1-1/10^56","second confidence"),
        ("million","line 1000000 w ≤ passage 1000000 w","passage 1000000 w ≤ line 1000000 w","joint order"),
        ("million","law.real","(law+law).real","probability measure"),
        ("million","∫ w, passage","∫ w, line","mean observable"),
        ("million","397200","397201","first lower cut"),
        ("million","416200","416199","first upper cut"),
        ("million","391000","391001","second lower cut"),
        ("million","423400","423399","second upper cut"),
        ("previous_windows","136/10^15","17/10^14","incorrect rescaling of reduced fraction"),
        ("previous_windows","39/10^74","39/10^75","historical confidence"),
        ("previous_windows","389600","389601","historical lower cut"),
        ("previous_windows","418000","418001","historical upper cut"),
        ("marginals","397200 ≤ line","397200 < line","marginal endpoint"),
        ("marginals","passage 1000000 w ≤ 416200","line 1000000 w ≤ 416200","marginal observable"),
        ("previous_marginals","passage 1000000 w ≤ 425250","passage 1000001 w ≤ 425250","coupled index"),
        ("tails","8343","8342","segment count"),
        ("tails","10460","10459","first exponential"),
        ("tails","12890","12889","second exponential"),
        ("tails","12913","12912","historical count"),
        ("tails","2^256","2^255","tail shift"),
        ("tails","391000","391001","early threshold"),
        ("tails","416200 <","416200 ≤","late event boundary"),
        ("tails","line 1000000 w <","passage 1000000 w <","early event observable"),
        ("converges","EdenAxis.mu","(EdenAxis.mu+1)","limit constant"),
        ("common","16*(r+1)*4^r","16*(r+1)*3^r","rectangle threshold"),
        ("common","(2^r:ℝ)⁻¹","(2^(r+1):ℝ)⁻¹","requested accuracy"),
        ("common","1-1/10^55","1-1/10^54","joint target"),
        ("common","(𝓝 c) ∧\n    (∀ r L","(𝓝 (c+1)) ∧\n    (∀ r L","common approximation constant")
    ]
    for name,needle,repl,label in rules:
        term="EdenSix."+name
        assert needle in t[term] and needle!=repl,label
        yield term,t[term].replace(needle,repl,1),label
    term="EdenSix.lower"
    yield term,"("+("True → "*65)+t[term]+")","sixty-five surplus hypotheses"
    yield term,"(∀ _ : Fin 65, True) → "+t[term],"bundled surplus hypothesis"

def make():
    ts=specs()
    cases=list(changes(ts))
    header="import ArticleV6\n"+HEADER
    good=header+"namespace V6Audit\n"
    expected="import AxisIndependent\nimport AxisBridge\nimport RectGraph\n"+HEADER
    bad=header
    lines={}
    for i,(name,prop)in enumerate(ts.items()):
        expected+="#check ("+prop+")\n"
        good+=f"theorem exact{i} :\n    {prop} :=\n  {name}\n"
    good+="end V6Audit\n"
    for i,name in enumerate(ts):
        good+=f"#check {name}\n#print axioms {name}\n#print axioms V6Audit.exact{i}\n"
    for idx,(name,prop,key)in enumerate(cases):
        expected+="#check ("+prop+")\n"
        bad+="example :\n    "+prop+" :=\n"
        lines[bad.count("\n")+1]=(idx,name,key)
        bad+="  "+name+"\n"
    return dict(ExpectedV6=expected,AssertV6=good,AlteredV6=bad),lines

def norm(s):
    return hashlib.sha256(" ".join(s.split()).encode()).hexdigest()

def fingerprints(s):
    m=specs()
    n=list(changes(m))
    t=[norm(q)for q in re.split(r' : Prop\n',s) if q.strip()]
    assert len(t)==len(m)+len(n)==len(set(t)),(len(m),len(n),len(t),len(set(t)))
    return dict(roots=dict(zip(m,t[:len(m)])),altered=t[len(m):])

def validate(text,rc,positions,pins):
    assert type(rc)is int and rc==1
    assert not re.search(r'(?i)\bpanic\b|sorryAx|unsafe|warning:|timeout|exceeded|stack overflow|backtrace|unknown (?:identifier|module|constant)|uncaught exception|failed to synthesize|fatal error|invalid (?:header|field)|signal [0-9]',text)
    prefix='AlteredV6.lean:'
    rows=text.split(prefix)
    assert not rows[0].strip() and len(rows)==1+len(positions)
    out=[]
    for (k,(i,term,label)),piece in zip(positions.items(),rows[1:],strict=True):
        left,new=piece.split('but is expected to have type')
        msg,actual=left.split('has type')
        assert msg.rstrip()==f"{k}:2: error: Type mismatch\n  {term}",(label,msg[:150])
        assert norm(actual)==pins["roots"][term] and norm(new)==pins["altered"][i],(label,norm(actual),norm(new))
        out.append(label)
    assert len(set(out))==len(out)
    return out

def selftest(text,positions,pins):
    prefix="AlteredV6.lean:"
    def reject(t,code=1):
        try:validate(t,code,positions,pins)
        except (ValueError,AssertionError,IndexError,KeyError):return
        raise ValueError("A corrupt diagnostic was accepted")
    reject(text,0)
    for v in ["",text+"PANIC\n",text[:len(text)//2],text.replace("Type mismatch","parse error",1),
              text.replace(":2: error",":3: error",1),text.replace("has type","has type Broken",1),
              text.replace("Type mismatch","unknown constant",1)]:
        reject(v)
    chunks=[v.split('but is expected to have type') for v in text.split(prefix)[1:]]
    count=0
    for i,j in itertools.combinations(range(len(chunks)),2):
        chunks[i][1],chunks[j][1]=chunks[j][1],chunks[i][1]
        reject(''.join(prefix+'but is expected to have type'.join(x) for x in chunks))
        chunks[i][1],chunks[j][1]=chunks[j][1],chunks[i][1]
        count+=1
    return dict(basic=8,swaps=count)
