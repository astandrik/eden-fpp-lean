"""Local verification with the already built Eden modules, no Lake tasks."""
import os,sys,subprocess as sp,time,hashlib,json,re
from pathlib import Path
assert __debug__
D=Path(__file__).resolve().parent
R=Path(os.environ['EDEN_OBJECTS'])
W=R/'work/wide';A=W/'proof';LOW=R/'eden-lower-kernel/work'
bin=Path(os.environ['EDEN_LEAN_BIN'])
project=Path(os.environ['EDEN_PROJECT'])
sha=lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
pins=LOW/'source/lake-manifest.json'
assert sha(pins)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
cfg=json.loads(pins.read_text())
libs=[project/cfg['packagesDir']/m['name']/'.lake/build/lib/lean' for m in cfg['packages']]
local=[D,A/'math',A/'checked',A/'common',W/'core/sectors',LOW/'build']
env=dict(os.environ,PATH=str(bin)+os.pathsep+os.environ['PATH'],
         LEAN_PATH=os.pathsep.join(map(str,[*local,*libs])),GIT_OPTIONAL_LOCKS='0',ORX_NO_UPDATE_CHECK='1')
cmd=[bin/'lean','-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
def setup():
    version=sp.check_output([bin/'lean','--version'],cwd=D,env=env,text=True).strip()
    assert version==json.loads((LOW/'audit/index.json').read_text())['lean']
    for dep in cfg['packages']:
        repo=project/cfg['packagesDir']/dep['name']
        assert sp.check_output(['git','-C',repo,'rev-parse','HEAD'],env=env,text=True).strip()==dep['rev']
        assert not sp.check_output(['git','-C',repo,'status','--porcelain','-uno'],env=env,text=True)
    assert len(libs)==9
    print(version,'nine revisions matched',flush=True)
def compile(m):
    assert re.fullmatch(r'[A-Za-z0-9_]+',m)
    src=D/(m+'.lean');out=src.with_suffix('.log');target=src.with_suffix('.olean')
    text=src.read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide|unsafe|run_tac|ofReduceBool)\b',text)
    t0=time.monotonic()
    with out.open('w')as stream:
        q=sp.Popen([*cmd,'-o',target.name,src.name],cwd=D,env=env,stdout=stream,stderr=sp.STDOUT)
        pid,status,usage=os.wait4(q.pid,0)
        q.returncode=os.waitstatus_to_exitcode(status)
    wall=round(time.monotonic()-t0,3)
    s=out.read_text()
    wanted=re.findall(r'^#print axioms (\S+)',text,re.M)
    got=re.findall(r"^'([^']+)' depends on axioms:\s*\[([^\]]*)\]",s,re.M)
    got.extend((k,'')for k in re.findall(r"^'([^']+)' does not depend on any axioms$",s,re.M))
    if q.returncode or 'sorryAx' in s or 'error:' in s or sorted(wanted)!=sorted(k for k,a in got):
        print(m,s[:2000],flush=True);return False
    assert all(set(filter(None,a.split(', ')))<={'propext','Quot.sound','Classical.choice'}for k,a in got),m
    entry=dict(module=m,sha256=sha(src),object=sha(target),log=sha(out),wall=wall,
               cpu=round(usage.ru_utime+usage.ru_stime,3),rss=usage.ru_maxrss,
               flags=cmd[1:],axioms=dict(got))
    src.with_suffix('.json').write_text(json.dumps(entry,indent=2)+'\n')
    print(m,wall,'s',entry['rss'],'rss',len(wanted),'axioms',flush=True)
    return True
if __name__=='__main__':
    for m in sys.argv[1:]:
        if m=='--pins':setup()
        elif not compile(m): sys.exit(1)
