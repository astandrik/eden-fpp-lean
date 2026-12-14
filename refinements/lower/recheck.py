"""Local kernel replay. Cache receipts bind successful jobs to the full input tree.
The number emitter adds safe numeral definitions with doCheck := true only.
"""
import json,re,hashlib,sys,subprocess as sp,os,datetime,time,collections,shutil,tempfile,platform,resource
from pathlib import Path
if not __debug__:raise SystemExit('Run without Python optimization flags')
HOME=Path(__file__).parent.resolve()
cfg=json.loads((HOME/'closure.json').read_text())
S=HOME/'source'
W=HOME/'build'
log=HOME/'audit'
for d in (W,log):d.mkdir(exist_ok=True)
py=sys.executable
lean=Path(os.environ['EDEN_LEAN_BIN']).resolve()
proj=Path(os.environ['EDEN_PROJECT']).resolve()
def sha(p):
    with open(p,'rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def digest(s):return hashlib.sha256(s.encode()).hexdigest()
env=dict(os.environ,PATH=str(lean)+os.pathsep+os.environ['PATH'],GIT_OPTIONAL_LOCKS='0',ORX_NO_UPDATE_CHECK='1')
env.pop('LEAN_PATH',None)
ver=sp.check_output([lean/'lean','--version'],text=True,env=env).strip()
assert 'version 4.33.1,'in ver
pins=S/'lake-manifest.json'
assert sha(pins)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
p=json.loads(pins.read_text());libs=[]
for dep in p['packages']:
    repo=proj/p['packagesDir']/dep['name']
    assert sp.check_output(['git','-C',repo,'rev-parse','HEAD'],text=True,env=env).strip()==dep['rev']
    assert not sp.check_output(['git','-C',repo,'status','--porcelain','-uno'],text=True,env=env).strip()
    libs.append(repo/'.lake/build/lib/lean')
assert len(libs)==9
env['LEAN_PATH']=os.pathsep.join(map(str,[W,*libs]))
print(ver, '9 checked pins',flush=True)
def require(cond,m):
    if not cond: raise AssertionError(m)
def requests(text):
    expected=re.findall(r'^#print axioms (\S+)',text,re.M)
    if any('.' not in n for n in expected):
        sections=re.findall(r'^namespace (\S+)',text,re.M)
        assert len(sections)==1 and re.fullmatch(r'Wide\.Trace\.Saved(?:\.K[0-5])?',sections[0]),sections
        assert all('.' not in n and re.search(r'^theorem '+re.escape(n)+r'\b',text,re.M) for n in expected),expected
        expected=[sections[0]+'.'+n for n in expected]
    return expected
def compile(m,stamps,stats):
    x=cfg['modules'][m]
    rel=Path(*m.split('.')).with_suffix('.lean')
    f=S/rel;dest=W/rel
    dest.parent.mkdir(parents=True,exist_ok=True)
    obj=dest.with_suffix('.olean')
    logfile=log/(m+'.log')
    receipt=log/(m+'.json')
    number=bool(x.get('number'))
    src=S/'Flat.lean' if number else f
    assert sha(src)==x['source'],m
    key=dict(lean=ver,pins=sha(pins),inputs=x,imports={p:stamps[p]for p in x['deps']},flags=['-j2','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-DElab.async=false'])
    if receipt.exists():
        r=json.loads(receipt.read_text())
        if key==r['key'] and obj.exists()and r['object']==sha(obj)and r['log']==sha(logfile):
            stamps[m]=sha(receipt);stats['checked']+=len(r['reports']);stats['reused']+=1
            return
    start=time.monotonic()
    if number:
        binfile=HOME/'inputs'/(x['number']+'.bin')
        assert sha(binfile)==x['bytes'] and binfile.stat().st_size==x['size']
        outfile=[]
        for op in ('write','check'):
            cmd=[W/'flat',op,m,binfile,str(x['depth'])]
            s=sp.check_output(cmd,cwd=W,env=env,text=True,stderr=sp.STDOUT).strip()
            assert s.startswith(f'{op} {m} depth {x["depth"]} bytes {x["size"]} ms ')
            outfile.append(s)
        output='\n'.join(outfile)+'\n';found=[]
    else:
        text=f.read_text()
        assert not re.search(r'^\s*(axiom|admit|sorry|unsafe|run_tac)\b|\bnative_decide\b|\bofReduceBool\b',text,re.M),m
        dest.write_text(text)
        assert sha(dest)==x['source']
        cmd=[lean/'lean',*key['flags'],'-o',rel.with_suffix('.olean'),rel]
        for j in range(3):
            q=sp.run(cmd,cwd=W,text=True,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
            output=q.stdout
            if not(q.returncode and '.olean' in output and 'Interrupted system call' in output and j<2):break
        logfile.write_text(output)
        if q.returncode or 'error:'in output or 'sorryAx'in output or 'ofReduceBool'in output or 'declaration uses' in output:
            print(m,output[-1900:],flush=True);raise RuntimeError(m)
        expected=requests(text)
        found=[]
        for line in output.splitlines():
            if line.startswith("'") and 'axioms' in line:
                hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
                assert hit,(m,line)
                assert not hit[2]or set(hit[2].split(', '))<={'Classical.choice','propext','Quot.sound'},line
                found.append(hit[1])
        assert collections.Counter(found)==collections.Counter(expected),(m,expected,found)
        stats['checked']+=len(found)
    assert obj.exists()
    logfile.write_text(output)
    elapsed=round(time.monotonic()-start,3)
    r=dict(key=key,object=sha(obj),log=sha(logfile),reports=found,seconds=elapsed)
    receipt.write_text(json.dumps(r,sort_keys=True,indent=2)+'\n')
    stamps[m]=sha(receipt)
    print('accepted',len(stamps),m,len(found),'reports',elapsed,'s',flush=True)
def validate_sources():
    """Reject missing inputs and unexpected imports, including when reusing local receipts."""
    modules=cfg["modules"]
    assert cfg["roots"]==["QuinnAudit"]
    fields=set()
    expected={f"{c}{k}" for c in "gfRuchp" for k in range(6) if (c,k)!=("R",0)}
    for m,x in modules.items():
        name=x.get("number")
        if name is not None:
            assert name in expected and name not in fields and m=="Num"+name.capitalize(),m
            fields.add(name)
            n=int(name[1])
            size=10*(14,9,6,5,4,4)[n]**(6+n)
            source=HOME/'inputs'/(name+'.bin')
            assert x['size']==size and x['depth']==((size+4095)//4096-1).bit_length(),m
            assert not x['deps'] and sha(S/"Flat.lean")==x["source"],m
            assert source.stat().st_size==size and sha(source)==x['bytes'],m
        else:
            assert all(re.fullmatch(r"[a-zA-Z0-9_]+",s) for s in m.split(".")),m
            source=S/Path(*m.split('.')).with_suffix('.lean')
            assert sha(source)==x['source'],m
            imports=re.findall(r"^(?:(?:public|meta) )*import\s+(\S+)",source.read_text(),re.M)
            local=[s for s in imports if s.split('.')[0] not in ("Lean","Init","Std","Mathlib","Qq","Batteries","Aesop")]
            assert sorted(local)==sorted(x["deps"]),m
        assert all(dep in modules for dep in x["deps"]),m
    assert fields==expected
    print(len(modules),'module records,',len(fields),'packed inputs verified',flush=True)

def go(roots):
    validate_sources()
    order=[];seen=set()
    def visit(m):
        if m in order:return
        assert m not in seen,m
        seen.add(m)
        for t in cfg['modules'][m]['deps']:visit(t)
        order.append(m)
    for r in roots:visit(r)
    if roots==cfg['roots']:assert set(order)==set(cfg['modules'])
    print('target',roots,len(order),'modules including data declarations',flush=True)
    stats=dict(checked=0,reused=0)
    if any(cfg['modules'][m].get('number')for m in order):
        shutil.copyfile(S/'Flat.lean',W/'Flat.lean')
        sp.run([lean/'lean','-j2','-DautoImplicit=false','-c','Flat.c','Flat.lean'],cwd=W,env=env,check=True)
        sp.run([lean/'leanc','-O3','-o','flat','Flat.c'],cwd=W,env=env,check=True)
    stamps={}
    t=time.monotonic()
    for m in order:compile(m,stamps,stats)
    print('PASS',len(stamps),'modules',stats,'elapsed',round(time.monotonic()-t,2),flush=True)
    (log/'index.json').write_text(json.dumps(dict(roots=roots,modules=stamps,reports=stats['checked'],lean=ver),indent=2)+'\n')
if __name__=='__main__':go(sys.argv[1:] or cfg['roots'])
