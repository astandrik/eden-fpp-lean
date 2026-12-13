from pathlib import Path
import hashlib,subprocess,tempfile,time,json,os,re
if not __debug__:raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
os.chdir(root)
cfg=json.loads(Path("audit.json").read_text())
for name,dg in cfg['digests'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==dg
def msg(phase,idx=None,count=None,m=None):
    k=dict(phase=phase)
    if idx is not None:k.update(step=idx,of=count)
    if m is not None:k['m']=m
    print("::orx:: "+json.dumps(k),flush=True)
rate,d=cfg['rate'],cfg['cut']
msg("prepare")
start=time.monotonic()
print('Original',cfg['digests']['run.py'],'auditor',cfg['digests']['beyond_scalar.cpp'])
with tempfile.TemporaryDirectory(prefix="eden_five_") as folder:
    tmp=Path(folder)
    exe=tmp/"audit"
    subprocess.run(["clang++","-O3","-std=c++17","-Wall","-Wextra","-Werror","beyond_scalar.cpp","-o",str(exe)],check=True)
    for name in ('run.py','capture.py'):
        f=tmp/name
        f.write_bytes(Path(name).read_bytes())
        f.chmod(0o644)
    tmp.chmod(0o755)
    cmd=["docker","run","--rm","--pull","never","--network","none","--cpus","1",
         "--memory","2g","--memory-swap","2g","--pids-limit","128","--read-only",
         "--tmpfs","/tmp:size=256m","--cap-drop","ALL","--security-opt","no-new-privileges",
         "-v",f"{tmp/'run.py'}:/work/run.py:ro","-v",f"{tmp/'capture.py'}:/work/capture.py:ro",
         "-w","/work","lts-biology-run:ba0c7bb96b07","timeout","-k","5","600","python","-I","-u","capture.py",cfg['digests']['run.py'],str(rate),str(d)]
    sizes=[8*14**6]*2+[8*9**7]*2+[8*6**8]*2+[8*(d+1)**9]*2+[8*4**10]*2
    table=tmp/'witness'
    p=subprocess.Popen(cmd,stdout=subprocess.PIPE)
    i=0
    msg("search",0,4)
    with table.open('xb') as f:
        for line in iter(p.stdout.readline,b''):
            if not line.startswith(b'ARRAY '):
                print(line.decode().strip(),flush=True)
                if line.startswith(b'six-row proposal'):msg("search",1,4)
                if line.startswith(b'seven-row proposal'):
                    msg("search",2,4)
                if line.startswith(b"eight-row proposal"):
                    msg("search",3,4)
                if line.startswith(b"nine-row proposal"):
                    msg("search",4,4)
                    msg("tables",0,10)
                continue
            _,n,h=line.decode().split()
            assert i<10 and int(n)==sizes[i] and h==cfg['arrays'][i]
            raw=p.stdout.read(sizes[i])
            assert len(raw)==sizes[i] and hashlib.sha256(raw).hexdigest()==h
            f.write(raw)
            del raw
            i+=1
            print("ARRAY",i,n,h,flush=True)
            msg("tables",i,10)
    rc=p.wait()
    assert rc==0 and i==10
    # Compute the linear positivity margin independently of NumPy.
    from array import array
    import sys
    minima=[]
    with table.open('rb') as f:
        for i in range(0,10,2):
            x=array("q")
            assert x.itemsize==8
            x.fromfile(f,sizes[i]//8)
            if sys.byteorder!='little':x.byteswap()
            minima.append(min(v for v in x if v>0) if i==0 else min(0,min(x)))
            f.seek(sizes[i+1],1)
        assert f.tell()==sum(sizes)
    lin=sum((j+6)*m for j,m in enumerate(minima))
    dou=sum((1<<j)*m for j,m in enumerate(minima))
    print("independent positivity",minima,dou,lin,flush=True)
    assert dou==cfg["dyadic"] and lin==cfg["linear"] and min(lin,dou)>0
    calls=0
    def check(r):
        global calls
        print("replay",r,flush=True)
        reply=subprocess.run([str(exe),str(r),str(d),"3",str(table)],text=True,capture_output=True,timeout=240)
        print(reply.stdout,flush=True)
        calls+=1
        if reply.returncode!=0:
            assert reply.returncode==1 and 'rounded final inequality failed' in reply.stderr
            print("rejected",r,flush=True)
            msg("scalar",min(calls,11),12)
            return None
        value=int(re.search(r'^PASS mu >= (\d+)/10000000000$',reply.stdout,re.M)[1])
        assert 'finite pairs 187016148\n' in reply.stdout and f"positivity margin times 16 {dou}\n" in reply.stdout
        print('accepted',r,value,flush=True)
        msg("scalar",min(calls,11),12,dict(mu_lower=value/1e10))
        return value
    assert check(rate)==cfg["lower"]
    assert check(13680000) is None
    good,bad=rate,13728400
    best=cfg['lower']
    assert best is not None and check(bad) is None
    # Keep one passing and one failing grid rate. The local inequalities
    # use signed tables, so adjacency does not imply a global minimum.
    while good-bad>1:
        probe=(good+bad)//2
        value=check(probe)
        if value is not None: good,best=probe,value
        else: bad=probe
    assert best>=cfg["lower"]
    # Alter one word in f10 and require a support or reversal rejection.
    with table.open('r+b') as f:
        f.seek(sum(sizes[:-1]))
        assert f.read(8)==bytes(8)
        f.seek(sum(sizes[:-1]))
        f.write((1).to_bytes(8,'little'))
    neg=subprocess.run([str(exe),str(rate),str(d),"3",str(table)],text=True,capture_output=True,timeout=240)
    assert neg.returncode==1 and 'reflection mismatch' in neg.stderr
    print('negative control rejected altered f10',flush=True)
    msg("scalar",12,12,dict(mu_lower=best/1e10))
    print("summary",rate,d,cfg['lower'],"additional",good,best,"rejected",bad,"rate checks",calls,round(time.monotonic()-start,3),flush=True)
