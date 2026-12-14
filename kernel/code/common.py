from pathlib import Path
import hashlib,json,os,sys,resource,subprocess as sp,threading,time,re,stat,platform,shutil,collections
from concurrent.futures import ThreadPoolExecutor,as_completed
from datetime import datetime,timezone
assert __debug__
D=Path(__file__).parent.resolve()
os.chdir(D)
A=D/'common'
B=D/'checked'
S=D/'traces'
R=D/'receipts'
C=D.parent/'core'
T=C/'sectors'
for h in (A,B,S,R):h.mkdir(exist_ok=True)
bin=Path(os.environ['EDEN_LEAN_BIN'])
env=dict(os.environ,PATH=str(bin)+os.pathsep+os.environ['PATH'],LEAN_PATH=os.pathsep.join(map(str,[B,A,T])))
flags=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
lean=bin/'lean'
version=sp.check_output([lean,'--version'],text=True,env=env).strip()
assert 'version 4.33.1,'in version
def sha(f):
    with open(f,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def now():return datetime.now(timezone.utc).isoformat(timespec='seconds')
def archive(m,o):
    dest=R/(m+'.json');p=R/(m+'.tmp')
    p.write_text(json.dumps(o,indent=2,sort_keys=True)+'\n')
    os.replace(p,dest)
def execute(m,work,key,show=False):
    f=work/(m+'.lean');obj=f.with_suffix('.olean')
    log=S/(m+'.log')
    src=f.read_text()
    assert not re.search(r'^\s*(axiom|admit|sorry|unsafe|run_tac)\b|\bnative_decide\b|\bofReduceBool\b',src,re.M),m
    key=dict(lean=version,flags=flags,source=sha(f),incoming=key)
    old=R/(m+'.json')
    if old.exists():
        r=load(old)
        assert r['key']==key and r['log']==sha(log)and r['object']==sha(obj),m
        return r
    begin=now()
    t=time.monotonic()
    cmd=['nice','-n','7',str(lean),*flags,'-o',obj.name,f.name]
    for j in range(3):
        with log.open('w')as stream:
            proc=sp.Popen(cmd,cwd=work,env=env,stdout=stream,stderr=sp.STDOUT)
            _,status,usage=os.wait4(proc.pid,0)
            proc.returncode=os.waitstatus_to_exitcode(status)
        s=log.read_text()
        if not (proc.returncode and '.olean' in s and 'Interrupted system call' in s):break
    secs=round(time.monotonic()-t,3)
    if proc.returncode or 'error:'in s or 'sorryAx'in s or 'ofReduceBool'in s or 'declaration uses'in s:
        print('FAILED',m,proc.returncode,secs,s[:680],s[-280:],flush=True)
        raise RuntimeError(m)
    expected=re.findall(r'^#print axioms (\S+)',src,re.M)
    found=[]
    for l in s.splitlines():
        if l.startswith("'") and 'axioms'in l:
            mt=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",l)
            assert mt,(m,l)
            if mt[2]:assert set(mt[2].split(', '))<={'propext','Quot.sound','Classical.choice'},l
            found.append(mt[1])
    assert collections.Counter(found)==collections.Counter(expected),(m,expected,found)
    r=dict(key=key,start=begin,end=now(),log=sha(log),object=sha(obj),reports=found,seconds=secs,
           rss=int(usage.ru_maxrss),cpu=round(usage.ru_utime+usage.ru_stime,3))
    archive(m,r)
    if show:print('PASS',m,secs,r['rss'],len(found),flush=True)
    return r
def prepare(m):
    if re.fullmatch(r'Global\d+|UTileRaw\d+',m):
        path=(C if m.startswith('Global') else D.parent/'route')/(m+'.olean')
        q=load(C/'cache'/(m+'.json')if m.startswith('Global')else path.with_suffix('.json'))
        assert sha(path)==q['object']
        target=A/path.name
        if not target.exists():shutil.copyfile(path,target)
        assert sha(target)==q['object']
        archive(m,dict(literal=q,object=sha(target)))
        return
    candidates=[d/(m+'.lean') for d in [C,D.parent/'route',D.parent/'upper',D.parent/'geometry',D.parents[1]/'simd/lanes']]
    f,=[p for p in candidates if p.exists()]
    dest=A/f.name
    if not dest.exists():shutil.copyfile(f,dest)
    assert sha(f)==sha(dest)
    deps={}
    for s in re.findall(r'^import\s+(\S+)',f.read_text(),re.M):
        if s.split('.')[0] in ('Lean','Std','Init'):continue
        if not (R/(s+'.json')).exists():prepare(s)
        deps[s]=sha(R/(s+'.json'))
    execute(m,A,deps,show=True)
if __name__=='__main__':
    for m in ['BatchAPI','RouteRead']:prepare(m)
    for k in range(26): prepare('UTileRaw'+str(k))
    with ThreadPoolExecutor(max_workers=2)as pool:
        list(pool.map(prepare,['UTilePack'+str(k) for k in range(26)]))
    rows={r.stem:sha(r)for r in R.glob('*.json') if (A/(r.stem+'.olean')).exists()}
    assert len(rows)==70 or len(rows)>=65
    (D/'base.json').write_text(json.dumps(rows,sort_keys=True,indent=2)+'\n')
    print('PASS dependencies',len(rows))
