"""Run the unaltered width-13 program and the original lower proposal in separate offline containers."""
import json, hashlib, subprocess, sys
from pathlib import Path
from fractions import Fraction
import time

ROOT=Path(__file__).resolve().parent
PROJECT=ROOT/"evidence"/"eden-fpp-time-constant-z2"
IMAGE="lts-biology-run:ba0c7bb96b07"
CASES={
    "lower":("astandrik-8","a72e1b4541c78cc3bde53c35f1aa073b62c8837ab5a7ebc995b28b321b9c499d",
             ("0.3843338617","0.466750898")),
    "upper":("astandrik-9","72c3e2e5ccb5eebd857c408bc4c994dbed306b047447659ca45ae2775a6bd088",
             ("0.30","0.434953314"))
}

def run(name):
    folder,checksum,expected=CASES[name]
    source=PROJECT/folder/"run.py"
    if hashlib.sha256(source.read_bytes()).hexdigest()!=checksum:
        raise ValueError(f"{name} source digest mismatch")
    args=["docker","run","--rm","--pull","never","--network","none","--cpus","1",
          "--memory","2g","--memory-swap","2g","--pids-limit","128","--read-only",
          "--tmpfs","/tmp:size=256m","--cap-drop","ALL","--security-opt","no-new-privileges",
          "--user","65534:65534","-e","OPENBLAS_NUM_THREADS=1","-e","OMP_NUM_THREADS=1",
          "-v",f"{source}:/work/run.py:ro","-w","/work",IMAGE,
          "timeout","-k","5","600","python","-I","-B","-u","run.py"]
    start=time.monotonic()
    print("Checking",name,checksum,flush=True)
    with subprocess.Popen(args,stdout=subprocess.PIPE,text=True) as proc:
        last=None
        for line in proc.stdout:
            print(line,end="",flush=True)
            if line.strip():
                last=line
        if proc.wait()!=0:
            raise RuntimeError(f"{name} exited with code {proc.returncode}")
    result=tuple(map(Fraction,json.loads(last)["interval"]))
    if tuple(map(Fraction,expected))!=result:
        raise ValueError(f"unexpected {name} interval {result}")
    print("PASS",name,*expected,round(time.monotonic()-start,2),"seconds",flush=True)
    return result

if __name__=="__main__":
    if len(sys.argv)==1:
        low=run("lower")[0]
        high=run("upper")[1]
        if not Fraction(1153,3000)<low<high:
            raise ValueError("empty intersection or wrong lower endpoint")
        print("PASS baseline lower and width-13 upper",low,high,flush=True)
        print("For the final lower endpoint use verify.py --scalar lower.")
    elif len(sys.argv)==2 and sys.argv[1] in CASES:
        run(sys.argv[1])
    else:
        sys.exit("Usage: python3 -IB certificates.py [lower|upper]")
