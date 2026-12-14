"""Assemble the two refinements with exactly one object per imported module.

Every common object is checked against both dependency trees. No private
copy of a precompiled proof is supplied with this extension.
"""
from pathlib import Path
import collections,hashlib,time,sys,os,re,subprocess as sp,shutil,json
if not __debug__:raise SystemExit('Run Python without optimization flags.')
D=Path(__file__).parent.resolve()
def load(p):return json.loads(Path(p).read_text())
def sha(p):
    with open(p,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def write(f,obj):
    data=json.dumps(obj,indent=2,sort_keys=True)+'\n'
    if f.exists():assert f.read_text()==data,f
    else:f.write_text(data)
def rel(m,suffix='.olean'):return Path(*m.split('.')).with_suffix(suffix)
def refs(t):
    return [s for s in re.findall(r'^(?:(?:public|meta) )*import\s+(\S+)',t,re.M)
            if s.split('.')[0]not in ('Lean','Std','Init','Mathlib','Batteries','Qq','Aesop')]
def closure(g,roots):
    stack=list(roots);seen=set()
    while stack:
        m=stack.pop()
        if m not in seen:
            seen.add(m);stack.extend(g[m])
    return seen
def main(kit,lower,upper,output,mode):
    assert mode in ('full','lower','core')
    env=dict(os.environ,GIT_OPTIONAL_LOCKS='0',ORX_NO_UPDATE_CHECK='1')
    exe=Path(env['EDEN_LEAN_BIN']).resolve()/'lean'
    project=Path(env['EDEN_PROJECT']).resolve()
    A=kit/'work/wide/proof'
    K=kit/'eden-lower-kernel/work'
    target=output/'modules';imports=output/'imports'
    if output.is_symlink()or output.resolve()!=output:raise ValueError('Provide a dedicated work directory.')
    whitelist={'PeakMargin','PeakLog','PeakStop','PeakTransfer','PeakAxis','PeakClosed','TheoremThree','TheoremAudit'}
    for f in (imports,target):
        assert not f.is_symlink()and f.resolve()==f
        f.mkdir(exist_ok=True,parents=True)
    for f in target.rglob('*'):
        assert f.parent==target and f.is_file()and not f.is_symlink()and f.stem in whitelist and f.suffix in ('.lean','.olean','.log'),f
    for f in imports.rglob('*'):
        if f.is_dir():assert not f.is_symlink()
        else:assert f.is_symlink(),f
    env.pop('LEAN_PATH',None)
    pin=lower/'source/lake-manifest.json'
    assert sha(pin)==sha(K/'source/lake-manifest.json')=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
    cfg=load(pin);libs=[]
    for dep in cfg['packages']:
        repo=project/cfg['packagesDir']/dep['name']
        assert sp.check_output(['git','-C',repo,'rev-parse','HEAD'],text=True,env=env).strip()==dep['rev']
        assert not sp.check_output(['git','-C',repo,'status','--porcelain','-uno'],text=True,env=env).strip()
        libs.append((repo/'.lake/build/lib/lean').resolve())
    assert len(libs)==9
    ver=sp.check_output([exe,'--version'],text=True,env=env).strip()
    assert 'version 4.33.1,'in ver and ver==load(K/'audit/index.json')['lean']
    env['LEAN_PATH']=os.pathsep.join(map(str,[target,imports,*libs]))
    objects={};graph={};meta={};dupes=[]
    def record(m,location,path,object_sha,deps):
        assert sha(path)==object_sha,(m,location)
        if m in objects:
            assert objects[m]['object']==object_sha and set(graph[m])==set(deps),(m,graph[m],deps)
            if path.with_suffix('.lean').exists():assert sha(path.with_suffix('.lean'))==sha(meta[m].with_suffix('.lean')),m
            dupes.append(m)
            return
        objects[m]=dict(origin=location,object=object_sha)
        graph[m]=deps
        meta[m]=path
        link=imports/rel(m)
        link.parent.mkdir(parents=True,exist_ok=True)
        for suf in ('.olean','.olean.server','.olean.private','.ir','.ir.sig'):
            item=path.with_suffix(suf)
            if not item.is_file():continue
            alias=link.with_suffix(suf)
            if alias.exists():assert alias.resolve()==item.resolve(),alias
            else:alias.symlink_to(item.resolve())
    dirs=[A/'math',A/'checked',A/'common',A.parent/'core/sectors',K/'build']
    cfg=load(lower/'closure.json')['modules']
    g={m:v['deps']for m,v in cfg.items()}
    select=closure(g,['QScan' if mode=='core'else 'QuinnResult'])
    index=load(lower/'audit/index.json')['modules']if mode!='core'else None
    for m in sorted(select):
        rec=lower/'audit'/(m+'.json')
        row=load(rec)
        if index:assert index[m]==sha(rec),m
        spec=row['key']
        assert spec['lean']==ver and spec['inputs']==cfg[m]
        assert spec['imports']=={k:sha(lower/'audit'/(k+'.json'))for k in g[m]},m
        src=lower/'source'/('Flat.lean'if 'number'in cfg[m]else rel(m,'.lean'))
        assert cfg[m]['source']==sha(src),m
        if 'number'in cfg[m]:assert cfg[m]['bytes']==sha(lower/'inputs'/(cfg[m]['number']+'.bin'))
        assert row['log']==sha(lower/'audit'/(m+'.log'))
        record(m,'lower',lower/'build'/rel(m),row['object'],g[m])
    print('Bound unambiguous six-level dependencies',len(select),flush=True)
    if mode=='full':
        old=load(upper/'prior-upper.json')['objects']
        nxt=load(upper/'supplement.json')
        assert len(old)==1803 and nxt['prior']==sha(upper/'prior-upper.json')
        assert load(upper/'checked.json')['supplement']==sha(upper/'supplement.json')
        for m,v in sorted(old.items()):
            ps=[d/rel(m) for d in dirs if (d/rel(m)).exists()]
            assert len(ps)==1 or(m=='WideOps'and len(ps)==2 and sha(ps[0])==sha(ps[1])),m
            record(m,'first release',ps[0],v['object'],v['imports'])
        for m,v in sorted(nxt['objects'].items()):
            assert sha(upper/rel(m,'.json'))==v['record']
            assert sha(upper/rel(m,'.lean'))==v['source']
            record(m,'upper',upper/rel(m),v['object'],v['imports'])
        assert not set(['PaperLower','PaperBounds'])&objects.keys()
        print('Matched both dependency closures, common objects',len(dupes),flush=True)
    for f in imports.rglob('*'):
        if f.is_file():
            assert any(f.name.endswith(x)for x in ('.olean','.olean.server','.olean.private','.ir','.ir.sig')),f
            n='.'.join(f.relative_to(imports).parts[:-1]+(f.name.split('.')[0],))
            assert n in meta and f.resolve()==meta[n].with_name(f.name).resolve(),f
    assert set(imports.rglob('*.olean'))=={imports/rel(m) for m in objects}
    opts=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
    def build(m):
        src=D/'src'/rel(m,'.lean')
        t=src.read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide|unsafe|run_tac|ofReduceBool)\b',t)
        graph[m]=refs(t)
        path=target/src.name
        if path.exists():assert sha(path)==sha(src)
        else:shutil.copyfile(src,path)
        need={meta[k].resolve()for k in graph[m]}
        found={Path(n).resolve()for n in sp.check_output([exe,'--deps',path.name],env=env,cwd=target,text=True).splitlines()}
        assert {f for f in found if not any(f.is_relative_to(a)for a in [exe.parent.parent/'lib/lean',*libs])}==need,m
        obj=path.with_suffix('.olean')
        start=time.monotonic()
        for attempt in range(3):
            run=sp.run(['nice','-n','7',exe,*opts,'-o',obj.name,path.name],env=env,cwd=target,text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
            if not (run.returncode and '.olean'in run.stdout and 'Interrupted system call'in run.stdout):break
        log=path.with_suffix('.log');s=run.stdout;log.write_text(s)
        if run.returncode or any(k in s for k in ('error:','sorryAx','ofReduceBool','declaration uses')):
            print(run.returncode,s[:1800],s[-190:],flush=True);raise RuntimeError(m)
        names=[]
        for line in s.splitlines():
            if line.startswith("'")and 'axiom'in line:
                hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
                assert hit,line
                assert not hit[2]or set(hit[2].split(', '))<={'Classical.choice','Quot.sound','propext'},line
                names.append(hit[1])
        assert collections.Counter(names)==collections.Counter(re.findall(r'^#print axioms (\S+)',t,re.M)),m
        objects[m]=dict(origin='joint',object=sha(obj),log=sha(log),source=sha(src),reports=names)
        meta[m]=obj
        print('PASS',m,round(time.monotonic()-start,2),'seconds',len(names),'axiom reports',flush=True)
    for m in ['PeakMargin','PeakLog','PeakStop','PeakTransfer','PeakAxis']:build(m)
    if mode!='core':build('PeakClosed')
    if mode=='full':
        for m in ['TheoremThree','TheoremAudit']:build(m)
        result=(target/'TheoremAudit.log').read_text()
        assert all(w in result for w in ('EdenRevision.strong :','∃!','expMeasure 1','Measure.infinitePi','pathCost',
            'displacement','atTop','384334085775197 / 1000000000000000','1739813255 / 4000000043','434953309074252 / 1000000000000000'))
        reports=objects['TheoremAudit']['reports']
        assert len(set(reports))==len(reports) and set(reports)=={'EdenRevision.million_mean','Quinn7463.checked',
            'Quinn7463.same','EdenRevision.sharp_lower','Tight.upper','EdenRevision.interval',
            'EdenRevision.decimal_interval','EdenRevision.strong'}
        assert closure(graph,['TheoremAudit','ImprovedAudit'])==graph.keys()
        print(result)
    write(output/'join.json',dict(lean=ver,mode=mode,objects=objects,graph=graph,common=sorted(dupes)))
    print('PASS',mode,len(objects),'distinct modules',flush=True)
if __name__=='__main__':
    args=[Path(a).absolute()for a in sys.argv[1:5]]
    assert all(f.resolve()==f for f in args)
    main(*args,sys.argv[5])
