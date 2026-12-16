"""Verify archived sources, compilation reports and exact dependencies offline.
This is a readback, not a substitute for proving the theorems in Lean.
"""
import hashlib,json,sys,re,zipfile
from pathlib import Path as P
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.version_info[:2]==(3,12)):
    raise SystemExit('Use Python 3.12 with -IB')
D=P(__file__).resolve().parent
sys.path.insert(0,str(D))
import prove as p,controls40 as c,topology40 as z,scalars40 as scalars
R=D/'reference'
def rejects(f):
    try:f()
    except (ValueError,AssertionError):return
    raise ValueError('negative control passed')

def validate():
    files=p.hash_lines(D,D/'SHA256SUMS')
    assert set(k for k in files if k.startswith(('src/','reference/','base/')))=={
       str(k.relative_to(D)) for sub in [D/'src',D/'reference',D/'base']for k in sub.rglob('*')if k.is_file()}
    p.hash_lines(D,D/'SOURCE.sha256')
    info=p.catalog()
    assert info['extension'] and info['target']=='Article40'
    assert scalars.calc(p.SRC/'G01Data.lean')==p.read(D/'scalars.json')
    assert p.sha(D/'external/run.py')=='d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2'
    with zipfile.ZipFile(p.PREV)as zf:
        assert zf.testzip()is None
        for origin,name in [('reference/897/proof.tsv','prior.tsv'),('kit/graph.py','graph.py')]:
            assert zf.read('eden-fpp-v4/'+origin)==(R/name).read_bytes()
    # The v4 graph reader is taken verbatim from the already pinned archive.
    assert p.sha(R/'graph.py')=='3260235b0d155b492138e18e9215362a50f4262de9a3538c20b75c929366098b'
    sys.path.insert(0,str(R))
    import graph as g
    assert P(g.__file__)==R/'graph.py' and p.sha(R/'Inspect.lean')=='003a2dd0135b73b78695137adf3cd1f27ea2862277f6b0a19e71349a66a83df9'
    db=p.read(R/'build.json')
    prior=db['base']; assert len(prior)==337 and set(info['parents'])<=prior.keys()
    assert '819816b2e0a3bf405af45ae5c7af2491d8f5bee6' in db['lean']
    computed=dict(prior); unique={};reports=0
    assert set(db['records'])==set(info['order'])
    for n in info['order']:
        spec=info['modules'][n]
        src=p.SRC/(n+'.lean');log=R/'logs'/(n+'.log');rec=db['records'][n]
        assert rec['key']==dict(source=p.sha(src),imports={k:computed[k]for k in spec['imports']if not k.startswith('Mathlib.')},
            flags=p.FLAGS,lean=db['lean'])
        assert rec['exit']==0 and rec['log']==p.sha(log)
        raw=log.read_text()
        check=p.reports(src.read_text(),raw)
        assert check==spec['answers']==rec['answers']
        for k,v in check.items():assert unique.setdefault(k,v)==v
        reports+=len(check)
        assert re.fullmatch('[0-9a-f]{64}',rec['object'])
        computed[n]=rec['object']
    assert all(set(unique[n])==p.ALLOWED for n in z.top)
    assert len(set(computed))==len(computed)
    audit=R/'audit';bundle=p.read(audit/'verified.json')
    assert bundle['inputs']==computed and bundle['table']==p.sha(audit/'proof.tsv')
    assert bundle['paths']==p.sha(audit/'dependencies.json')
    pos,neg,expected=c.sources((p.SRC/'FortyTargets.lean').read_text())
    assert len(expected)==19
    for key,src in [('Expected40',c.input_module((p.SRC/'FortyTargets.lean').read_text())),('Assert40',pos),('Altered40',neg),('Trace40',z.trace_source(g,['Article40'],z.roots))]:
        source=audit/(key+'.lean');record=bundle['records'][key];log=audit/(key+'.log')
        assert source.read_text()==src and p.sha(source)==record['source'] and p.sha(log)==record['raw']
        raw=log.read_text()
        if key=='Altered40':
            tests=c.mismatch(raw,record['exit'],expected)
            assert record['negative']==tests
            assert c.test_rejections(raw,record['exit'],expected)==record['controls']==8
        elif key=='Expected40':
            p.textOK(raw)
            assert record['exit']==0 and c.check_model_output(raw)==record['pins']
        else:
            assert record['exit']==0 and p.reports(src,raw)==record['answers']
            assert all(set(x)==p.ALLOWED for x in record['answers'].values())
    results,items,proof,full=z.stats(g,audit/'proof.tsv',info['order'],dict(owned=prior,table=R/'prior.tsv'),
        z.roots,info['bindings'])
    assert results==p.read(audit/'dependencies.json')
    assert (audit/'owned.txt').read_text()=='\n'.join(sorted(computed))+'\n'
    assert (audit/'Trace40.log').read_text().splitlines()[0]=='Checked local closure of '+str(results['total']['nodes'])+' declarations'
    assert len(bundle['graph_mutations'])==len(set(bundle['graph_mutations']))==5
    for name in bundle['graph_mutations']:
        root='EdenForty.common'if name.startswith('Arithmetic897.')else 'EdenForty.lower'
        changed={**proof,root:dict(proof[root])}
        del changed[root][name]
        rejects(lambda:z.verify(g,items,changed,full,info['bindings']))
    replay=p.read(R/'fresh.json')
    assert replay['inputs']==computed and replay['exit']==0 and replay['checker']==db['checker']
    assert p.sha(R/'fresh.log')==replay['log'] and replay['seconds']>0
    def checker(raw):
        p.textOK(raw)
        assert raw.splitlines()==['replaying Article40 with --fresh']
    good=(R/'fresh.log').read_text()
    checker(good)
    rejects(lambda:checker(good.replace(' with --fresh','')))
    rejects(lambda:checker(good+'PANIC at fake\n'))
    rejects(lambda:checker(good.replace('Article40','ArticleV4')))
    rejects(lambda:p.reports('#print axioms user\n',"'user' depends on axioms: [propext, Untrusted]"))
    rejects(lambda:p.reports('#print axioms Example.t\n',"'Other.Example.t' depends on axioms: [propext]"))
    print('PASS archived records',len(db['records']),'extension modules on',len(prior),'base modules')
    print('PASS axiom reports',reports,'unique',len(unique),'negative consumers',len(tests))
    print('PASS expression graph',results['total'])
    print('PASS archived exit 0 for --fresh Article40',replay['seconds'],'seconds')
    print('This command checked the recorded evidence. It did not run Lean.')
if __name__=='__main__':validate()
