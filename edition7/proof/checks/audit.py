"""Generate a second statement check, model and boundary controls, and a local proof trace.

The numerical proof is imported read-only. The separately checked examples that fail on
purpose live only in this audit directory and are never proof inputs.
"""
from pathlib import Path
import os, re, sys, shutil, tempfile
import readback
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
assert Path(readback.__file__)==here/'readback.py'

def challenge(c,base,db,work,bins,env,profile,objects,out):
    assert c.ROOT=='ArticleRim7' and len(db['modules'])==5707
    assert Path(env["LEAN_PATH"].split(os.pathsep)[0])==work/"obj"
    assert profile['toolchain']['lean']==c.digest((bins/'lean').resolve())
    assert profile['toolchain']['checker']==c.digest((bins/'leanchecker').resolve())
    inventory={k:h for group in objects.values()for k,h in group.items()}
    assert len(objects)==5707 and len(inventory)==5723 and c.inventory(work/'obj')==inventory
    if out is None:
        out=Path(tempfile.mkdtemp(prefix='audit-',dir=work))
    else:
        out=out.absolute()
        assert out.resolve()==out and not out.is_relative_to(base) and not out.is_relative_to(work)
        out.mkdir()
    for name in ('checked','independent','tmp'):(out/name).mkdir()
    print("Audit directory",out,flush=True)
    small=c.closure(db,['DistanceCentered'])
    assert len(small)==102 and not set(small)&{
        'ArticleRim7','LowerV7','UpperRim7','Conclude7','DistanceTheorem','RimBundle7'}
    for name in small:
        for path,digest in objects[name].items():
            target=out/'independent'/path
            target.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(work/'obj'/path,target)
            assert c.digest(target)==digest
    small_set={k:v for n in small for k,v in objects[n].items()}
    assert c.inventory(out/'independent')==small_set
    owned=''.join(m+'\n' for m in db['order'])
    for name in ('owned.txt','project.txt'):(out/name).write_text(owned)
    phases=['Expected7','Fixture7','Meaning','EdgeWitness','Assert7','Altered7','ExprAudit','Owners','Trace7']
    sources={n:c.digest(here/(n+'.lean'))for n in phases}
    c.create(out/'inputs.json',dict(objects=c.key(objects),plan=c.INPUT,environment=profile,
            expected=c.key(small_set),sources=sources,driver=c.digest(Path(__file__).resolve())))
    def command(tag,args,paths,expected):
        search=os.pathsep.join([*map(str,paths),*env['LEAN_PATH'].split(os.pathsep)[1:]])
        env1=dict(env,LEAN_PATH=search,TMPDIR=str(out/'tmp'))
        log=out/(tag+'.log')
        measure=c.run([bins/args[0],*args[1:]],env1,out,log)
        c.create(out/(tag+'.json'),dict(measure,command=args,expected=expected))
        text=log.read_text()
        assert measure['exit']==expected and measure['log']==c.digest(log),(tag,measure,log)
        if expected==0:assert not c.bad.search(text),(tag,log)
        print("Expected exit",tag,expected,round(measure['seconds'],2),"s",flush=True)
        return text
    for n in phases:
        lean=n+'.lean'
        shutil.copyfile(here/lean,out/lean)
        assert c.digest(out/lean)==sources[n]
        paths=[out/'independent']if n in ('Expected7','Fixture7','Meaning')else [work/'obj']
        if n=='ExprAudit':paths.insert(0,out/'checked')
        generate=n in ('Meaning','EdgeWitness','Assert7')
        emit=['-o','checked/'+n+'.olean']if generate else []
        command(n,['lean',*c.STRICT,*emit,lean],paths,int(n in ('Fixture7','Altered7')))
        if generate:
            text=command(n+'-kernel',['leanchecker','-v',n],[out/'checked',*paths],0)
            assert text=='replaying '+n+'\n'
        if n=='ExprAudit':
            labels=readback.exact(c,base,work/'src',out)
    assert c.inventory(work/'obj')==inventory
    assert c.inventory(out/'independent')==small_set
    assert all(c.digest(out/(n+'.lean'))==h for n,h in sources.items())
    trace=out/'proof.tsv'
    baseline=c.read(base/'reference/objects.json')
    readback.network(c,base,db,work/'src',out,trace,labels,baseline)
    # Object byte identity is a stronger, environment-specific observation.
    c.create(out/'verified.json',dict(binding=c.digest(out/'inputs.json'),objects_match_reference=objects==baseline,
        exact_types=len(labels),roots=76,adverse=41,swaps=820,trace=c.digest(trace),
        same_trace_bytes=c.digest(trace)==c.read(base/'reference/graph.json')['sha256'],
        diagnostics={p.name:c.digest(p)for p in out.glob('*.log')},owners=c.digest(out/'origins.tsv')))
    print("Rebuilt the audit against this image. The article replay is a separate operation.",flush=True)
