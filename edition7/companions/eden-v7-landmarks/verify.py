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
    assert (d/'fresh.log').read_bytes()==b'replaying Landmark7 with --fresh\n'
    assert answers==270 and len(files)==133
    assert [v[0]for v in records['Landmark7']['answers']]==[
        'Scheduled7.forty_one','Scheduled7.without_inputs','Scheduled7.twenty_three','Scheduled7.readings']
    assert all(set(a)==driver.AX for _,a in records['Landmark7']['answers'])
    sys.path.insert(0,str(root))
    import review
    assert Path(review.__file__)==root/'review.py' and digest(root/'check.py')==review.driver
    assert driver.INPUT==review.pins
    before=read(d/'checks/start.json')
    assert before['binding']==r['binding']
    assert before['sources']=={p.name:digest(p)for p in (root/'checks').iterdir()}
    assert (root/'checks/owned.txt').read_text().splitlines()==data['order']
    trace=read(d/'checks/graph.json')
    assert trace==review.read_graph(d/'checks/proof.tsv',data['order'])
    for test,count in [('StatementMarks',3),('TraceMarks',7),('WrongMarks',0),('UseMarks',5),('AllRates7',1)]:
        c=read(d/'checks'/(test+'.json'))
        out=d/'checks'/(test+'.log')
        raw=out.read_text()
        assert c['source']==digest(root/'checks'/(test+'.lean'))and c['log']==digest(out)
        if count==0:
            assert c['exit']==1 and raw.count('error:')==11
            assert re.findall(r'(?m)^WrongMarks\.lean:(\d+):\d+: error: Type mismatch$',raw)==[
               '8','10','16','19','21','22','23','24','27','29','32']
            assert not re.search('(?i)PANIC|sorryAx|warning|heartbeat|failed',raw)
            continue
        expected=re.findall(r'(?m)^#print axioms (\S+)',(root/'checks'/(test+'.lean')).read_text())
        assert c['exit']==0 and len(driver.reports(raw,expected))==count
        if test=='TraceMarks':
            assert c['data']==digest(d/'checks/proof.tsv')
            continue
        k=read(d/'checks'/(test+'-checker.json'))
        output=d/'checks'/(test+'-checker.log')
        assert k['exit']==0 and k['log']==digest(output)
        assert output.read_text()=='replaying '+test+'\n'
    sha=read(root/'checks/shared.json')
    main=read(d/'checks/main.json')
    assert len(sha['shared'])==103 and main['shared']==key(sha['shared'])
    assert main['objects']==sha['identity']and main['main']==sha['main']==review.traditional
    assert all(data['modules'][n]['sha']==x for n,x in sha['shared'].items())
    import subprocess as sp
    docs=root/'data'
    for args,target in [(['landmarks.py'],'witnesses.json'),(['check.py','--compare'],'comparison.json')]:
        assert sp.check_output([sys.executable,'-IB','-S',*args],cwd=docs)==(docs/target).read_bytes()
    assert sp.check_output([sys.executable,'-IB','-S','make_rows.py'],cwd=docs)==src['MarkRows7.lean']
    print('Verified reference files, 270 reports, the trace, numerical inputs and 11 altered types.')
    print('The stored replay covers Landmark7. UseMarks uses the v7 article imports.')
    print('This file check does not run the Lean kernel.')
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
