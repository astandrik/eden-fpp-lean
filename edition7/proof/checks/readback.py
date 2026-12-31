"""Offline checks of archived measurements, Lean output and actual dependency edges.

No code in this file is imported by a proof. These checks do not invoke Lean.
"""
from collections import Counter
from pathlib import Path
import csv, gzip, hashlib, json, re, shutil, sys, tempfile
import targets, flow, coverage
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
for mod in (flow,coverage,targets):
    assert Path(mod.__file__)==here/(mod.__name__+'.py')

def rows(path):
    with path.open(encoding='utf-8',newline='')as f:return list(csv.DictReader(f))

def exact(c,base,src,record):
    """Distinguish independent expected types, applications, and true type mismatches."""
    labels=rows(base/'reference/declarations.csv')
    altered=rows(base/'reference/mutations.csv')
    pins=c.read(here/'pins.json')
    assert targets.literal(src)==len(labels)==14
    code,neg,probe=targets.expand()
    head="""import DistanceCentered
namespace EdenDistance
noncomputable def A (δ : ℝ) (n : ℕ) : ℝ := rectA (Real.log 2/20) δ n
noncomputable def B (δ : ℝ) (n : ℕ) : ℝ := rectB 1 δ n
end EdenDistance
"""
    for n,t in code.items():
        if n in {'Expected7','Fixture7'}:
            assert t.startswith('import DistanceTheorem\n')
            t=head+t.split('\n',1)[1]
        assert t==(here/(n+'.lean')).read_text(),n
    assert targets.reference((record/'Expected7.log').read_text())==pins
    assert targets.asserted((record/'Assert7.log').read_text(),pins)==pins['roots']
    # The control file uses a local hypothesis and imports none of the fourteen results.
    independent={i+head.count('\n')-1:v for i,v in probe.items()}
    labels0=targets.validate((record/'Fixture7.log').read_text(),1,independent,pins,'Fixture7')
    bad=(record/'Altered7.log').read_text()
    assert targets.validate(bad,1,neg,pins)==labels0
    assert targets.corruptions(bad,neg,pins)==dict(basic=8,swaps=820)
    assert len(labels0)==len(altered)==41
    assert [(i+1,k,pins["mutations"][i])for i,k in enumerate(labels0)]==[
        (int(v['index']),v['change'],v['rejected_type'])for v in altered]
    for i,(row,(n,_))in enumerate(zip(labels,targets.targets().items(),strict=True)):
        assert row['statement']==n and row['signature']==pins['roots'][n] and row['direct']==f'V7Audit.typed{i}'
        f=src/c.loc(row['owner'],'.lean')
        assert c.digest(f)==row['source_sha256']
        assert f.read_text().splitlines()[int(row['line'])-1].startswith("theorem "+n.split('.')[-1]+" ")
    assert (record/'ExprAudit.log').read_text().splitlines()==[
        f"Exact {r['statement']} {r['direct']} {r['owner']}" for r in labels]
    for name,count in [('Assert7',28),('Meaning',6),('EdgeWitness',5)]:
        checks=re.findall(r'(?m)^#print axioms (\S+)',(here/(name+'.lean')).read_text())
        answers=c.reports((record/(name+'.log')).read_text(),checks)
        assert len(answers)==count
        assert (record/(name+'-kernel.log')).read_bytes()==('replaying '+name+'\n').encode()
    print("14 literal types, 41 changed claims, 820 pair swaps, six model checks and five boundary checks passed.",flush=True)
    return labels

def read_outputs(c,base,db):
    folder=base/'reference'
    tab=c.read(folder/'modules.json')
    obj=c.read(folder/'objects.json')
    logs=c.read(folder/'logs.json')
    runtime=c.read(folder/'runtime.json')
    assert set(tab)==set(db['modules'])==set(obj)==set(logs)
    assert runtime['compiler']==db['toolchain'] and runtime['libs']==c.key(db['libraries'])
    assert runtime['plan']==c.INPUT and runtime['root']==c.ROOT and runtime['objects']==c.key(obj)
    assert runtime['input_sha256']==c.key({k:v['sha']for k,v in db['modules'].items()})
    assert runtime['modules']==5707 and runtime['files']==sum(map(len,obj.values()))==5723
    total=0
    for n in db['order']:
        t=tab[n];r=db['modules'][n]
        assert t['source']==r['sha'] and t['flags']==r['flags'] and t['outputs']==obj[n]
        assert set(obj[n])=={c.loc(n,s)for s in r['outputs']}
        assert t['uses']=={d:c.key(tab[d])for d in r['deps']}
        assert type(t['exit'])==int and t['exit']==0 and re.fullmatch('[a-f0-9]{64}',t['ticket'])
        assert hashlib.sha256(logs[n].encode()).hexdigest()==t['log']
        total+=len(c.reports(logs[n],r['checks']))
    assert total==9450
    print(len(obj),"recorded modules,",total,"axiom reports validated.",flush=True)
    return obj,runtime

def replay(c,folder,binding,name):
    result=c.read(folder/'replay.json')
    start=c.read(folder/'start.json')
    assert start['binding']==result['binding']==binding
    assert result['command']==start['command']==['leanchecker','-v','--fresh',name]
    assert result['started']==c.digest(folder/'start.json')
    stats=c.read(folder/'result.json')
    assert stats==result['stats'] and type(stats['exit'])==int and stats['exit']==0
    assert stats['elapsed_ns']/1e9==stats['seconds']>0 and stats['rss_bytes']>0
    assert stats['log']==c.digest(folder/'output.log')
    assert (folder/'output.log').read_bytes()==f'replaying {name} with --fresh\n'.encode()
    print("Validated archived single-root replay",name,stats["seconds"],"s",flush=True)

def versions(c,base,db,obj,rt):
    ref=base/'reference'
    prior=c.read(ref/'first-build.json')
    assert prior['input']==c.digest(base/'variants/first/inputs.json')
    assert prior['mode']=='compositional' and prior['modules']==prior['replay']['covered']==6443
    assert prior['object_files']==6459 and prior['assertions']==9959
    folder=ref/'upper'
    upper=c.read(folder/'built.json')
    name=base/'variants/upper/inputs.json'
    plan=c.read(name)
    assert plan['modules'].items()<=db['modules'].items()
    assert set(c.closure(db,['UpperRim7']))==set(plan['modules'])==set(upper['objects'])
    assert upper['objects'].items()<=obj.items() and upper['checks']==5295
    a=upper['articles']
    profile=c.read(folder/'runtime.json')
    assert a['plan']==profile['plan']==c.digest(name) and a['modules']==a['files']==2384
    assert profile['toolchain']==rt['compiler'] and profile['libraries'].items()<=db['libraries'].items()
    assert a['runtime']==c.key(profile) and not profile['portable']
    assert a['objects']==c.key({k:h for t in upper['objects'].values()for k,h in t.items()})
    replay(c,folder,dict(**a,audit=c.key(upper)),'UpperRim7')
    replay(c,ref/'current',rt,'ArticleRim7')

def visible(g,trace,db,origins,providers):
    """Verify every apparent cross-module edge against actual imported occurrences."""
    order=db['order']
    idx={n:i for i,n in enumerate(order)}
    reach={}
    for n in order:
        reach[n]=1<<idx[n]
        for dep in db['modules'][n]['deps']:reach[n]|=reach[dep]
    seen=set();copies={};different=[];names=[];count=0
    for line in origins.read_text().splitlines():
        kind,*rest=line.split('\t')
        if kind=='module':
            mod,n,*deps=rest
            assert mod not in seen and deps==db['modules'][mod]['deps']
            seen.add(mod)
            count+=int(n)
        else:
            assert kind=='duplicate'
            name,first,other,*profiles=rest
            assert first in seen and other in seen and first!=other and len(profiles)==3
            names.append(name)
            if all(x=='true true true true true true true'for x in profiles):
                homes=copies.setdefault(name,[first])
                assert homes[0]==first and other not in homes
                homes.append(other)
            else:
                assert name.endswith('.eq_def') and name not in g.numbers
                different.append(name)
    assert len(seen)==5707 and count==1193220 and len(different)==3
    assert len(names)==73 and len(set(names))==64
    expected=set()
    # Check tags as well as dependency names. Visibility follows the local import closure.
    with trace.open(encoding="utf-8") as data:
        for line in data:
            mod,_,source,*edges=line.rstrip('\n').split('\t')
            valid=reach[mod]
            for word in edges:
                name=word[1:]
                owner=g.owner[g.numbers[name]]
                if valid>>owner&1:continue
                homes=copies[name]
                assert homes[0]==order[owner]
                match,=[x for x in homes if valid>>idx[x]&1]
                expected.add((source,mod,word[0],name,homes[0],match,'local'if mod==match else 'import'))
    assert len(expected)==len(providers)==37
    assert expected=={tuple(r.values())for r in providers}
    assert len({r[3]for r in expected})==22
    print("37 references to 22 repeated equation lemmas resolved inside the imports.",flush=True)

def reachable(g,labels,modules,trace,obj):
    """Propagate all 14 labels through the actual edges, once in each mode."""
    data={row['module']:row for row in modules}
    assert set(data)==set(g.owned) and len(data)==len(modules)
    kinds=bytearray(len(g.names))
    with trace.open(encoding="utf-8")as f:
        for line in f:
            _,k,n,*_=line.split('\t',3)
            kinds[g.numbers[n.rstrip('\n')]]=int(k=='thm')
    mask=(1<<31)-1
    def marks(body):
        seen=[0]*len(g.names)
        todo=[]
        for i,v in enumerate(labels):
            start=g.numbers[v['statement']]
            seen[start]|=1<<i
            todo.append(start)
        while todo:
            x=todo.pop();bits=seen[x]
            for pos in range(g.offset[x],g.end[x]):
                j=g.dest[pos]
                if body and j>mask:continue
                j&=mask
                update=bits|seen[j]
                if update!=seen[j]:
                    seen[j]=update
                    todo.append(j)
        return seen
    used=marks(True); total=marks(False)
    owners=[0]*len(g.owned)
    for k,bits in enumerate(used):owners[g.owner[k]]|=bits
    def sums(values):
        hist=Counter(values)
        return [sum(num for bits,num in hist.items()if bits&(1<<i))for i in range(len(labels))]
    counts,allrefs,thms,local=map(sums,[used,total,(bits for i,bits in enumerate(used)if kinds[i]),owners])
    for i,r in enumerate(labels):
        term=r['statement']; mod=r['owner'];bit=1<<i
        assert g.owned[g.owner[g.numbers[term]]]==mod
        assert r['object_sha256']==obj[mod][mod+'.olean']
        assert all(int(data[n][term])==int(bool(owners[j]&bit))for j,n in enumerate(g.owned))
        assert [counts[i],allrefs[i]-counts[i],thms[i],local[i]]==[int(r[k])for k in
            ('with_body','via_type_or_structure_only','theorems','owners')],term
        for side in ('lower','upper'):
            assert bool(used[g.numbers['EdenArticle7.'+side]]&bit)==bool(int(r[side]))
    print("All 14 closures and the module incidence matrix agree.",flush=True)

def network(c,base,db,src,record,trace,labels,obj):
    folder=base/'reference'
    report=c.read(folder/'graph.json')
    roots=c.read(here/'anchors.json')
    assert report['roots']==c.digest(here/'anchors.json') and report['exporter']==c.digest(here/'Trace7.lean')
    script=(here/'Trace7.lean').read_text()
    assert re.findall(r'(?m)^#print axioms (\S+)',script)==roots
    assert script.split('#inspectEden "owned.txt" "proof.tsv" ')[1].splitlines()[0].split()==roots
    assert report['inventory']==c.digest(folder/'inventory.json')
    assert report['plan']==c.INPUT and report['root']==db['root']
    assert (record/'owned.txt').read_text().splitlines()==db['order']
    log=(record/'Trace7.log').read_text()
    assert len(c.reports(log,roots))==76 and log.startswith('Checked local closure of 1062631 declarations\n')
    assert coverage.inventory(src,db['modules'])==c.read(folder/'inventory.json')
    graph,facts=flow.inspect(trace,db,roots,src)
    assert facts==report['summary']
    print('Body edges to both certificates confirmed.',facts['lower'],facts['upper'],flush=True)
    visible(graph,trace,db,record/'origins.tsv',rows(folder/'providers.csv'))
    reachable(graph,labels,rows(folder/'modules.csv'),trace,obj)

def unpack(c,base,folder):
    archive=base/'reference'
    report=c.read(archive/'graph.json')
    name=folder/'proof.tsv'
    with gzip.open(archive/'proof.tsv.gz','rb')as data,name.open('xb')as out:
        shutil.copyfileobj(data,out,1<<20)
    assert name.stat().st_size==report['bytes'] and c.digest(name)==report['sha256']
    return name

def reference(c,base,db):
    assert c.ROOT=='ArticleRim7'
    obj,rt=read_outputs(c,base,db)
    versions(c,base,db,obj,rt)
    labels=exact(c,base,base/'src',base/'reference')
    with tempfile.TemporaryDirectory(prefix='eden-records-')as home:
        trace=unpack(c,base,Path(home).resolve())
        network(c,base,db,base/'src',base/'reference',trace,labels,obj)
    print("Archived records verified. No new Lean process was started.",flush=True)
