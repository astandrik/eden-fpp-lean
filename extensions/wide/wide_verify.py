from pathlib import Path
import tempfile,hashlib,time,subprocess,re,json,os,sys
if not __debug__: raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
os.chdir(root)
cfg=json.loads(Path('height.json').read_text())
for name,dg in cfg['digests'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==dg
def report(phase,idx=None,count=None,m=None):
    k=dict(phase=phase)
    if idx is not None:k.update(step=idx,of=count)
    if m is not None:k['m']=m
    print("::orx:: "+json.dumps(k),flush=True)
assert sys.argv[1:] in ([],["--small"])
small=sys.argv[1:]==["--small"]
n=9 if small else cfg["width"]
cap=cfg["cap"]
c,z=cfg["cycles"],cfg["zeros"]
report("prepare")
with tempfile.TemporaryDirectory(prefix="eden_residues_") as folder:
    tmp=Path(folder)
    exe=tmp/"audit"
    subprocess.run(["clang++","-O3","-std=c++17","-DWIDE_TILT","wide_scalar.cpp","-o",str(exe)],check=True)
    subprocess.run([str(exe),"--selftest"],check=True,stdout=subprocess.DEVNULL)
    for name in ('run.py','capture.py'):
        f=tmp/name
        f.write_bytes(Path(name).read_bytes())
        f.chmod(0o644)
    tmp.chmod(0o755)
    print("Original input",cfg["digests"]["run.py"],"auditor",cfg["digests"]["wide_scalar.cpp"],flush=True)
    start=time.monotonic()
    report("export",0,8)
    cmd=["docker","run","--rm","--pull","never","--network","none","--cpus","1",
         "--memory","2g","--memory-swap","2g","--pids-limit","128","--read-only",
         "--tmpfs","/tmp:size=256m","--cap-drop","ALL","--security-opt","no-new-privileges",
         "-v",f"{tmp/'run.py'}:/work/run.py:ro","-v",f"{tmp/'capture.py'}:/work/capture.py:ro",
         "-w","/work","lts-biology-run:ba0c7bb96b07","timeout","-k","5","600","python","-I","-u","capture.py",str(n),str(cap),cfg["digests"]["run.py"],str(cfg['width'])]
    paths=[tmp/k for k in ("states","low","high")]
    sig=[hashlib.sha256() for _ in paths]
    seen=entries=units=0
    exit_counts=None
    p=subprocess.Popen(cmd,stdout=subprocess.PIPE)
    with paths[0].open('wb') as f0,paths[1].open('wb') as f1,paths[2].open('wb') as f2:
        for line in iter(p.stdout.readline,b''):
            if line.startswith(b'ROWS '):
                idx,size,e=map(int,line.split()[1:])
                assert idx==seen and 0<size<=24000 and 0<e<=size*6*n
                seen+=size
                entries+=e
                assert seen<=cfg['states'] and entries<=cfg['edges']
                for file,length,h in zip((f0,f1,f2),(size*(n+10),4*e,e),sig):
                    b=p.stdout.read(length)
                    assert len(b)==length
                    h.update(b)
                    file.write(b)
            elif line.startswith(b'TOTAL '):
                exit_counts=tuple(map(int,line.split()[1:]))
            else:
                print(line.decode().strip(),flush=True)
                if line.startswith(b'phase '):
                    units+=1
                    report("export",units,8)
    rc=p.wait()
    assert rc==0 and units==8 and exit_counts==(seen,entries)
    if not small:assert exit_counts==(cfg['states'],cfg['edges'])
    print("Export",n,seen,entries,*(h.hexdigest() for h in sig),round(time.monotonic()-start,3),flush=True)
    when=time.monotonic()
    output=subprocess.Popen([str(exe),str(n),*map(str,paths),str(cap),str(c),str(z),*map(str,cfg["modes"]),str(cfg["boost"])],text=True,stdout=subprocess.PIPE)
    states=0
    sweep=[]
    certs=[]
    report("geometry",0,4)
    for line in output.stdout:
        print(line,end='',flush=True)
        if line.startswith("verified phase="):
            states+=1
            report("geometry",states,4)
        if line.startswith("lifts="):
            report("prices",0,c+z)
        if line.startswith("sweep="):
            v=int(re.search(r'\bB=(\d+)',line)[1])
            sweep.append(v)
            report("prices",len(sweep),c+z)
        if line.startswith("CERT "):
            certs.append(line.strip())
            report("tilts",len(certs),3)
    rc=output.wait()
    assert rc==0 and states==4 and len(sweep)==c+z and len(certs)==3
    if not small:
        assert cfg['upper']==sweep[-1]
        if 'graph' in cfg: assert [h.hexdigest() for h in sig]==cfg['graph']
        assert sweep==cfg['checkpoints']
    else:
        if cfg.get('small_upper'): assert sweep[-1]==cfg['small_upper']
    sec=round(time.monotonic()-when,3)
    print("summary",n,seen,entries,sweep[-1],sec,flush=True)
    report("validation",1,1,dict(mu_upper=sweep[-1]/1e9,edges=entries,seconds=sec))
