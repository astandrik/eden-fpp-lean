"""Readback independent of the development builder. This module uses no external Python packages."""
from pathlib import Path as P
from collections import OrderedDict
import sys,re,json,hashlib,os
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):raise SystemExit
here=P(__file__).resolve().parent
sys.path.insert(0,str(here))
import controls as c,routes
assert P(c.__file__)==here/'controls.py'and P(routes.__file__)==here/'routes.py'
def digest(p):
    assert p.resolve()==p and p.is_file()
    with p.open('rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(p):return json.loads(p.read_bytes())
def write(p,v):
    with p.open('x')as f:json.dump(v,f,sort_keys=True,indent=1);f.write('\n')
def check_text(t):
    assert not c.forbidden.search(t) and not re.search(r'(?i)error[:(]|invalid header|segmentation fault|declaration uses|ofReduceNat|ofReduceBool|failed to',t)
def reports(text,names=None):
    check_text(text)
    outputs={}
    for line in text.splitlines():
        if not(line.startswith("'")and 'axiom' in line):continue
        e=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
        assert e and e[1]not in outputs,line
        a=e[2].split(', ')if e[2]else []
        assert len(a)==len(set(a))and set(a)<={'Classical.choice','Quot.sound','propext'},(e[1],a)
        outputs[e[1]]=sorted(a)
    if names is not None:assert list(outputs)==list(names)
    return outputs
def make(src):
    assert digest(src/'AxisIndependent.lean')=='195a1f7b5a8347bfd87402c381733b092592c683f85993a5bb95ea42e3ad8335'
    files,tests=c.sources((src/'V5Statement.lean').read_text())
    files['TraceV5']=(here/'TraceV5.lean').read_text()
    return files,tests
def audit(src,owned,out,runner,env,bin,flags):
    assert out.resolve()==out
    files,tests=make(src)
    (out/'owned.txt').write_text('\n'.join(sorted(owned))+'\n')
    stages={}
    for key,body in files.items():
        f=out/(key+'.lean');log=out/(key+'.log')
        with f.open('x')as x:x.write(body)
        result=runner([bin/'lean',*flags,f.name],env,out,log)
        assert result['exit']==int(key=='AlteredV5'),(key,log.read_text()[:230])
        assert result['log']==digest(log)
        stages[key]=dict(**result,source=digest(f))
        print('CONTROL',key,result['exit'],round(result['seconds'],3),flush=True)
        if key=='ExpectedV5':
            a=c.pins(log.read_text());write(out/'pins.json',a)
        if key=='AlteredV5':c.match(log.read_text(),1,tests,a)
    write(out/'controls.json',stages)
    return review(src,owned,out)
def review(src,owned,out,archived=False):
    files,tests=make(src)
    stages=read(out/'controls.json')
    assert set(stages)==set(files)=={'ExpectedV5','AssertV5','AlteredV5','TraceV5'}
    assert (out/'owned.txt').read_bytes()==('\n'.join(sorted(owned))+'\n').encode()
    for k,body in files.items():
        result=stages[k]
        f=out/(k+'.lean')
        assert f.read_bytes()==body.encode() and result['source']==digest(f)
        assert result['log']==digest(out/(k+'.log'))
        assert type(result['exit'])is int and result['exit']==int(k=='AlteredV5')
    exp=(out/'ExpectedV5.log').read_text();check_text(exp)
    pins=c.pins(exp)
    assert digest(here/'literal-pins.json')=='5abeda1ae6e4d054f54749ad1d92e8c48f16cba7915125682aac5e6cea4d6164'
    assert pins==read(out/'pins.json')==read(here/'literal-pins.json')
    good=reports((out/'AssertV5.log').read_text(),[f'CheckLiteralV5.result{i}' for i in range(5)])
    assert all(set(v)=={'Classical.choice','Quot.sound','propext'}for v in good.values())
    bad=(out/'AlteredV5.log').read_text()
    mismatch=c.match(bad,stages['AlteredV5']['exit'],tests,pins)
    negative=c.negative_checks(bad,1,tests,pins)
    trace=(out/'TraceV5.log').read_text()
    traced=reports(trace,routes.ROOTS)
    graph=routes.verify(out/'proof.tsv',set(owned),src,archived)
    assert trace.splitlines()[0]==f"Checked local closure of {graph['nodes']} declarations"
    assert all(set(traced[k])=={'Classical.choice','Quot.sound','propext'}for k in routes.PUBLIC)
    print('PASS',len(pins['models']),'positive,',len(mismatch),'negative,',len(traced),'graph roots,',graph['nodes'],'declarations',graph['edges'],'references',flush=True)
    return dict(pins=pins,positive=good,negative=mismatch,diagnostics=negative,roots=traced,graph=graph)
