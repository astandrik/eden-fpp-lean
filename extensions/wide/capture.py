"""Read the source as a module in an isolated sandbox. Capture
ordinary rows and raw unordered code arrays before nibble packing."""
import hashlib
from pathlib import Path
import numpy as np
import sys
n=int(sys.argv[1])
cap=int(sys.argv[2])
assert 6<=n<=14
src=Path("/work/run.py").read_text()
assert hashlib.sha256(src.encode()).hexdigest()==sys.argv[3]
width=int(sys.argv[4])
assert width in (13,14)
needle=f"\nN = {width}\n"
assert src.count(needle)==1 and (n==width or n==9)
src=src.replace(needle,f"\nN = {n}\n")
scope={"__name__":"capture_three"}
exec(compile(src,"/work/run.py","exec"),scope)
assert scope['BUDGET']==cap
old=scope['block']
cursor=slots=0
def output(p,start,a,tables,available,tags):
    global cursor,slots
    record=old(p,start,a,tables,available,tags)
    first,count,length,rec,low,high=record
    assert start==cursor==first and len(low)==len(high)
    stop=start+len(a)
    out=np.empty((len(a),n+10),dtype=np.uint8)
    out[:,:n]=scope['words'](p,a).T
    out[:,n:n+3]=tags[start:stop]
    out[:,n+3]=p
    out[:,n+4]=count
    out[:,n+5]=length
    for j in range(4):
        out[:,n+6+j]=(rec>>(8*j))&255
    print('ROWS',start,len(a),len(low),flush=True)
    for data in (out,low.astype('<u4',copy=False),high):
        sys.stdout.buffer.write(data.tobytes())
    sys.stdout.buffer.flush()
    cursor=stop
    slots+=len(low)
    return record
scope['block']=output
data,total,_,_=scope['graph']()
assert cursor==total
print('TOTAL',total,slots,flush=True)
