"""Run in the offline, read-only project image. Only the ten raw
integer arrays cross the boundary. The checker recomputes all costs."""
from pathlib import Path
import hashlib,sys
if not __debug__: raise RuntimeError("Enable assertions")
source=Path("/work/run.py").read_bytes()
assert hashlib.sha256(source).hexdigest()==sys.argv[1]
ns={"__name__":"capture_integer_witnesses"}
exec(compile(source,'/work/run.py','exec'),ns)
rate,d=map(int,sys.argv[2:4])
assert ns["TEST_RATE"]==rate and ns['DCUT']==5 and d==4
ns["start_time"]=ns["monotonic"]()
original=ns['audit']
seen=[]
def capture(g,f,*args,**kw):
    if ns['RATE']==rate:
        seen.append(ns['R'])
        for array in (g,f):
            raw=array.astype("<i8",copy=False).tobytes()
            print("ARRAY",len(raw),hashlib.sha256(raw).hexdigest(),flush=True)
            sys.stdout.buffer.write(raw)
            sys.stdout.buffer.flush()
            del raw
        if ns['R']==10:return
    return original(g,f,*args,**kw)
ns['audit']=capture
ns['lower_bound']()
assert seen==[6,7,8,9,10]
