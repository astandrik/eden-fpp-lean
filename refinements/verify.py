"""Verify the second Eden kernel release. See README.md for how to build v1."""
from pathlib import Path
import sys,os,zipfile,hashlib,time,shutil,json,re,fcntl,subprocess as sp
if not __debug__:raise SystemExit('Run Python without optimization flags.')
sys.dont_write_bytecode=True
D=Path(__file__).parent.resolve()
L=D/'lower';A=D/'upper';J=D/'join';W=D/'work'
sys.path.insert(0,str(J))
def sha(f):
    with open(f,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def manifest(directory,all_files=False):
    listing=directory/'SHA256SUMS'
    seen=set()
    for line in listing.read_text().splitlines():
        h,q=line.split('  ',1);p=directory/q
        assert p.is_relative_to(directory)and p.resolve()==p and q not in seen and sha(p)==h,q
        seen.add(q)
    if all_files:
        present={str(p.relative_to(directory))for p in directory.rglob('*')if p.is_file()
             and not p.is_relative_to(W)and p!=listing}
        assert seen==present,sorted(seen^present)[:5]
    return len(seen)
def script(src,*args):
    sp.run([sys.executable,'-I','-B','-u',src.name,*map(str,args)],cwd=src.parent,check=True)
def core():
    n=manifest(D,True)
    base=load(L/'closure.json')
    assert base['roots']==['QuinnAudit'] and sum('number'in t for t in base['modules'].values())==41
    for m,t in base['modules'].items():
        if 'number'in t:
            src=L/'source/Flat.lean'
            assert t['bytes']==sha(L/'inputs'/(t['number']+'.bin'))
        else:src=L/'source'/Path(*m.split('.')).with_suffix('.lean')
        assert sha(src)==t['source'],m
    print('PASS package SHA256, lower inputs and source graph',n,'files',flush=True)
def audit():
    core()
    import check_paths
    r=D/'results'
    meta=load(r/'join.json')
    assert meta['mode']=='full' and meta['graph'].keys()==meta['objects'].keys()
    assert {m for m,x in meta['objects'].items()if x['origin']=='joint'}=={
        'PeakAxis','PeakClosed','PeakMargin','PeakLog','PeakStop','PeakTransfer','TheoremThree','TheoremAudit'}
    assert len(meta['objects']['TheoremAudit']['reports'])==8
    for m,d in meta['objects'].items():
        if d['origin']!='joint':continue
        txt=J/'src'/(m+'.lean');log=r/(m+'.log')
        assert sha(txt)==d['source']and sha(log)==d['log']
        wanted=re.findall(r'^#print axioms (\S+)',txt.read_text(),re.M)
        got=[]
        for l in log.read_text().splitlines():
            if l.startswith("'")and 'axiom'in l:
                hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",l)
                assert hit and (not hit[2]or set(hit[2].split(', '))<={'Classical.choice','Quot.sound','propext'})
                got.append(hit[1])
        assert wanted==d['reports']==got
        assert not any(t in log.read_text()for t in ('sorryAx','ofReduceBool','error:','declaration uses'))
    assert check_paths.inspect(r/'joined.tsv')==load(r/'walk.json')
    print('PASS saved graph, both concrete checks and 6567 price tests. Evidence audit only.',flush=True)
def inputs():
    for k in ['EDEN_PROJECT','EDEN_LEAN_BIN','EDEN_KIT']:
        p=Path(os.environ[k]);assert p.is_dir()and p.is_absolute(),k
        os.environ[k]=str(p.resolve())
    os.environ.pop('LEAN_PATH',None)
    os.environ['PATH']=os.environ['EDEN_LEAN_BIN']+os.pathsep+os.environ['PATH']
    os.environ['GIT_OPTIONAL_LOCKS']='0'
    kit=Path(os.environ['EDEN_KIT'])
    assert not kit.is_relative_to(D)and not D.is_relative_to(kit)
    assert sha(kit/'SHA256SUMS')=='0612c72dff3c96c6536e502b46746eecb1c75ffb67e17734573f113c11377a59'
    assert (kit/'work/wide/proof/traces/PaperAudit.log').read_bytes()==(kit/'results/traces/PaperAudit.log').read_bytes()
    return kit
def lower():
    dest=W/'lower'
    dest.mkdir(exist_ok=True)
    for n in ('recheck.py','closure.json'):
        q=dest/n
        if q.exists():assert not q.is_symlink() and sha(q)==sha(L/n)
        else:shutil.copyfile(L/n,q)
    for n in ('source','inputs'):
        q=dest/n
        if not q.exists():q.symlink_to(L/n,target_is_directory=True)
        assert q.resolve()==L/n
    script(dest/'recheck.py')
    assert load(dest/'audit/index.json')['roots']==['QuinnAudit']
    return dest
def verify(concurrent_parts=False):
    audit();kit=inputs()
    W.mkdir(exist_ok=True);assert W.resolve()==W
    for f in (W/'lower',W/'upper',W/'joint',W/'build.lock'):
        assert f.resolve()==f and not f.is_symlink(),f
    with (W/'build.lock').open('a')as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        def run_upper():
            script(A/'replay.py','--kit',kit,'--work',W/'upper','--mode','full')
        if concurrent_parts:
            from concurrent.futures import ThreadPoolExecutor
            with ThreadPoolExecutor(max_workers=2)as pool:
                ll_task=pool.submit(lower)
                hh_task=pool.submit(run_upper)
                ll=ll_task.result()
                hh_task.result()
        else:
            ll=lower()
            run_upper()
        script(J/'assemble.py',kit,ll,W/'upper',W/'joint','full')
        script(J/'check_paths.py',W/'joint',ll)
        for m in ['TheoremAudit','PeakClosed']:
            assert (W/'joint/modules'/(m+'.log')).read_bytes()==(D/'results'/(m+'.log')).read_bytes()
        for k in ['lower','upper','joint','blocks','canonical_sha256']:
            assert load(W/'joint/walk.json')[k]==load(D/'results/walk.json')[k]
    print('PASS Theorem 3. Both bounds, common almost-sure limit, literal types and axiom lists.')
if __name__=='__main__':
    mode=sys.argv[1:]or ['audit'];begin=time.monotonic()
    if mode==['audit']:audit()
    elif mode==['full']:verify()
    elif mode==['full','--concurrent']:verify(True)
    else:raise ValueError('use audit or full')
    print('Elapsed seconds',round(time.monotonic()-begin,3))
