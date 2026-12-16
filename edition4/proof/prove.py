"""Offline verification of the two-fifths theorem over a frozen v4 base.
The default build uses the Lean compiler and kernel. The 'replay' command
also asks the stock checker to rebuild the complete imported environment.
No external arithmetic output is a Lean premise.
"""
import argparse,concurrent.futures,contextlib,fcntl,hashlib,json,os,re,resource,shutil,subprocess as sp,sys,time,zipfile
from pathlib import Path as P
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.version_info[:2]==(3,12)):
    raise SystemExit('Use Python 3.12 with -IB')
ROOT=P(__file__).resolve().parent
SRC=ROOT/'src'; WORK=ROOT/'work'; OBJ=WORK/'compiled'; LOG=WORK/'records'
V4=WORK/'eden-fpp-v4'; PREV=ROOT/'base'/'foundation.zip'
BASE='28ea851f2f1513828c91ecd7d7d5ade94677ee8fd07535c75444a97e1cc178e6'
SPEC='395612f7a5110bfa4b662a60a0b561d082fb0705e847422b2f2b44126b15d90f'
FLAGS=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-DwarningAsError=true']
ALLOWED={'propext','Classical.choice','Quot.sound'}
CLEAN=re.compile(r'(?i)\bpanic\b|error:|warning:|uncaught exception|stack overflow|sorryAx|ofReduceBool|ofReduceNat|failed to|fatal error|backtrace:|signal [0-9]+:|declaration uses')
BANNED=re.compile(r'\b(sorry|admit|axiom|sorryAx|native_decide|ofReduceBool|ofReduceNat|run_tac|unsafe|implemented_by|extern|initialize|run_cmd|macro|elab|IO|skipKernelTC)\b|#eval|#run|[\x00-\x08\u200b\u202a-\u202e\u2066-\u2069]')
def sha(p):
    assert p.resolve(strict=True)==p and p.is_file(),p
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(p):return json.loads(p.read_bytes())
def save(p,o):
    with p.open('x')as f:json.dump(o,f,sort_keys=True,indent=1);f.write('\n')
def textOK(raw):
    assert not CLEAN.search(raw),raw[:320]
def reports(source,raw):
    textOK(raw)
    expected=re.findall(r'^\s*#print axioms (\S+)',source,re.M)
    entries={}
    for line in raw.splitlines():
        if not (line.startswith("'") and 'axiom' in line):continue
        m=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
        assert m and m[1] not in entries,line
        values=m[2].split(', ') if m[2] else []
        assert len(values)==len(set(values)) and set(values)<=ALLOWED,(line,values)
        entries[m[1]]=sorted(values)
    assert len(expected)==len(set(expected)) and set(entries)==set(expected),(list(entries),expected)
    return entries
def hash_lines(root,path):
    seen=set()
    for line in path.read_text().splitlines():
        h,n=line.split('  ',1);p=root/n
        assert re.fullmatch('[0-9a-f]{64}',h) and p.is_relative_to(root) and '..'not in P(n).parts and n not in seen
        assert sha(p)==h,n
        seen.add(n)
    return seen
def catalog():
    mode=read(ROOT/'catalog.json')
    order=mode['order']; records=mode['modules']
    assert len(set(k.casefold() for k in order))==len(order)==len(records) and set(order)==records.keys()
    assert mode['flags']==FLAGS and sha(PREV)==BASE and sha(SRC/'FortyTargets.lean')==SPEC
    assert set(SRC.iterdir())=={SRC/(n+'.lean')for n in order}
    seen=set(mode['parents']);assert not seen.intersection(order)
    for n in order:
        assert re.fullmatch('[A-Za-z][A-Za-z0-9_]*',n)
        x=records[n];p=SRC/(n+'.lean')
        assert sha(p)==x['sha'],n
        s=p.read_text()
        assert not BANNED.search(s),n
        imports=re.findall(r'^import (\S+)',s,re.M)
        assert imports==x['imports'] and len(set(imports))==len(imports),n
        assert all(k.startswith('Mathlib.') or k in seen for k in imports),(n,imports)
        assert all(set(v)<=ALLOWED for v in x['answers'].values()),n
        seen.add(n)
    active=set()
    def visit(n):
        if n in active:return
        active.add(n)
        for k in records[n]['imports']:
            if k in records:visit(k)
    for k in mode['roots']:visit(k)
    assert active==set(order) and mode['target'] in mode['roots']
    print('PASS source closure',len(order),'modules',sum(len(t['answers'])for t in records.values()),'axiom reports',flush=True)
    return mode

def unpack_base():
    assert sha(PREV)==BASE
    if not V4.exists():
        with zipfile.ZipFile(PREV) as z:
            names=z.namelist()
            assert len(names)==298==len(set(names))
            for n in names:
                q=P(n)
                assert q.parts[0]=='eden-fpp-v4' and '..'not in q.parts and not q.is_absolute()
                p=WORK/q
                p.parent.mkdir(parents=True,exist_ok=True)
                assert p.parent.resolve()==p.parent
                with p.open('xb')as dst:dst.write(z.read(n))
    assert sha(V4/'BUILD.sha256')=='eea3eaa93145994c2543f960246fa6b14e8f1bbcc5ec28602eff933efc5846ec'
    seen=hash_lines(V4,V4/'BUILD.sha256')
    for root in (V4,V4/'kit',V4/'extended',V4/'kit/upper',V4/'extended/more'):
        assert all(str(p.relative_to(V4)) in seen for p in root.glob('*.py'))
    assert not any((p/'__init__.py').exists() for r in (V4/'kit',V4/'extended')for p in r.iterdir() if p.is_dir())

def v4_context():
    unpack_base()
    sys.path.insert(0,str(V4/'extended'))
    import assemble
    assert P(assemble.__file__)==V4/'extended'/'assemble.py'
    b,e,v,data=assemble.verified()
    assert len(data)==337 and v and '819816b2e0a3bf405af45ae5c7af2491d8f5bee6'in v
    return b,e,v,data,assemble.j.u.resolve

@contextlib.contextmanager
def slot():
    local=os.environ.get('EDEN_COMPILER_LOCK')
    if local:
        with P(local).open('rb')as guard:
            fcntl.flock(guard,fcntl.LOCK_EX)
            yield
    else:yield

def make_env(env):
    return dict(env,LEAN_PATH=str(OBJ)+os.pathsep+env['LEAN_PATH'],LEAN_NUM_THREADS='1')

def append_module(b,env,version,data,resolve,plan,n,run):
    spec=plan['modules'][n]
    src=SRC/(n+'.lean')
    assert sha(src)==spec['sha']
    expected={k:data[k]for k in spec['imports']if not k.startswith('Mathlib.')}
    assert all(sha(p)==h for p,h in expected.values())
    key=dict(lean=version,flags=FLAGS,source=spec['sha'],imports={k:h for k,(_,h)in expected.items()})
    obj=OBJ/(n+'.olean');receipt=LOG/(n+'.json');output=LOG/(n+'.log')
    resolve(b,env,src,SRC,{p:h for p,h in expected.values()})
    if not receipt.exists():
        assert run,('missing proof',n)
        assert not obj.exists() and not output.exists(),('orphan artifact',n)
        loc=WORK/'attempts'/(n+'-'+str(time.time_ns()))
        loc.mkdir(parents=True)
        stage=loc/obj.name;tmp=loc/output.name
        with tmp.open('xb')as f:
            t=time.monotonic()
            r=sp.run([b/'lean',*FLAGS,'-o',stage,src.name],env=env,cwd=SRC,stdout=f,stderr=sp.STDOUT)
            seconds=round(time.monotonic()-t,3)
        if r.returncode:
            print(tmp.read_text()[:1300],flush=True)
            raise RuntimeError((n,r.returncode,tmp))
        answers=reports(src.read_text(),tmp.read_text())
        assert spec['answers']==answers and sha(src)==spec['sha'] and stage.is_file(),n
        assert all(sha(p)==h for p,h in expected.values())
        entry=dict(key=key,seconds=seconds,exit=0,answers=answers,log=sha(tmp),object=sha(stage))
        save(loc/receipt.name,entry)
        stage.rename(obj);tmp.rename(output);(loc/receipt.name).rename(receipt)
        print('PASS build',n,seconds,flush=True)
    x=read(receipt)
    assert sha(receipt) and x['key']==key and x['exit']==0,n
    assert x['object']==sha(obj) and x['log']==sha(output),n
    assert x['answers']==spec['answers']==reports(src.read_text(),output.read_text()),n
    return obj,x['object']

def compile_all(plan,base,workers,run=True):
    assert 1<=workers<=3
    b,e,v,lib,resolve=base
    assert set(plan['parents'])<=lib.keys() and len(lib)==337
    if run:
        OBJ.mkdir(exist_ok=True); LOG.mkdir(exist_ok=True)
    assert OBJ.is_dir() and LOG.is_dir() and OBJ.resolve()==OBJ and LOG.resolve()==LOG
    assert not set(plan['order']).intersection(lib)
    env=make_env(e)
    data=dict(lib)
    order=plan['order']
    while len(data)<len(lib)+len(order):
        slots=[n for n in order if n not in data and all(d.startswith('Mathlib.')or d in data for d in plan['modules'][n]['imports'])]
        assert slots
        if (WORK/'STOP').exists() and run:raise SystemExit('Paused between batches')
        selected=slots[:workers]
        with slot(),concurrent.futures.ThreadPoolExecutor(len(selected)) as pool:
            tasks=[pool.submit(append_module,b,env,v,data,resolve,plan,n,run)for n in selected]
            results=[f.result()for f in tasks]
        data.update(dict(zip(selected,results,strict=True)))
    assert set(OBJ.iterdir())=={OBJ/(n+'.olean') for n in order}
    assert set(LOG.iterdir())=={LOG/(n+'.'+x)for n in order for x in ['log','json']}
    print('PASS verified build closure',len(data)-len(lib),'on',len(lib),'base modules',flush=True)
    return b,env,data

def replay(plan,b,env,data):
    n=plan['target']
    assert n=='Article40' and n in data
    assert all(sha(p)==h for p,h in data.values())
    receipt=WORK/'fresh.json';out=WORK/'fresh.log'
    key={k:h for k,(_,h)in data.items()}
    if not receipt.exists():
        assert not out.exists()
        d=WORK/('replay-'+str(time.time_ns()));d.mkdir()
        with slot(),(d/'fresh.log').open('xb')as f:
            t=time.monotonic()
            c=sp.run([b/'leanchecker','-v','--fresh',n],env=env,cwd=OBJ,stdout=f,stderr=sp.STDOUT)
            seconds=round(time.monotonic()-t,3)
        assert c.returncode==0,(d,c.returncode)
        textOK((d/'fresh.log').read_text())
        assert (d/'fresh.log').read_text().splitlines()==['replaying Article40 with --fresh']
        assert all(sha(p)==h for p,h in data.values())
        save(d/'fresh.json',dict(inputs=key,exit=0,log=sha(d/'fresh.log'),seconds=seconds,
             checker=sha(b/'leanchecker'),peakRSS=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss))
        (d/'fresh.log').rename(out);(d/'fresh.json').rename(receipt)
    x=read(receipt)
    assert x['inputs']==key and x['exit']==0 and x['log']==sha(out) and x['checker']==sha(b/'leanchecker')
    textOK(out.read_text())
    assert out.read_text().splitlines()==['replaying Article40 with --fresh']
    print('PASS fresh replay',n,x['seconds'],flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('mode',choices=['sources','prepare','base','build','check','replay','audit'])
    p.add_argument('--workers',type=int,choices=[1,2,3],default=1)
    p.add_argument('--axial',type=P)
    a=p.parse_args()
    os.umask(0o077)
    if a.mode=='prepare' and not a.axial:p.error('--axial is required for prepare')
    for k in ('LEAN_PATH','EDEN_UPPER_WORK','EDEN_ORIGINAL_839'):os.environ.pop(k,None)
    hash_lines(ROOT,ROOT/'SOURCE.sha256')
    info=catalog()
    if a.mode=='sources':return
    WORK.mkdir(exist_ok=True)
    assert WORK.resolve()==WORK
    with (WORK/'run.lock').open('ab')as l:
        fcntl.flock(l,fcntl.LOCK_EX|fcntl.LOCK_NB)
        unpack_base()
        if a.mode in ('prepare','base'):
            cmd=['prepare','--base',a.axial.resolve(strict=True)]if a.mode=='prepare'else ['proof']
            sp.run([sys.executable,'-IB','run.py',*cmd],cwd=V4,check=True)
            return
        ctx=v4_context()
        b,e,data=compile_all(info,ctx,a.workers,a.mode=='build')
        if a.mode=='replay':replay(info,b,e,data)
        if a.mode=='audit':
            sys.path.insert(0,str(ROOT))
            import audit40
            audit40.audit(info,b,e,data)
if __name__=='__main__':main()
