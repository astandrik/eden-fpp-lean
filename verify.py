"""Reproduce the two bounds and the finite-distance calculation.

Use verified sources. All generated files go in temporary directories.
Never run Python with -O. See README.md for requirements and scope.
"""
from pathlib import Path
import argparse,hashlib,json,os,re,subprocess,sys,tempfile
if not __debug__:
    raise RuntimeError("Enable assertions")
ROOT=Path(__file__).resolve().parent
LEAN=ROOT/"lean"
RUN=ROOT/"runs"
EVIDENCE=ROOT/"evidence/eden-fpp-time-constant-z2"


def ensure(ok,why):
    if not ok:
        raise ValueError(why)


def command(args,cwd=ROOT,env=None):
    p=subprocess.run(args,cwd=cwd,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    if p.returncode:
        print(p.stdout[-3000:],file=sys.stderr)
        raise SystemExit(p.returncode)
    return p.stdout.strip()


def hashcheck():
    seen=set()
    for line in (ROOT/"SHA256SUMS").read_text().splitlines():
        h,name=line.split("  ",1)
        p=ROOT/name
        ensure(name not in seen and not p.is_symlink() and p.resolve().is_relative_to(ROOT),name)
        ensure(hashlib.sha256(p.read_bytes()).hexdigest()==h,name)
        seen.add(name)
    local={p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*.py") if ".lake" not in p.parts}
    ensure(local<=seen,"unlisted Python file")
    print("PASS:",len(seen),"SHA-256 digests",flush=True)


def strip():
    out=command([sys.executable, "-IB", str(ROOT/"check_strip.py")])
    ensure(out.endswith("PASS: independent strip certificate"), "strip check failed")
    print(out,flush=True)


def burnside():
    # The independent program finishes before any graph record is read.
    text=command([sys.executable,'-IBS',str(ROOT/'burnside.py'),'--details'])
    ensure(text==(RUN/'burnside.log').read_text().strip(),'Burnside fixed-point sums')
    rows=[line.split() for line in text.splitlines() if line.startswith('Words ')]
    ensure([r[1:3] for r in rows]==[['12','previous'],['13','previous'],['13','selective']],
           'Burnside comparison order')
    counts=[tuple(map(int,r[3:])) for r in rows]
    ensure(all(sum(x[:4])==x[4] for x in counts),'sum of phases')
    ensure(counts[0]==(2905521,4503917,4734601,3291146,15435185),'12-row baseline')
    ensure(counts[1][4]==57340813 and counts[2][4]<2**24<counts[1][4],'address threshold')
    g,o,t,m,n=counts[2]
    audit=(RUN/'new-scalar.log').read_text()
    ensure(f'N=13 limit=6 states={n} MTOG={m},{t},{o},{g} ' in audit,'phase inventory')
    ensure(f'conditions={8*n} starts={8*(g+o)} ' in audit,'mask and start inventory')
    print(*(line for line in text.splitlines() if not line.startswith('fix ')),sep='\n')
    print('PASS: independent count matches the 13-row graph',flush=True)


def point():
    txt=command([sys.executable,"-IB",str(ROOT/"finite.py")])
    ensure(txt==(RUN/"v5.log").read_text().strip(),"rational certificate")
    print(txt)
    command([sys.executable,'-IB',str(ROOT/'crosscheck.py')])
    print('PASS: independent rational check and negative controls')
    print("PASS: line, point, simultaneous coverage, mean and thirteen record mutations",flush=True)


def scalar(which,small=False):
    folder,inp,script,log={
        "lower":("rational","astandrik-8","beyond_check.py","lower-scalar"),
        "upper":("wide","astandrik-9","wide_verify.py","new-scalar")
    }[which]
    with tempfile.TemporaryDirectory(prefix="eden-check-") as tmp:
        path=Path(tmp)
        for f in (ROOT/"extensions"/folder).iterdir():
            if f.is_file() and f.suffix in (".py",".hpp",".cpp",".json"):
                (path/f.name).write_bytes(f.read_bytes())
        if inp:
            (path/"run.py").write_bytes((EVIDENCE/inp/"run.py").read_bytes())
        args=[sys.executable,"-IB",str(path/script)]
        if small:
            args.append("--small")
        data=command(args,path)
        print(data,flush=True)
        if small:
            ensure("summary 9 63451 852349 444434594" in data,"nine-row geometry")
            return
        ref=(RUN/(log+".log")).read_text()
        if which=="lower":
            tags=("ARRAY ","width ","R7 valid ","R8 valid ","R9 valid ","R10 valid ",
                  "equal maxima count","unequal maxima count","signed tail test ","scaled tail ",
                  "positivity margin times ","independent positivity ","finite pairs ",
                  "negative control ","PASS mu >=","accepted ","rejected ")
            ensure("accepted 13728496 3843339737" in data,"lower rate")
        else:
            tags=("sweep=","lifts=","OK scale=","CERT ")
            dig=r"^Export 13 13448351 247562138 ([a-f0-9]{64} [a-f0-9]{64} [a-f0-9]{64}) "
            matches=re.findall(dig,data,re.M)
            ensure(len(matches)==1 and matches==re.findall(dig,ref,re.M),"physical graph")
        def controls(text):
            return [x for x in text.splitlines() if x.startswith(tags)]
        ensure(controls(data)==controls(ref) and bool(controls(data)),which+" controls")
    print("PASS: regenerated scalar controls for",which,flush=True)


def lean(project,only_harris=False,only_draft=False,only_plane=False):
    project=Path(project).resolve()
    env=os.environ.copy()
    env['ELAN_TOOLCHAIN']=(LEAN/'lean-toolchain').read_text().strip()
    env.pop('LEAN_PATH',None)
    v=command(['lean','--version'],LEAN,env)
    ensure('version 4.33.1,' in v, v)
    manifest=json.loads((LEAN/'lake-manifest.json').read_text())
    paths=[]
    for dep in manifest['packages']:
        p=project/manifest['packagesDir']/dep['name']
        ensure(command(['git','rev-parse','HEAD'],p,env)==dep['rev'],dep['name'])
        ensure(not command(['git','--no-optional-locks','status','--porcelain','-uno'],p,env),'changed package '+dep['name'])
        lib=p/'.lake/build/lib/lean'
        if lib.exists():
            paths.append(str(lib.resolve()))
        if dep['name']=='mathlib':
            ensure((lib/'Mathlib.olean').is_file(),'Missing compiled Mathlib')
    print(v, len(manifest['packages']),'locked revisions matched.',flush=True)
    with tempfile.TemporaryDirectory(prefix='eden_lean_') as t:
        env['LEAN_PATH']=os.pathsep.join([t]+paths)
        counts={'CheckConditional':10,'CheckRebalance':3,'CheckLift':5,'CheckMixed':4,'CheckJoint':3,'CheckRate384':3,'CheckSpan':4,'CheckTilt':8,'CheckRefined':4,'CheckWindow':3,'CheckStrong':4,'CheckMillion':4,'CheckKernel':4,'CheckGamma':10,'CheckChain':7,'CheckCascade':4,'CheckTriple':4,'CheckTargets':4,'CheckSeparate':3,'CheckLongWindows':7,'CheckTen':6,'CheckRationalLimit':9,'CheckRanges':23,'CheckDraft':4}
        original=['Conditional','CheckConditional','Rebalance','CheckRebalance','Lift','CheckLift','Mixed','CheckMixed','Joint','CheckJoint','Rate384','CheckRate384','Span','CheckSpan','Tilt','CheckTilt','Refined','CheckRefined','Window','CheckWindow','Strong','CheckStrong','Million','CheckMillion','Kernel','CheckKernel','Gamma','CheckGamma','Chain','CheckChain','Cascade','CheckCascade','Triple','CheckTriple','Targets','CheckTargets','Separate','CheckSeparate','LongWindows','CheckLongWindows','Ten','CheckTen','RationalLimit','CheckRationalLimit','ExpChecks','Ranges','CheckRanges']
        extra=['Harris','HarrisLimits','HarrisPassage','HarrisJoint','HarrisBridge','CheckHarris']
        counts['CheckHarris']=35
        plane=['Plane','CheckPlane']
        counts['CheckPlane']=12
        final=['Draft','CheckDraft']+plane
        draft=['Mixed','Tilt','RationalLimit','CheckRationalLimit','ExpChecks','Ranges','CheckRanges']+extra+final
        everything=original+extra+final
        wanted=plane if only_plane else (extra if only_harris else (draft if only_draft else everything))
        checked=set()
        actual={p.stem for p in LEAN.glob("*.lean")}
        ensure(actual==set(everything),"Lean module inventory")
        for mod in wanted:
            out=Path(t)/(mod+'.olean')
            log=command(['lean','-j1','-DautoImplicit=false','-DrelaxedAutoImplicit=false',
                         *(['-DwarningAsError=true'] if mod in draft else []),
                         '-o',str(out),mod+'.lean'],LEAN,env)
            ensure(out.is_file() and 'declaration uses ' not in log,'compile '+mod)
            if mod.startswith('Check'):
                reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log)
                names=set(re.findall(r'^#print axioms (\S+)',(LEAN/(mod+'.lean')).read_text(),re.M))
                ensure(len(reports)==len(names) and set(k for k,_ in reports)==names,mod)
                ensure(len(names)==counts[mod],mod)
                ensure(not (names & checked),mod+' duplicate audit name')
                checked.update(names)
                if mod=='CheckHarris':
                    ensure(len(re.findall(r'^example\b',(LEAN/'CheckHarris.lean').read_text(),re.M))==6,'contracts')
                    print(log,flush=True)
                if mod=='CheckDraft':
                    ensure(len(re.findall(r'^example\b',(LEAN/'CheckDraft.lean').read_text(),re.M))==2,'final probability contracts')
                    print(log,flush=True)
                if mod=='CheckPlane':
                    ensure(len(re.findall(r'^example\b',(LEAN/'CheckPlane.lean').read_text(),re.M))==2,'plane contracts')
                    print(log,flush=True)
                for ident,ax in reports:
                    ensure(set(re.split(r',\s*',ax)) <= {'propext','Quot.sound','Classical.choice'},ident)
                print(mod,len(reports),'axiom checks passed',flush=True)
        expected=12 if only_plane else (35 if only_harris else (83 if only_draft else 187))
        ensure(len(checked)==expected,'number of distinct declarations')
        print('PASS:',expected,'distinct axiom lists across',len(wanted),'Lean modules',flush=True)
        proof=command(['leanchecker','-v',*wanted],LEAN,env)
        seen=re.findall(r'^replaying (\S+)$',proof,re.M)
        ensure(set(seen)==set(wanted) and len(seen)==len(wanted),'kernel replay inventory')
        print(proof,flush=True)
        print('PASS:',2 if only_plane else (6 if only_harris else 10),'literal checks and kernel replay of',len(wanted),'modules',flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strip",action="store_true",help="verify the local potential and regenerate the strip table")
    parser.add_argument("--point",action="store_true",help="exact arithmetic from recorded inputs")
    parser.add_argument("--certificates",action="store_true",help="run the original lower proposal and width-13 program using Docker")
    parser.add_argument("--small",action="store_true",help="small tilt and geometry replay")
    parser.add_argument("--scalar",choices=["upper","lower"],help="full C++ audit")
    parser.add_argument("--lean-project",type=Path,help="path containing the pinned .lake/packages")
    parser.add_argument("--harris-project",type=Path,help="check only the Harris extension with the pinned packages")
    parser.add_argument("--draft-project",type=Path,help="check the 17 modules for the current conclusions")
    parser.add_argument("--plane-project",type=Path,help="check the two plane modules with pinned dependencies")
    parser.add_argument("--burnside",action="store_true",help="verify the ordinary-word orbit counts against the export")
    a=parser.parse_args()
    hashcheck()
    if a.burnside or a.point:
        burnside()
    if a.strip or a.point:
        strip()
    if a.point:
        point()
    if a.certificates:
        subprocess.run([sys.executable,"-IB",str(ROOT/"certificates.py")],cwd=ROOT,check=True)
    if a.small:
        scalar("upper",True)
    if a.scalar:
        scalar(a.scalar)
    if a.lean_project:
        lean(a.lean_project)
    elif a.harris_project:
        lean(a.harris_project,only_harris=True)
    elif a.draft_project:
        lean(a.draft_project,only_draft=True)
    elif a.plane_project:
        lean(a.plane_project,only_plane=True)


if __name__=="__main__":
    main()
