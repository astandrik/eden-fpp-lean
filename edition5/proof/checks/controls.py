"""Independent original-space consumers for version five. Never mark a malformed result as a failed type check."""
from pathlib import Path
import re,hashlib,json,itertools
TARGET='3c3eecf0e91e689d1b6a038db8cf7fde809349779518d4fd8d2bd939cf4b2620'
NAMES=['EdenRequestedV5','EdenSharpV5','EdenMillionV5','EdenTailsV5','EdenMarginalV5']
TERMS=['EdenFive.'+n for n in ['requested_limit','sharper_limit','million','separate_tails','separate_windows']]
def norm(s):return hashlib.sha256(' '.join(s.split()).encode()).hexdigest()
def types(src):
    assert hashlib.sha256(src.encode()).hexdigest()==TARGET
    assert src.startswith('import AxisIndependent\n') and src.count('import ')==1
    t=[]
    for name in NAMES:
        ty,=re.findall(r'(?ms)^def '+name+r' : Prop :=\n(.*?)\n\n',src)
        t.append(ty.strip())
    return t
def changes(src):
    t=types(src)
    items=[
     (0,'10^12 < c','10^12 ≤ c','closed submitted lower'),
     (0,'c < 409916939894','c ≤ 409916939894','closed submitted upper'),
     (0,'400234239066','400234239067','submission 11505 last digit'),
     (0,'409916939894','409916939893','submission 12926 last digit'),
     (0,'∃! c','∃ c','uniqueness'),
     (0,'∀ᵐ w ∂law','∀ᵐ w ∂(law+law)','product law'),
     (0,'passage n w / (n:ℝ)','line n w / (n:ℝ)','passage replaced by line'),
     (0,'passage n w / (n:ℝ)','passage n w / ((n:ℝ)+1)','a.s. normalization'),
     (0,'Integrable (fun w ↦ passage n w / (n:ℝ)) law','Integrable (fun w ↦ passage n w / (n:ℝ)) (law+law)','integrable measure'),
     (0,'|passage n w / (n:ℝ) - c|','|passage n w - c|','L1 normalization'),
     (0,'∂law) atTop (𝓝 0)','∂law) atTop (𝓝 1)','L1 target'),
     (1,'400234241705:ℝ','400234241706:ℝ','improved lower last digit'),
     (1,'c ≤ (10^28:ℝ)','c < (10^28:ℝ)','strict rational upper'),
     (1,'c ≤ (10^28:ℝ)','c ≤ (10^27:ℝ)','velocity denominator'),
     (1,'24395186016480318590202839368','24395186016480318590202839369','velocity numerator'),
     (1,'0.409916939894','0.409916939893','decimal upper'),
     (1,'≤ 1/c','< 1/c','speed lower strictness'),
     (1,'1/c <','1/c ≤','speed upper strictness'),
     (1,'/400234241705','/400234241704','speed upper last digit'),
     (2,'400234241705','400234241706','mean lower'),
     (2,'41491965','41491964','mean upper'),
     (2,'∫ w, passage 1000000 w','∫ w, line 1000000 w','mean of wrong variable'),
     (2,'99998854','99998855','narrow probability'),
     (2,'395000','395001','narrow lower cut'),
     (2,'418000','417999','narrow upper cut'),
     (2,'145/10^57','144/10^57','wide probability'),
     (2,'389600','389601','wide lower cut'),
     (2,'425250','425249','wide upper cut'),
     (2,'line 1000000 w ≤ passage 1000000 w','passage 1000000 w ≤ line 1000000 w','wrong order'),
     (2,'passage 1000000 w ≤ 418000','passage 1000001 w ≤ 418000','index on common event'),
     (2,'law.real','(law+law).real','window measure'),
     (3,'line 1000000 w < 395000','line 1000000 w ≤ 395000','tail boundary'),
     (3,'1501/1000','1501/1001','narrow late cost'),
     (3,'2^208','2^209','wide early cost'),
     (3,'2^183','2^184','wide late cost'),
     (4,'395000 ≤ line','395000 < line','individual line window'),
     (4,'passage 1000000 w ≤ 418000','line 1000000 w ≤ 418000','individual point window'),
     (4,'1-145/10^57','1-145/10^58','individual wide cost'),
     (4,'passage 1000000 w ≤ 425250','passage 1000000 w ≤ 425249','individual wide upper cut')]
    assert len(items)==39
    for i,a,b,key in items:
        assert a in t[i]and a!=b,key
        yield i,t[i].replace(a,b,1),key
HEADER='open MeasureTheory Filter IndependentAxis\nopen scoped Topology\nset_option autoImplicit false\nset_option maxHeartbeats 5000000\nset_option maxRecDepth 35000\n'
def sources(src):
    ts=types(src);mut=list(changes(src))
    assert len(ts)==5 and len(mut)==39
    table=ts+[m[1]for m in mut]
    expected='import V5Statement\n'+HEADER+''.join(f'#check ({t})\n'for t in table)
    header='import ArticleV5\n'+HEADER
    good=header+'namespace CheckLiteralV5\n'
    for i,s in enumerate(ts):good+=f'theorem result{i} :\n  {s} :=\n  {TERMS[i]}\n'
    good+='end CheckLiteralV5\n'
    good+=''.join(f'#check CheckLiteralV5.result{i}\n#print axioms CheckLiteralV5.result{i}\n'for i in range(len(ts)))
    bad=header
    tests={}
    for i,s,key in mut:
        bad+='example :\n  '+s+' :=\n'
        tests[bad.count('\n')+1]=(i,key,TERMS[i])
        bad+='  '+TERMS[i]+'\n'
    assert len(tests)==len(mut)
    return dict(ExpectedV5=expected,AssertV5=good,AlteredV5=bad),tests
forbidden=re.compile(r'(?i)\bpanic\b|sorryAx|unsafe|warning:|timeout|exceeded|stack overflow|backtrace:|unknown (?:identifier|module|constant)|uncaught exception|failed to synthesize|fatal error|invalid (?:header|field)|signal [0-9]')
def pins(raw):
    assert not forbidden.search(raw)and 'error:'not in raw
    items=[norm(x.strip())for x in re.split(' : Prop\n',raw)if x.strip()]
    assert len(items)==len(set(items))==44,(len(items),len(set(items)))
    return dict(models=items[:5],changed=items[5:])
def match(text,status,expected,signs):
    assert type(status)is int and status==1
    assert not forbidden.search(text)
    matches=re.findall(r'^AlteredV5\.lean:(\d+):(\d+): error(?:\([^)]*\))?: (.*)$',text,re.M)
    assert [int(i)for i,j,k in matches]==list(expected)
    assert all(k=='Type mismatch' and j=='2' for i,j,k in matches)
    assert len(expected)==text.count('error:')+text.count('error(')==text.count('AlteredV5.lean:')==39
    items=text.split('AlteredV5.lean:');assert not items[0].strip()
    out=[]
    for n,(p,(i,label,term))in enumerate(zip(items[1:],expected.values(),strict=True)):
        left,right=p.split('but is expected to have type')
        msg,got=left.split('has type')
        assert msg.rstrip().endswith('Type mismatch\n  '+term)
        assert norm(got)==signs['models'][i] and norm(right)==signs['changed'][n],(n,label)
        out.append(dict(case=label,subject=term,actual=norm(got),altered=norm(right)))
    assert len(set(d['altered']for d in out))==len(out)
    return out
def negative_checks(text,code,expected,signs):
    def rejected(t,c=1):
        try:match(t,c,expected,signs)
        except (AssertionError,KeyError,ValueError):return
        raise AssertionError('diagnostic corruption accepted')
    match(text,code,expected,signs)
    for bad in ['',text+'PANIC at test\n',text.replace('Type mismatch','parse error',1),
                text.replace('has type\n  ','has type\n  Damaged.',1),text.replace('Type mismatch','unknown identifier',1),
                text.replace(':2: error',':4: error',1),text[:len(text)//2]]:
        rejected(bad)
    rejected(text,0)
    # Keep every location and the actual term fixed but transpose the expected types.
    cases=[s.split('but is expected to have type')for s in text.split('AlteredV5.lean:')[1:]]
    assert all(len(row)==2 for row in cases)
    count=0
    for u,v in itertools.combinations(range(len(cases)),2):
        cases[u][1],cases[v][1]=cases[v][1],cases[u][1]
        # The full checker binds each altered type to its exact position.
        rejected(''.join('AlteredV5.lean:'+s+'but is expected to have type'+t for s,t in cases))
        cases[u][1],cases[v][1]=cases[v][1],cases[u][1]
        count+=1
    assert count==741
    return dict(basic=8,swapped=count)
