"""Literal statement checks. A negative succeeds only on a declaration type
mismatch at the intended consumer. The altered statements are not asserted false.
"""
import re,hashlib
import json
from pathlib import Path
def pinset():
    data=Path(__file__).with_name('consumer-pins.json').read_bytes()
    assert hashlib.sha256(data).hexdigest()=='7d4af0cb51ec619d08214c93cd83815f484a001b80357b2c425187208b0ee05c'
    return json.loads(data)
def normalized(t):return hashlib.sha256(' '.join(t.split()).encode()).hexdigest()
def input_module(source):
    targets=types(source)
    values=targets+[t for _,t,_ in changes(targets)]
    head='import FortyTargets\nopen MeasureTheory Filter IndependentAxis\nopen scoped Topology\nset_option autoImplicit false\n'
    return head+''.join('#check ('+v+')\n'for v in values)
def check_model_output(raw):
    vals=[normalized(s.strip())for s in re.split(r' : Prop\n',raw)if s.strip()]
    pins=pinset()
    assert len(vals)==len(set(vals))==22
    assert vals==pins['models']+pins['changed']
    return vals
def test_rejections(log,status,expected,trial=False):
    cases=log.split('Altered40.lean:')
    altered=[s.split('but is expected to have type')for s in cases[1:]]
    assert len(altered)==19
    def combine(inp):
        return ''.join('Altered40.lean:'+a+'but is expected to have type'+b for a,b in inp)
    swap=list(altered)
    swap[0],swap[1]=[altered[0][0],altered[1][1]],[altered[1][0],altered[0][1]]
    fake=combine([(v[0],f'\n  Goal{i}\n')for i,v in enumerate(altered)])
    tests=[(log,0),(log+'\nPANIC at fake\n',1),(log.replace('Type mismatch','unknown identifier',1),1),
           ('',1),(log.replace('Type mismatch','syntax error',1),1),(fake,1),(combine(swap),1),
           (log.replace('has type\n  ','has type\n  Other.',1),1)]
    for bad,code in tests:
        try:mismatch(bad,code,expected,trial)
        except AssertionError:continue
        raise AssertionError('an improper diagnostic was accepted')
    return len(tests)

def types(source):
    names=['EdenTwoFifths','EdenSharper40','EdenMillion40']
    out=[]
    for n in names:
        match=re.search(r'\ndef '+n+r' : Prop :=\n(.*?)\n\n',source,re.S)
        assert match and source.count('def '+n+' :')==1
        out.append(match[1].strip())
    return out
def changes(ts):
    tries=[
        (0,'(2 : ℝ)/5 < c','(2 : ℝ)/5 ≤ c','strict lower endpoint'),
        (0,'c < 41/100','c ≤ 41/100','strict upper endpoint'),
        (0,'∀ᵐ w ∂law','∀ᵐ w ∂(law+law)','the product measure'),
        (0,'passage n w / (n:ℝ)','line n w / (n:ℝ)','point versus line'),
        (0,'|passage n w / (n:ℝ) - c|','|passage n w - c|','normalization in L1'),
        (1,'400150651079','400150651080','last lower digit'),
        (1,'c ≤ (10^27:ℝ)','c < (10^27:ℝ)','closed rational upper endpoint'),
        (1,'2439267478112032667356825409','2439267478112032667356825410','last upper digit'),
        (1,'1/c <','1/c ≤','strict reciprocal'),
        (1,'0.409959141001622','0.409959141001621','decimal upper endpoint'),
        (2,'400150651079','400150651080','mean lower endpoint'),
        (2,'414962108','414962107','mean upper endpoint'),
        (2,'99998433','99998434','probability numerator'),
        (2,'395000','395001','new early threshold'),
        (2,'418000','417999','point threshold'),
        (2,'1/10^54','1/10^55','wide error probability'),
        (2,'389600','389601','wide early threshold'),
        (2,'425250','425249','wide point threshold'),
        (2,'line 1000000 w ≤ passage 1000000 w','passage 1000000 w ≤ line 1000000 w','order on the same sample')]
    for i,a,b,n in tries:
        assert a in ts[i] and a!=b
        yield i,ts[i].replace(a,b,1),n
def sources(source,trial=False):
    ts=types(source)
    mod='FromVerified40'if trial else'Article40'
    header=f"""import {mod}
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000
"""
    args=' (hv : ∀ d : Fin 17, EdenForty.Passed01 d.val)'if trial else ''
    parts=['(EdenForty.from_verified01 hv).1','(EdenForty.from_verified01 hv).2.1','(EdenForty.from_verified01 hv).2.2'] if trial else ['EdenForty.two_fifths_limit','EdenForty.sharper_limit','EdenForty.million']
    positive=header+'namespace CheckLiteral40\n'
    for i,t in enumerate(ts):
        positive+=f'theorem result{i}{args} :\n  {t} :=\n  {parts[i]}\n'
    positive+='end CheckLiteral40\n'
    positive+=''.join(f'#check CheckLiteral40.result{i}\n#print axioms CheckLiteral40.result{i}\n'for i in range(3))
    negative=header
    expected={}
    for i,changed,reason in changes(ts):
        negative+=f'example{args} :\n  {changed} :=\n'
        expected[negative.count('\n')+1]=(i,reason,parts[i])
        negative+='  '+parts[i]+'\n'
    return positive,negative,expected

def mismatch(raw,code,expected,trial=False):
    assert type(code)is int and code==1
    assert not re.search(r'(?i)\bpanic\b|sorryAx|unsafe|warning:|timeout|exceeded|stack overflow|backtrace:|unknown (?:identifier|module|constant)|uncaught exception|failed to synthesize|fatal error|invalid (?:header|field)',raw)
    failures=re.findall(r'^Altered40\.lean:(\d+):\d+: error(?:\([^)]*\))?: (.*)$',raw,re.M)
    assert [int(n)for n,_ in failures]==list(expected),failures[:4]
    assert len(expected)==raw.count('error:')+raw.count('error(')==raw.count('Altered40.lean:')
    assert all(s=='Type mismatch'for _,s in failures)
    parts=raw.split('Altered40.lean:')
    assert not parts[0].strip()
    targets=[];given={}
    key=lambda s:hashlib.sha256(' '.join(s.split()).encode()).hexdigest()
    pins=pinset()
    for pos,(piece,(index,label,expr)) in enumerate(zip(parts[1:],expected.values(),strict=True)):
        a,goal=piece.split('but is expected to have type')
        head,body=a.split('has type')
        if not trial:assert head.rstrip().endswith('Type mismatch\n  '+expr),(expr,head)
        assert key(goal)==pins['changed'][pos],(pos,label,key(goal))
        term_hash=key(['EdenTwoFifths','EdenSharper40','EdenMillion40'][index])if trial else pins['models'][index]
        assert key(body)==term_hash,(pos,label,key(body))
        assert key(body)!=key(goal) and given.setdefault(index,key(body))==key(body),label
        targets.append(dict(test=label,term=expr,received=key(body),changed=key(goal)))
    assert len({r['changed']for r in targets})==len(targets)
    return targets
