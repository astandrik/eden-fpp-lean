"""Check exact consumers, reject altered consumers and inspect proof values.
This diagnostic program and the trace command are not imported by Article40.
"""
from pathlib import Path as P
import sys,re,json,subprocess as sp,time,hashlib
import prove as p,controls40 as c,topology40 as z

def validate_output(label,src,result,output,expected=None):
    if label=='Altered40':
        resolved=c.mismatch(output,result,expected)
        return dict(negative=resolved,controls=c.test_rejections(output,result,expected))
    p.textOK(output)
    assert result==0,label
    if label=='Expected40':return dict(pins=c.check_model_output(output))
    answers=p.reports(src,output)
    assert answers and all(set(v)==p.ALLOWED for v in answers.values())
    if label=='Assert40':assert len(answers)==3
    if label=='Trace40':assert set(answers)==set(z.roots)
    return dict(answers=answers)

def audit(plan,b,env,data):
    assert plan['target']=='Article40' and plan['extension']
    assert all(p.sha(path)==h for path,h in data.values())
    assert p.sha(p.V4/'kit'/'graph.py')=='3260235b0d155b492138e18e9215362a50f4262de9a3538c20b75c929366098b'
    sys.path.insert(0,str(p.V4/'kit'))
    import graph as g
    assert P(g.__file__)==p.V4/'kit'/'graph.py'
    d=p.WORK/('audit-'+str(time.time_ns()))
    d.mkdir()
    tp=(p.SRC/'FortyTargets.lean').read_text()
    valid,wrong,expected=c.sources(tp)
    assert len(expected)==19
    (d/'owned.txt').write_text('\n'.join(sorted(data))+'\n')
    info={}
    for label,src in (('Expected40',c.input_module(tp)),('Assert40',valid),('Altered40',wrong),
          ('Trace40',z.trace_source(g,['Article40'],z.roots))):
        r=d/(label+'.lean');output=d/(label+'.log')
        r.write_text(src)
        with p.slot(),output.open('xb')as log:
            t=time.monotonic()
            process=sp.run([b/'lean',*p.FLAGS,r.name],cwd=d,env=env,stdout=log,stderr=sp.STDOUT)
            elapsed=round(time.monotonic()-t,3)
        result=validate_output(label,src,process.returncode,output.read_text(),expected)
        info[label]=dict(source=p.sha(r),raw=p.sha(output),exit=process.returncode,seconds=elapsed,**result)
        print('PASS',label,elapsed,flush=True)
    prior=dict(owned=set(data)-set(plan['order']),table=p.V4/'reference/897/proof.tsv')
    assert len(prior['owned'])==337
    result,items,proof,full=z.stats(g,d/'proof.tsv',plan['order'],prior,z.roots,plan['bindings'])
    assert (d/'Trace40.log').read_text().splitlines()[0]=='Checked local closure of '+str(result['total']['nodes'])+' declarations'
    # A proof-value path test must detect losing any one required result,
    # even with the entire set of node names and type links still present.
    examples=['EdenForty.Packed.exactRows16','EdenPrice.verifiedSpread_36',
              'EdenPrice.alignment4','EdenForty.Packed.accepted01_sound','Arithmetic897.batch20_7']
    for path in examples:
        target='EdenForty.common'if path.startswith('Arithmetic897.')else'EdenForty.lower'
        bad={**proof,target:dict(proof[target])}
        del bad[target][path]
        try:z.verify(g,items,bad,full,plan['bindings'])
        except AssertionError:continue
        raise AssertionError(path)
    assert all(p.sha(path)==h for path,h in data.values())
    p.save(d/'dependencies.json',result)
    p.save(d/'verified.json',dict(inputs={k:h for k,(_,h)in data.items()},
        records=info,paths=p.sha(d/'dependencies.json'),table=p.sha(d/'proof.tsv'),graph_mutations=examples))
    print('PASS audit',result['total'],d.name,flush=True)
