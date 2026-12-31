"""Integrity and optional reconstruction of the local distance proof."""
import sys,hashlib,json,importlib.util,re
from pathlib import Path
if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB -S")
root=Path(__file__).resolve().parent
def digest(x):
    assert x.is_file()and x.resolve()==x,x
    return hashlib.sha256(x.read_bytes()).hexdigest()
def create(p,b):
    assert not p.exists() and not p.is_symlink(),p
    p.parent.mkdir(parents=True,exist_ok=True)
    with p.open("xb")as f:f.write(b)
    assert p.read_bytes()==b
def verify():
    paths={}
    for line in (root/'SHA256SUMS').read_text().splitlines():
        h,f=line.split('  ',1)
        assert f not in paths and not Path(f).is_absolute()and '..' not in Path(f).parts
        paths[f]=h
    assert all(not f.is_symlink()for f in root.rglob('*'))
    got={str(f.relative_to(root)):digest(f) for f in root.rglob('*') if f.is_file()and f.name!='SHA256SUMS'}
    assert paths==got
    spec=importlib.util.spec_from_file_location('driver',root/'check.py')
    driver=importlib.util.module_from_spec(spec);spec.loader.exec_module(driver)
    data=driver.load(root)
    read,key=driver.read,driver.key
    src={}
    note=b'-- Eden FPP. Modified compatibility port for Lean 4.33.1. See rebuild/ATTRIBUTION.md.\n'
    for m in data['order']:
        where=driver.loc(m,'.lean')
        b=(root/'sources'/where).read_bytes()
        if m.startswith('AhlbergHoffman.'):
            assert b.startswith(note)
            b=b[len(note):]
        assert hashlib.sha256(b).hexdigest()==data['modules'][m]['sha']
        src[where]=b
    assert len(src)==117
    d=root/'record'
    files={};records={};answers=0
    info=read(d/'runtime.json')
    assert info['toolchain']==data['toolchain'] and info['libraries']==data['libraries']
    begin=read(d/'start.json')
    assert begin['initial_objects']==0 and begin['plan']==driver.INPUT and begin['runtime']==key(info)
    for m in data['order']:
        spec=data['modules'][m]
        meta=read(d/'accepted'/(m+'.json'));log=d/'accepted'/(m+'.log')
        assert meta['name']==m and meta['exit']==0 and meta['source']==spec['sha']
        assert meta['flags']==spec['flags']and meta['runtime']==key(info)
        assert digest(log)==meta['log']
        assert meta['uses']=={k:key(records[k])for k in spec['deps']}
        assert set(meta['outputs'])=={driver.loc(m,e)for e in spec['outputs']}
        assert all(re.fullmatch('[0-9a-f]{64}',v)for v in meta['outputs'].values())
        assert driver.reports(log.read_text(),spec['checks'])==meta['answers']
        assert files.keys().isdisjoint(meta['outputs'])
        records[m]=meta;files.update(meta['outputs']);answers+=len(meta['answers'])
    assert records['DistanceTheorem']['answers'][0]==['EdenDistance.uniform_theorem',['propext','Classical.choice','Quot.sound']]
    r=read(d/'replay.json');start=read(d/'fresh-start.json')
    assert r['command']==start['command']==['leanchecker','-v','--fresh',driver.ROOT]
    assert start['binding']==r['binding']==dict(audit=dict(source=driver.INPUT,root=driver.ROOT,kernel=True),modules=len(src),plan=driver.INPUT,files=len(files),objects=key(files),records=key(records),runtime=key(info))
    assert r['stats']['exit']==0 and r['started']==digest(d/'fresh-start.json')
    assert r['stats']==read(d/'fresh-result.json') and r['stats']['log']==digest(d/'fresh.log')
    assert (d/'fresh.log').read_bytes()==b'replaying Chronology7 with --fresh\n'
    test=driver.reports((d/'statement.log').read_text())
    assert test==[['ClockStatement.audited',['propext','Classical.choice','Quot.sound']]]
    ax=['propext','Classical.choice','Quot.sound']
    assert records['ChoiceTheorem7']['answers']==[['V7Choice.all_distances',ax]]
    assert answers==250 and len(files)==133
    assert records["Chronology7"]["answers"]==[["V7Front.complete",ax]]
    assert driver.reports((d/'trace.log').read_text())==[[q,ax] for q in ['V7Front.complete', 'V7Front.nearest', 'V7Front.without_inputs', 'V7Front.growing', 'V7Front.Test.no_monotonicity', 'V7Choice.all_distances', 'V7Choice.observed']]
    assert (root/'checks/owned.txt').read_text().splitlines()==data['order']
    trace={}
    for line in (d/'proof.tsv').read_text().splitlines():
        mod,kind,name,*deps=line.split(chr(9))
        assert name not in trace and mod in data['modules'] and kind in ('thm','def','inductive','ctor','rec','nat','opaque')
        assert all(t[0] in 'BVTS' for t in deps)
        trace[name]=deps
    assert len(trace)==read(d/'summary.json')['declarations']
    assert all(z[1:]in trace for q in trace.values()for z in q)
    def seen(roots,tags):
        todo=list(roots);allnames=set()
        while todo:
            n=todo.pop()
            if n in allnames:continue
            allnames.add(n)
            todo.extend(t[1:] for t in trace[n]if t[0]in tags)
        return allnames
    anchor=['V7Front.complete', 'V7Front.nearest', 'V7Front.without_inputs', 'V7Front.growing', 'V7Front.Test.no_monotonicity', 'V7Choice.all_distances', 'V7Choice.observed']
    assert seen(anchor,'BVTS')==set(trace)
    needed={'IndependentAxis.graph','IndependentAxis.law','IndependentAxis.passage','IndependentAxis.line',
        'V7Choice.simultaneous_choices','EdenDistance.explicit_band','EdenDistance.baseline'}
    for goal in anchor[-2:]+anchor[:1]:
        names=seen([goal],'BV')
        assert needed<=names
        assert not any(n.startswith(('EdenQuad.','EdenUpper1329.','V7Anytime.lowerRate','V7Anytime.upperRate')) for n in names)
    assert {'V7Meaning.mean_infimum','V7Formula.as_printed','EdenDistance.centered_ae','IndependentAxis.identify'}<=seen(anchor[:1],'BV')
    names=seen(anchor[:1],'BV')
    must={'IndependentAxis.cost','V7Front.proper','V7Front.nearest','V7Front.cross','V7Front.strictly',
          'V7Front.line_attained','V7Front.inverse','V7Front.grid','V7Front.spatial','V7Front.shared',
          'V7Front.nested','V7Front.without_inputs','V7Choice.all_distances','V7Front.feasible'}
    assert must<=names and 'V7Front.Test.no_monotonicity' not in names
    assert len(names)==1245 and len(trace)==1266
    print(f'OK. {len(src)} modules, {len(files)} object files recorded, {answers} axiom reports, fresh replay record and independent statement.')
    print('This verifies the saved record. Use the build instructions to replay the proof yourself.')
    return src
if __name__=='__main__':
    assert len(sys.argv)==1 or len(sys.argv)==3 and sys.argv[1]=='prepare'
    src=verify()
    if len(sys.argv)>1:
        out=Path(sys.argv[2]).absolute()
        assert out.resolve()==out and not out.exists()and not out.is_relative_to(root)
        for name in ('check.py','inputs.json','lean-toolchain','lake-manifest.json'):
            create(out/name,(root/name).read_bytes())
        for f,b in src.items():create(out/'src'/f,b)
        print('Created',out)
