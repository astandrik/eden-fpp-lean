"""Offline source, build, audit and replay gates for Eden FPP v5. Python 3.12, no install or network action."""
import argparse,concurrent.futures as cf,datetime as dt,fcntl,hashlib,json,math,os,re,subprocess as sp,sys,tempfile,time
from pathlib import Path as P
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.version_info[:2]==(3,12)):
    raise SystemExit('Run with python3.12 -IB, without -O')
D=P(__file__).resolve().parent; W=D/'work'; SRC=W/'src'; OBJ=W/'obj'; REC=W/'accepted'; TMP=W/'attempts'
PUBLIC='ArticleV5';CHECK='leanchecker';ARGS=['-v','--fresh',PUBLIC]
MARK=b'replaying ArticleV5 with --fresh\n'
unsafe=re.compile(r'\b(sorry|admit|sorryAx|native_decide|axiom|ofReduceBool|ofReduceNat|run_tac|unsafe|implemented_by|extern|initialize|run_cmd|macro|elab|IO|skipKernelTC)\b|#eval|#run|[\x00-\x08\u200b\u202a-\u202e\u2066-\u2069]')
def H(b):return hashlib.sha256(b).hexdigest()
def key(v):return H(json.dumps(v,sort_keys=True).encode())
def now():return dt.datetime.now(dt.UTC).isoformat(timespec='seconds')
def sha(f):
    assert f.is_file() and f.resolve()==f,f
    with f.open('rb')as g:return hashlib.file_digest(g,'sha256').hexdigest()
def path(n,e):
    assert re.fullmatch(r'[A-Za-z_][\w.]*(?:[\w])?',n)and '..'not in n
    return n.replace('.','/')+e
def read(f):return json.loads(f.read_bytes())
def save(f,v):
    with f.open('x')as g:json.dump(v,g,indent=1,sort_keys=True);g.write('\n')
def inventory(d,outer=False):
    files={}
    for f in d.rglob('*'):
        assert not f.is_symlink(),f
        if outer and (f==D/'SHA256SUMS'or f.is_relative_to(W)):continue
        if not f.is_dir():files[f.relative_to(d).as_posix()]=sha(f)
    return files
def package():
    expected={}
    for line in (D/'SHA256SUMS').read_text().splitlines():
        code,k=line.split('  ',1)
        assert re.fullmatch('[0-9a-f]{64}',code)and k not in expected
        assert '..'not in P(k).parts and not P(k).is_absolute()and P(k).parts[0]!='work'
        expected[k]=code
    actual=inventory(D,True)
    assert actual==expected,('package mismatch',sorted(actual.keys()^expected.keys())[:5],sorted(k for k in actual.keys()&expected.keys()if actual[k]!=expected[k])[:5])
    inp=read(D/'inputs.json')
    assert inp['root']==PUBLIC and len(inp['modules'])==585
    assert len(inp['objects'])==601 and inp['fingerprint']==key(inp['objects'])
    assert len(inp['libraries'])==91
    assert len(inp['order'])==585 and set(inp['order'])==set(inp['modules'])
    old=set();outside=set();outputs=set()
    for k in inp['order']:
        row=inp['modules'][k]
        assert set(row['deps'])<=old and len(row['deps'])==len(set(row['deps']))
        assert row['flags'] in (['-j1','-DElab.async=false','-DwarningAsError=true'],['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-DwarningAsError=true'])
        assert row['outputs'] in (['.olean'],['.olean','.olean.private','.olean.server','.ir','.ir.sig'])
        outputs.update(path(k,e) for e in row['outputs'])
        outside.update(row['external']);old.add(k)
    assert outputs==inp['objects'].keys() and outside==inp['libraries'].keys()
    root=set();todo=[PUBLIC]
    while todo:
        n=todo.pop()
        if n not in root:root.add(n);todo.extend(inp['modules'][n]['deps'])
    assert root==old
    assert sum(len(v['deps']) for v in inp['modules'].values())==1499
    print('PASS package, 585 modules and 1499 local import edges',flush=True)
    return inp
def controls():
    if str(D/'checks') not in sys.path:sys.path.insert(0,str(D/'checks'))
    import verify_goals as test
    for mod in (test,test.c,test.routes):assert P(mod.__file__).parent==D/'checks'
    return test
def tree(data):
    sources=inventory(SRC);mods=data['modules'];out={}
    for n in data['order']:
        record=mods[n];name=path(n,'.lean');f=SRC/name
        assert sources[name]==record['sha'],('source hash',name)
        t=f.read_text()
        if n=='Final13':
            assert t.count('No log or foreign code is used as an axiom.')==1
            t=t.replace('No log or foreign code is used as an axiom.','')
        assert not unsafe.search(t),name
        seen=re.findall(r'(?m)^(?:public |private |meta )?import\s+([a-zA-Z0-9_.]+)\s*$',t)
        assert [k for k in seen if k in mods]==record['deps'],('local imports',name)
        assert [k for k in seen if k not in mods]==record['external'],('external imports',name)
        assert bool(re.search(r'(?m)^module\s*$',t))==(len(record['outputs'])>1),name
        out[name]=sources[name]
    assert out==sources
    print('PASS full reconstructed source closure including notices and licensed ports',flush=True)
def prepare(data,axial):
    if axial is not None:
        archive=P(axial).resolve(strict=True)
        assert sha(archive)=='99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7','wrong upstream archive'
    if not SRC.exists():
        assert axial is not None,'provide --axial with the s-d-h release ZIP'
        sp.run([sys.executable,'-IB',D/'rebuild/reconstruct.py','--axial',P(axial).resolve(),
                '--src',D/'src','--out',SRC],cwd=D,check=True)
    tree(data)
def run(cmd,env,cwd,log):
    before=now()
    with log.open('xb')as out:
        clock=time.time_ns();start=time.perf_counter_ns()
        p=sp.Popen(cmd,cwd=cwd,env=env,stdout=out,stderr=sp.STDOUT)
        pid,status,u=os.wait4(p.pid,0)
        elapsed=time.perf_counter_ns()-start;wall=time.time_ns()-clock
        assert pid==p.pid and min(elapsed,wall)>0
        p.returncode=os.waitstatus_to_exitcode(status)
    return dict(exit=p.returncode,elapsed_ns=elapsed,wall_clock_ns=wall,seconds=elapsed/1e9,
         cpu=u.ru_utime+u.ru_stime,rss=u.ru_maxrss,log=sha(log),start=before,stop=now())
def pressure():
    if sys.platform!='darwin':return None
    return int(sp.check_output(['/usr/sbin/sysctl','-n','kern.memorystatus_vm_pressure_level']))
def program(n):return W/'accepted'/(n+'.json')
def tools(data,portable):
    bins=P(os.environ['EDEN_LEAN_BIN']).resolve()
    proj=P(os.environ['EDEN_PROJECT']).resolve()
    assert bins.is_dir() and proj.is_dir()
    core=data['toolchain']
    config=read(D/'lake-manifest.json')
    assert len(config['packages'])==9 and (D/'lean-toolchain').read_text().strip()=='leanprover/lean4:v4.33.1'
    libs=[]
    env=dict(HOME=os.environ['HOME'],TMPDIR=str(W/'tmp'),PATH=str(bins)+':/usr/bin:/bin',TZ='UTC',LC_ALL='C',LEAN_NUM_THREADS='1')
    for mod in config['packages']:
        p=(proj/config['packagesDir']/mod['name']).resolve()
        def git(*args):
            return sp.check_output(['git','-C',p,*args],text=True,env={**env,'GIT_OPTIONAL_LOCKS':'0','GIT_NO_LAZY_FETCH':'1'}).strip()
        assert git('rev-parse','HEAD')==mod['rev']and not git('status','--porcelain','-uno'),mod['name']
        lib=p/'.lake/build/lib/lean'
        if lib.is_dir():libs.append(lib)
        else:assert mod['name']=='Cli'
    version=sp.check_output([bins/'lean','--version'],env=env,text=True).strip()
    assert 'version 4.33.1,'in version and '819816b2e0a3bf405af45ae5c7af2491d8f5bee6'in version
    tool=dict(lean=sha((bins/'lean').resolve()),checker=sha((bins/CHECK).resolve()),version=version)
    roots=[*libs,bins.parent/'lib/lean'];outside={}
    for m in data['modules']:
        assert not any((r/path(m,'.olean')).exists()for r in roots),('shadowed local module',m)
    for n in data['libraries']:
        found=[r/path(n,'.olean')for r in roots if (r/path(n,'.olean')).is_file()]
        assert len(found)==1,n
        outside[n]=sha(found[0].resolve())
    profile=dict(toolchain=tool,libraries=outside,portable=portable,plan=sha(D/'inputs.json'))
    if not portable:
        assert core==tool and outside==data['libraries'],'use the pinned binaries, or explicitly select --portable for a separately built toolchain'
    else:print('Portable mode. Exact toolchain revision and source pins, local binary fingerprints.',flush=True)
    profilepath=W/'runtime.json'
    if not profilepath.exists():save(profilepath,profile)
    assert profile==read(profilepath),'runtime changed'
    env['LEAN_PATH']=os.pathsep.join(map(str,[OBJ,*libs]))
    return bins,env,profile
def trial(label):return P(tempfile.mkdtemp(prefix=label+'-',dir=TMP))
def check_record(data,profile,records,k):
    m=data['modules'][k]
    result=read(program(k))
    assert result['name']==k and type(result['exit']) is int and result['exit']==0 and result['runtime']==key(profile)
    assert result['source']==m['sha']==sha(SRC/path(k,'.lean'))
    assert result['uses']=={dep:key(records[dep])for dep in m['deps']}
    assert result['flags']==m['flags']
    log=REC/(k+'.log')
    assert result['log']==m['log']==sha(log),('changed log',k)
    assert controls().reports(log.read_text())==m['answers'],k
    actual={path(k,e):sha(OBJ/path(k,e))for e in m['outputs']}
    assert result['outputs']==actual
    if not profile['portable']:assert actual=={f:data['objects'][f]for f in actual},('object mismatch',k)
    records[k]=result
def collect(data,profile,full):
    records={}
    for k in data['order']:
        if program(k).exists():check_record(data,profile,records,k)
        else:assert not full and not (REC/(k+'.log')).exists(),('missing module',k)
    expected={f:v for entry in records.values()for f,v in entry['outputs'].items()}
    assert inventory(OBJ)==expected,'extra object or changed proof body'
    assert {p.name for p in REC.iterdir()}=={k+e for k in records for e in ('.json','.log')}
    if full:
        assert len(records)==585 and len(expected)==601
        if not profile['portable']:assert expected==data['objects']
    return records,expected
def compile_one(k,data,bins,env,profile,records):
    m=data['modules'][k]
    a=trial(k);target=a/'unit.olean';log=a/'stdout.log'
    refs={i:key(records[i])for i in m['deps']}
    def intact():
        assert sha(SRC/path(k,'.lean'))==m['sha']
        for i in m['deps']:
            for f,v in records[i]['outputs'].items():assert sha(OBJ/f)==v
    intact()
    result=run([bins/'lean',*m['flags'],'-o',target,path(k,'.lean')],env,SRC,log)
    save(a/'stats.json',result)
    if result['exit']or result['log']!=m['log']:
        raise ValueError((k,a,log.read_text()[:640]))
    intact()
    assert controls().reports(log.read_text())==m['answers']
    expected={path(k,e):sha(target.with_suffix(e))for e in m['outputs']}
    if not profile['portable']:
        assert all(data['objects'][f]==u for f,u in expected.items()),('non-reproduced compiler output',k)
    assert set(v.name for v in a.iterdir())=={'unit'+e for e in m['outputs']}|{'stats.json','stdout.log'}
    for ext in m['outputs']:
        f=OBJ/path(k,ext);f.parent.mkdir(exist_ok=True,parents=True);assert not f.exists()
        target.with_suffix(ext).rename(f)
    log.rename(REC/(k+'.log'))
    result.update(name=k,source=m['sha'],uses=refs,flags=m['flags'],runtime=key(profile),outputs=expected)
    save(program(k),result)
    print('COMPILED',k,round(result['seconds'],3),result['rss'],flush=True)
def build(data,bins,env,profile,jobs):
    before=now();utc_clock=time.time_ns();start=time.perf_counter_ns()
    records,_=collect(data,profile,False)
    count=len(records)
    if profile['portable']:assert count==0,'portable mode always needs a clean build'
    print('Building',len(data['order'])-count,'source modules.',flush=True)
    task={};failed=None
    def heavy(k):
        return k.startswith('BandFanAt') and 112<=int(k[9:])<=368 or re.fullmatch('JoinRows01[DEF]',k)
    with cf.ThreadPoolExecutor(jobs)as pool:
        while True:
            cap=1 if pressure()not in (None,1)else jobs
            if not failed:
                for k in data['order']:
                    if len(task)>=cap:break
                    if k in records or k in task or not all(i in records for i in data['modules'][k]['deps']):continue
                    if heavy(k)and any(heavy(i)for i in task):continue
                    task[k]=pool.submit(compile_one,k,data,bins,env,profile,records)
            if not task:break
            cf.wait(task.values(),return_when=cf.FIRST_COMPLETED)
            for k,f in list(task.items()):
                if f.done():
                    del task[k]
                    if f.exception():failed=f.exception()
                    else:check_record(data,profile,records,k)
    if failed:raise failed
    records,objs=collect(data,profile,True);tree(data)
    result=dict(start=before,stop=now(),jobs=jobs,initial=count,modules=len(records),products=len(objs),objects=key(objs),
        runtime=key(profile),seconds=(time.perf_counter_ns()-start)/1e9,wall_clock_ns=time.time_ns()-utc_clock,cpu=sum(r['cpu']for r in records.values()),
        maxrss=max(r['rss'] for r in records.values()),record_set=key(records))
    if not (W/'build.json').exists():save(W/'build.json',result)
    print('PASS build',result,flush=True)
def binding(data,profile):
    records,objs=collect(data,profile,True)
    b=read(W/'build.json')
    assert b['record_set']==key(records)and b['objects']==key(objs)and b['runtime']==key(profile)
    return dict(objects=b['objects'],record_set=b['record_set'],plan=sha(D/'inputs.json'),runtime=key(profile))
def audit(data,bins,env,profile):
    sign=binding(data,profile);a=trial('audit')
    before=now();utc_clock=time.time_ns();start=time.perf_counter_ns()
    summary=controls().audit(SRC,data['order'],a,run,env,bins,data['modules'][PUBLIC]['flags'])
    save(a/'summary.json',summary)
    assert sign==binding(data,profile)
    assert summary==read(D/'reference/audit/summary.json'),'audit disagrees with archive'
    verdict=dict(**sign,directory=a.name,files=inventory(a),start=before,seconds=(time.perf_counter_ns()-start)/1e9,wall_clock_ns=time.time_ns()-utc_clock,stop=now())
    save(a/'pass.json',verdict)
    print('PASS audit',a.name,verdict['seconds'],flush=True)
def audit_binding(data,profile):
    sign=binding(data,profile)
    audits=sorted(TMP.glob('audit-*/pass.json'))
    assert audits,'no successful audit'
    used=[]
    for f in audits:
        a=f.parent;ok=read(f)
        assert a.name==ok['directory'] and all(ok[k]==v for k,v in sign.items())
        actual=inventory(a);actual.pop('pass.json');assert actual==ok['files']
        result=controls().review(SRC,data['order'],a)
        assert result==read(a/'summary.json')==read(D/'reference/audit/summary.json')
        used.append((ok['stop'],a.name,sha(f)))
    _,name,stamp=max(used)
    return dict(**sign,audits={name:stamp})
def replay(data,bins,env,profile):
    sign=audit_binding(data,profile)
    folder=trial('fresh')
    assert sha((bins/CHECK).resolve())==profile['toolchain']['checker']
    meta=dict(**sign,command=[CHECK,*ARGS],checker=profile['toolchain']['checker'],attempt=folder.name,created=now())
    save(folder/'start.json',meta)
    result=run([bins/CHECK,*ARGS],env,OBJ,folder/'checker.log')
    stats=dict(attempt=folder.name,before=sha(folder/'start.json'),result=result)
    save(folder/'stats.json',stats)
    assert result['exit']==0 and (folder/'checker.log').read_bytes()==MARK,'kernel replay did not pass'
    assert package()==data
    tree(data)
    assert tools(data,profile['portable'])[2]==profile and audit_binding(data,profile)==sign
    assert read(folder/'start.json')==meta and read(folder/'stats.json')==stats
    assert result['log']==sha(folder/'checker.log')
    save(folder/'pass.json',dict(**meta,result=result,verified=True,before=stats['before'],stats=sha(folder/'stats.json')))
    print('PASS kernel replay',result,flush=True)
def duration(value):
    assert type(value) in (int,float) and math.isfinite(value) and value>0
    return value
def consistent(t):
    assert type(t['exit']) is int and t['exit'] in (0,1)
    assert all(type(t[x])is int and t[x]>0 for x in ('elapsed_ns','wall_clock_ns','rss'))
    assert duration(t['seconds'])==t['elapsed_ns']/1e9
    assert type(t['cpu']) in (int,float) and math.isfinite(t['cpu'])and t['cpu']>=0
    assert t['start']<=t['stop']
    elapsed=(dt.datetime.fromisoformat(t['stop'])-dt.datetime.fromisoformat(t['start'])).total_seconds()
    assert abs(elapsed-t['wall_clock_ns']/1e9)<1.1
def verify_attempt(data,r):
    seal=read(r/'replay.json')
    saved=read(r/'start.json')
    clock=read(r/'stats.json')
    assert re.fullmatch(r'fresh-[a-z0-9_]{8}',seal['attempt'])
    assert set(saved)=={'objects','record_set','runtime','plan','audits','command','checker','attempt','created'}
    assert all(seal[n]==v for n,v in saved.items())
    assert sha(r/'start.json')==seal['before']==clock['before']
    assert clock==dict(attempt=saved['attempt'],before=seal['before'],result=seal['result'])
    assert sha(r/'stats.json')==seal['stats']
    stats=seal['result']
    assert saved['created']<=stats['start']<=stats['stop']
    assert type(stats['elapsed_ns'])is int and type(stats['wall_clock_ns'])is int
    assert 0<min(stats['elapsed_ns'],stats['wall_clock_ns'])
    delta=(dt.datetime.fromisoformat(stats['stop'])-dt.datetime.fromisoformat(stats['start'])).total_seconds()
    assert abs(delta-stats['wall_clock_ns']/1e9)<1.1
    profile=dict(toolchain=data['toolchain'],libraries=data['libraries'],portable=False,plan=sha(D/'inputs.json'))
    assert profile==read(r/'runtime.json') and key(profile)==seal['runtime']
    records=read(r/'compilations.json')
    assert set(records)==set(data['modules']) and key(records)==seal['record_set']
    for k in data['order']:
        goal=data['modules'][k];entry=records[k]
        assert entry['name']==k and entry['runtime']==seal['runtime'] and entry['exit']==0
        assert entry['flags']==goal['flags'] and entry['source']==goal['sha']
        assert entry['uses']=={i:key(records[i])for i in goal['deps']}
        assert entry['outputs']=={path(k,e):data['objects'][path(k,e)]for e in goal['outputs']}
        log=r/'logs'/(k+'.log')
        assert sha(log)==entry['log']==goal['log']
        assert controls().reports(log.read_text())==goal['answers']
    build=read(r/'build.json')
    audit=read(r/'audit/pass.json')
    assert type(build['initial'])is int and build['initial']==0
    consistent(stats)
    assert build['start']<=build['stop']<=audit['start']<=audit['stop']<=saved['created']
    assert type(build['jobs'])is int and 1<=build['jobs']<=3
    for stage in (build,audit):
        span=(dt.datetime.fromisoformat(stage['stop'])-dt.datetime.fromisoformat(stage['start'])).total_seconds()
        assert type(stage['wall_clock_ns'])is int and stage['wall_clock_ns']>0
        seconds=duration(stage['seconds'])
        assert abs(stage['wall_clock_ns']/1e9-span)<1.1 and seconds<=span+max(1.1,span*0.001)
    for t in records.values():
        consistent(t)
        assert build['start']<=t['start']<=t['stop']<=build['stop'] and t['seconds']<=build['seconds']
    raw=read(r/'audit/controls.json')
    assert set(raw)=={'ExpectedV5','AssertV5','AlteredV5','TraceV5'}
    earlier=audit['start']
    for label in ('ExpectedV5','AssertV5','AlteredV5','TraceV5'):
        t=raw[label];consistent(t)
        assert earlier<=t['start']<=t['stop']<=audit['stop'] and t['seconds']<=duration(audit['seconds'])
        earlier=t['stop']
    assert sum(t['seconds']for t in raw.values())<=audit['seconds']
    assert build['maxrss']==max(t['rss']for t in records.values())
    assert abs(build['cpu']-sum(t['cpu']for t in records.values()))<0.0001
    assert build['seconds']>0
    return seal
def record(data):
    r=D/'reference'
    if not (r/'replay.json').exists():raise SystemExit('preparation copy, no kernel replay record')
    seal=verify_attempt(data,r)
    assert seal['verified'] is True and seal['command']==[CHECK,*ARGS]
    assert seal['objects']==data['fingerprint'] and seal['plan']==sha(D/'inputs.json')
    assert seal['checker']==data['toolchain']['checker']
    result=seal['result']
    assert type(result['exit'])is int and result['exit']==0 and (r/'checker.log').read_bytes()==MARK
    assert result['log']==sha(r/'checker.log')
    assert min(result['elapsed_ns'],result['wall_clock_ns'])>0 and result['seconds']==result['elapsed_ns']/1e9
    build=read(r/'build.json')
    assert build['objects']==seal['objects']and build['record_set']==seal['record_set']and build['runtime']==seal['runtime']
    assert build['initial']==0 and build['modules']==585 and build['products']==601
    art=(r/'logs/ArticleV5.log')
    assert sha(art)==data['modules'][PUBLIC]['log']
    assert controls().reports(art.read_text())==data['modules'][PUBLIC]['answers']
    a=r/'audit';control=read(a/'pass.json')
    assert seal['audits']=={control['directory']:sha(a/'pass.json')}
    assert all(control[t]==seal[t]for t in ('plan','objects','runtime','record_set'))
    actual=inventory(a);actual.pop('pass.json');assert actual==control['files']
    review=controls().review(D/'src',data['order'],a,archived=True)
    assert review==read(a/'summary.json')
    print('PASS archived results, clock seconds',result['seconds'],'(no Lean command run)')
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode',choices=['inputs','prepare','build','audit','replay','fresh','record'])
    p.add_argument('--axial',type=P)
    p.add_argument('--jobs',type=int,choices=[1,2,3],default=1)
    p.add_argument('--portable',action='store_true',help='allow different toolchain binaries for the same toolchain and dependency revisions')
    args=p.parse_args()
    data=package()
    if args.mode=='inputs':return
    if args.mode=='record':record(data);return
    W.mkdir(exist_ok=True)
    with (W/'lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        for v in (OBJ,REC,TMP,W/'tmp'):
            v.mkdir(exist_ok=True);assert v.resolve()==v
        prepare(data,args.axial)
        if args.mode=='prepare':return
        if args.mode=='fresh':assert not any(OBJ.iterdir()) and not any(REC.iterdir()) and not any(TMP.iterdir()),'use a fresh extraction'
        parts=tools(data,args.portable)
        if args.portable:assert args.mode=='fresh','portable builds run as one fresh invocation'
        if args.mode in ('build','fresh'):build(data,*parts,args.jobs)
        if args.mode in ('audit','fresh'):audit(data,*parts)
        if args.mode in ('replay','fresh'):replay(data,*parts)
if __name__=='__main__':main()
