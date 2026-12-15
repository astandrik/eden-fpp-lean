"""Cross-version literal checks, using one shared definition of the lattice and measure."""
from pathlib import Path
import json,os,sys,re,subprocess as sp,hashlib,time,datetime as dt,collections
assert __debug__
D=Path(__file__).parent.resolve()
def load(p):return json.loads(Path(p).read_bytes())
def sha(p):
    with open(p,'rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def root(k):
    p=Path(os.environ[k]);assert p.is_absolute()and p.is_dir()
    return p.resolve()
def save(p,v):
    with p.open('w')as f:json.dump(v,f,indent=2,sort_keys=True);f.write('\n')
K=root('EDEN_KIT')
B=root('EDEN_LEAN_BIN');project=root('EDEN_PROJECT')
W=K/'work/wide';P=W/'proof';L=K/'eden-lower-kernel/work'
O=D/'work';O.mkdir(exist_ok=True)
assert not O.is_symlink()
pins=K/'eden-lower-kernel/source/lake-manifest.json'
cfg=load(pins)
assert len(cfg['packages'])==9 and sha(pins)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
assert sha(K/'SHA256SUMS')=='0612c72dff3c96c6536e502b46746eecb1c75ffb67e17734573f113c11377a59'
V1=[P/'math',P/'checked',P/'common',W/'core/sectors',L/'build']
G=[O/'shared']
for name in ('shared','first','third','second','suite','extra'):
    d=O/name
    if not d.exists():d.mkdir()
    assert d.resolve()==d
lib=[]
baseenv=dict(os.environ,PATH=str(B)+':'+os.environ['PATH'],GIT_OPTIONAL_LOCKS='0',LEAN_NUM_THREADS='1')
baseenv.pop('LEAN_PATH',None)
ver=sp.check_output([B/'lean','--version'],text=True,env=baseenv).strip()
assert 'version 4.33.1,'in ver
for dep in cfg['packages']:
    p=project/cfg['packagesDir']/dep['name']
    def git(*args):
        return sp.check_output(['git','-C',p,*args],text=True,env=baseenv).strip()
    assert git('rev-parse','HEAD')==dep['rev']and not git('status','--porcelain','-uno')
    lib.append(p/'.lake/build/lib/lean')
def where(p):
    v=list(p)
    return dict(baseenv,LEAN_PATH=os.pathsep.join(map(str,[*v,*lib])))
def rel(n):return Path(*n.split('.')).with_suffix('.olean')
def get(n,paths):
    hits=sorted({(p/rel(n)).resolve()for p in paths if (p/rel(n)).is_file()})
    assert len(hits)==1 or (n=='WideOps'and len(hits)==2 and sha(hits[0])==sha(hits[1])),(n,hits)
    return hits[0]
flags=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
def check(n,paths,group,named=True,source=D):
    env=where(paths)
    file=source/(n+'.lean');target=O/group;obj=target/(n+'.olean')
    assert file.is_file()and not file.is_symlink()and not obj.is_symlink()
    t=file.read_text()
    assert not re.search(r'\b(sorry|sorryAx|admit|native_decide|ofReduceBool|run_tac)\b|^\s*(unsafe|axiom)\b',t,re.M)
    refs=re.findall(r'^import (\S+)',t,re.M)
    expected={s:get(s,paths+lib)for s in refs if s.split('.')[0]not in ('Lean','Std','Init')}
    got={Path(p).resolve()for p in sp.check_output([B/'lean','--deps',file.name],cwd=file.parent,
       env=env,text=True).splitlines()}
    assert {p for p in got if not p.is_relative_to(B.parent/'lib/lean')}==set(expected.values()),n
    start=time.monotonic()
    r=sp.run([B/'lean',*flags,'-o',obj,file.name],text=True,stdout=sp.PIPE,stderr=sp.STDOUT,
       cwd=file.parent,env=env)
    log=target/(n+'.log');log.write_text(r.stdout)
    if r.returncode or any(s in r.stdout for s in ('error:','sorryAx','ofReduceBool','declaration uses')):
        print(r.stdout[:1300],flush=True);raise SystemExit(r.returncode or 1)
    wanted=re.findall(r'^#print axioms (\S+)',t,re.M)
    reports={}
    for s in r.stdout.splitlines():
        if s.startswith("'")and 'axiom'in s:
            hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",s)
            assert hit and hit[1] not in reports,s
            a=hit[2].split(', ')if hit[2]else []
            assert set(a)<={'propext','Classical.choice','Quot.sound'},a
            reports[hit[1]]=a
    assert sorted(wanted)==sorted(reports)and (not named or wanted)
    record=dict(module=n,lean=ver,source=sha(file),object=sha(obj),log=sha(log),
       imports={k:sha(p)for k,p in expected.items()},reports=reports,
       seconds=round(time.monotonic()-start,3))
    save(target/(n+'.json'),record)
    print('PASS',group,n,record['seconds'],len(reports),'reports',flush=True)
    return record
def replay(mods,paths,group):
    env=where(paths)
    for n in mods:
        p=get(n,paths)
        r=sp.run([B/'leanchecker','--verbose',n],cwd=O/group,env=env,text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
        log=O/group/(n+'.reentry')
        log.write_text(r.stdout)
        assert not r.returncode and 'replaying '+n in r.stdout and 'found a problem'not in r.stdout,n
        print('PASS separate replay',group,n,sha(p),flush=True)
def v2():
    r=root('EDEN_V2')
    assert sha(r/'SHA256SUMS')=='95b21a498c89106ae6487a6a7ce842ea8645a2095482eaf0b4f12dee98f93bb5'
    j=r/'work/joint'
    assert load(j/'join.json')==load(r/'results/join.json')
    assert sha(j/'joined.tsv')==sha(r/'results/joined.tsv')
    return [j/'modules',j/'imports']
def anchor(paths):
    a=get('AxialSource',paths)
    assert sha(a)=='c949e4b8854708598487da34eb757207f4ce059b60f8c2a760f6662d4d504175'
    assert sha(G[0]/'EdenCommon.olean')==load(G[0]/'EdenCommon.json')['object']
    return a
def first():
    n='PaperBounds'
    assert sha(get(n,V1))==load(K/'results/receipts/PaperBounds.json')['object']
    check('EdenCommon',V1,'shared')
    anchor(V1)
    check('InMean',G+V1,'shared')
    check('ReviewOne',G+V1,'first')
    paths=G+[O/'first']+V1
    replay(['EdenCommon','InMean','PaperBounds','PaperAudit','ReviewOne'],paths,'first')
def third():
    paths=v2();anchor(paths)
    check('ReviewThree',G+paths,'third')
    replay(['PeakClosed','TheoremThree','TheoremAudit','ReviewThree'],G+[O/'third']+paths,'third')
def second():
    a=root('EDEN_FINITE')/'work'
    r=load(a/'result.json')
    paths=[a/'objects',a/'imports'];anchor(paths)
    for m in ('TheoremTwoAudit','TheoremTwo','TheoremTwoMargins'):
        assert sha(get(m,paths))==r['files'][m]
    check('ReviewTwo',G+paths,'second')
    replay(['ReviewTwo'],G+[O/'second']+paths,'second')
if __name__=='__main__':
    for action in sys.argv[1:]:
        {'first':first,'third':third,'second':second}[action]()

