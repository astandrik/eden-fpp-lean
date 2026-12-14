"""Bind the clean mathematical imports and join disjoint groups of eight blocks."""
from pathlib import Path
import sys,os,subprocess as sp,collections,time,hashlib,json,re,shutil
sys.path.insert(0,str(Path(__file__).parent.resolve()))
import common as q
from series import pair, source
assert __debug__
D,A,B,T,R,C=q.D,q.A,q.B,q.T,q.R,q.C
M=D/'math'
M.mkdir(exist_ok=True)
Z=D.parents[1]
L=Path(os.environ.get('EDEN_LOWER',Z/'simd/check/lower')).resolve()
W=L/'build'
sha,load=q.sha,q.load
lower=load(L/'audit/index.json')
assert lower['lean']==q.version and lower['roots']==['LowerAudit'] and len(lower['modules'])==357
base=load(D/'base.json')
assert set(base)&set(lower['modules'])=={'WideOps'}
assert sha(A/'WideOps.olean')==sha(W/'WideOps.olean')
assert sha(A/'WideOps.lean')==sha(W/'WideOps.lean')
manifest=L/'source/lake-manifest.json'
assert sha(manifest)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
pins=load(manifest)
libs=[]
for dep in pins['packages']:
    repo=Path(os.environ['EDEN_PROJECT']).resolve()/pins['packagesDir']/dep['name']
    kwargs=dict(text=True,env=dict(q.env,GIT_OPTIONAL_LOCKS='0'))
    assert sp.check_output(['git','-C',repo,'rev-parse','HEAD'],**kwargs).strip()==dep['rev']
    assert not sp.check_output(['git','-C',repo,'status','--porcelain','-uno'],**kwargs).strip()
    libs.append((repo/'.lake/build/lib/lean').resolve())
assert len(libs)==9
local=[M,B,A,T,W]
q.env['LEAN_PATH']=os.pathsep.join(map(str,[*local,*libs]))
def rel(n):return Path(*n.split('.')).with_suffix('.olean')
def path(n):
    files=[f/rel(n) for f in local if (f/rel(n)).is_file()]
    assert len(files)==1 or (n=='WideOps'and len(files)==2),(n,files)
    return files[0]
def imports(text):
    return [s for s in re.findall(r'^(?:(?:public|meta) )*import\s+(\S+)',text,re.M)
            if s.split('.')[0] not in ('Lean','Std','Init','Mathlib','Batteries','Qq','Aesop')]
def depcheck(work,m,names):
    f=rel(m).with_suffix('.lean')
    required={path(n)for n in names}
    found={Path(v).resolve() for v in sp.check_output([q.lean,'--deps',f],cwd=work,env=q.env,text=True).splitlines()}
    assert required=={f for f in found if any(f.is_relative_to(t) for t in local)},(m,required^found)
    assert all(any(f.is_relative_to(t)for t in (*local,q.bin.parent/'lib/lean',*libs))for f in found),m
def include_source(f,text):
    if f.exists():assert f.read_text()==text,f
    else:f.write_text(text)
stamps={}
def prior(n):
    if n in stamps:return stamps[n]
    if n in lower['modules'] and n not in base:
        log=L/'audit';rec=log/(n+'.json')
        assert sha(rec)==lower['modules'][n]
    else:
        log=q.S;rec=R/(n+'.json')
        if n in base:assert sha(rec)==base[n]
    r=load(rec)
    obj=path(n)
    assert r['object']==sha(obj),n
    if 'log' in r:assert sha(log/(n+'.log'))==r['log'],n
    stamps[n]=sha(rec)
    return stamps[n]
def attach(m,src):
    f=M/(m+'.lean')
    include_source(f,src)
    deps=imports(src)
    depcheck(M,m,deps)
    key={n:prior(n)for n in deps}
    r=q.execute(m,M,key,True)
    prior(m)
    return r
math=[]
def build(m):
    if m in lower['modules'] or m in base:
        prior(m)
        return
    if m in math:return
    opts=[D.parent/p for p in ('core','upper','geometry','route')]+[Z/'kernel']
    if (D/'release').is_dir():opts=[D/'release']
    f,=[d/(m+'.lean') for d in opts if (d/(m+'.lean')).is_file()]
    src=f.read_text()
    for n in imports(src):build(n)
    attach(m,src)
    math.append(m)
def build_math():
    build('BatchProof')
    assert len(math)==34,(len(math),math)
    tree={m:prior(m)for m in math}
    include_source(D/'math.json',json.dumps(tree,indent=2,sort_keys=True)+'\n')
    print(q.now(),'PASS mathematical modules',len(tree),flush=True)
def zone(i):
    nm,raw=f'Zone{i:04d}',f'Bundle{i:04d}'
    f=T/(raw+'.json')
    info=load(f)
    assert info['module']==raw and info['output']==sha(T/(raw+'.olean'))
    src=source(i,info)
    assert (B/(nm+'.lean')).read_text()==src
    r=load(R/(nm+'.json'))
    assert r['key']==dict(incoming={'baseline':sha(D/'base.json'),'data':sha(f)},
                        flags=q.flags,lean=q.version,source=sha(B/(nm+'.lean')))
    assert r['reports']==[f'Zone{i}.ready']
    prior(nm)
    return nm
def join(nm,lo,hi,modules,names):
    assert modules and len(names)==len(modules)
    src='\n'.join(['import BatchAPI',*('import '+m for m in modules),'',
      'namespace EdenBatch','set_option maxHeartbeats 5000000','set_option maxRecDepth 8192',
      f'theorem {nm} : Covered {lo} {hi} :=','  '+pair(names),
      'end EdenBatch',f'#print axioms EdenBatch.{nm}',''])
    r=attach(nm,src)
    assert r['reports']==['EdenBatch.'+nm]
def leaf(x):
    first=32*x;last=min(821,first+32)
    assert 0<=first<last
    mods=[zone(i) for i in range(first,last)]
    name=f'Group{x:02d}'
    join(name,first*8,min(6567,last*8),mods,[f'Zone{i}.ready' for i in range(first,last)])
    return name
def combine():
    mods=[leaf(x) for x in range(26)]
    join('AllBlocks',0,6567,mods,['EdenBatch.'+m for m in mods])
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='math':build_math()
    elif mode=='group':
        for g in sys.argv[2:]:leaf(int(g))
    elif mode=='all':combine()
    else:raise ValueError(mode)
