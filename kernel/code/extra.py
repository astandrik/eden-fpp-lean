"""Independent checks for the model, literal-only modules and packet coverage."""
from pathlib import Path
import sys,os,collections,shutil,re,json,hashlib
assert __debug__
K=Path(__file__).parent.resolve().parent
S=K/'validation'
R=K/'results'
sys.path.insert(0,str(S))
sys.path.insert(0,str(K/'code'))
from table_io import sha
from ledger import render
def load(p):return json.loads(Path(p).read_text())
models=['ReviewCore','RepeatedArrow','ReviewSharp','ReviewPaper','ReviewAudit']
def identities(P,raw,L):
    h={}
    for m,desc in load(L/'closure.json')['modules'].items():
        if desc.get('number'):h[m]=dict(definitions=1,object=load(L/'audit'/(m+'.json'))['object'])
    for m in load(P/'base.json'):
        r=load(P/'receipts'/(m+'.json'))
        if 'literal'not in r:continue
        row=r['literal']
        count=row['stop']-row['offset'] if m.startswith('Global')else row['stamp']['end']-row['stamp']['first']
        h[m]=dict(definitions=count,object=r['object'])
    for i in range(821):
        name=f'Bundle{i:04d}'
        h[name]=dict(definitions=7 if i==820 else 8,object=load(raw/(name+'.json'))['output'])
    assert len(h)==885 and sum(v['definitions']for v in h.values())==13374
    return h
def validate(P,raw,L,numerals,alt):
    version=load(L/'audit/index.json')['lean']
    evidence=load(numerals/'numerals.json')
    assert evidence['program']==sha(S/'CheckNumerals.lean')and evidence['compiler']==version
    assert evidence['modules']==identities(P,raw,L)
    assert evidence['definitions']==13374 and evidence['count']==885
    saved_h={m:load(L/'audit'/(m+'.json'))['object']for m in ('PaperLower','UpperComparison','UpperChart')}
    saved_h.update({m:load(P/'receipts'/(m+'.json'))['object']for m in ['BatchProof','AllBlocks','PaperBounds']})
    n=0
    for m in models:
        r=load(alt/(m+'.json'))
        src=S/(m+'.lean')
        log=alt/(m+'.log')
        assert r['lean']==version and r['name']==m and sha(src)==r['source'] and sha(log)==r['log']
        deps=re.findall(r'^import\s+(\S+)',src.read_text(),re.M)
        assert r['imports']=={k:saved_h[k]for k in deps}
        saved_h[m]=r['object']
        names=[]
        for line in log.read_text().splitlines():
            if line.startswith("'")and 'axioms'in line:
                hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
                assert hit,line
                assert not hit[2]or set(hit[2].split(', '))<={'Classical.choice','Quot.sound','propext'},line
                names.append(hit[1])
        assert names==r['reports']and collections.Counter(names)==collections.Counter(re.findall(r'^#print axioms (\S+)',src.read_text(),re.M))
        n+=len(names)
        if m=='ReviewAudit':
            assert all(x in log.read_text()for x in ['EdenReview.reviewed_result','EdenReview.Paper.identifies_witness','EdenReview.axis_speed','EdenReview.literal','Measure.infinitePi','expMeasure 1','Tendsto'])
    assert n==32,n
    print('PASS 13374 certified numeric definitions, 32 model axiom reports, explicit edges, product law, limit and reciprocal')
def saved():
    body,counts=render(R,R/'bundles')
    assert body==(R/'packets.tsv').read_text()and counts==load(R/'timing.json')
    print('PASS ledger',counts)
    validate(R,R/'bundles',K/'eden-lower-kernel',R/'validation',R/'validation')
def replay(P,L,out):
    import run_numeric,run_model
    target=out/'validation'
    run_numeric.run(P,L,target)
    run_model.run(P,target,models)
    validate(P,P.parent/'core/sectors',L,target,target)
    for m in models:
        assert (target/(m+'.log')).read_bytes()==(R/'validation'/(m+'.log')).read_bytes(),m
    _,counts=render(P,P.parent/'core/sectors')
    assert counts['words']==13448351
