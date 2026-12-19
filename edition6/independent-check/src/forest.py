from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from price import *
duo=ct.CDLL(str(root/'tmp'/'forest.dylib'))
fcheck=duo.forest
fcheck.restype=None
fcheck.argtypes=[ct.c_int]+[ct.c_void_p]*7+[ct.c_int]
@cache(None)
def shapes():
    w=array('q')
    for row in catalogue():
        for v in row:
            q,r=divmod(v<<58,M)
            w.extend((q,q+int(r!=0)))
    return w
def prices(d,u,v):
    t=monotonic()
    H=columns(d,u,v)
    C=[[min((x<<61)//UNIT,one)for x in col]for col in H]
    assert min(map(min,C))>=-one
    a=ints(x for col in zip(*C)for x in col)
    c=monotonic()
    left=calc(d,u,v,C)
    right=calc(-d,v,u,list(zip(*C)))
    g=monotonic()
    return H,a,left[2],right[2],left[4],round(c-t,3),round(g-c,3)
def inspect(case,depths):
    H,a,t2,t3,mins,s1,s2=prices(*case)
    for dep in depths:
        st=monotonic()
        stats=new(12);out=new(4*20000)
        fcheck(case[0],*map(addr,(shapes(),a,t2,t3,mins,stats,out)),dep)
        end=monotonic()
        print(case,dep,round(end-st,3),s1,s2,list(stats[:8]),list(out[:4]),flush=True)
if __name__=='__main__':
    for case in [(2,3,1),(4,1,7),(18,10,10),(19,8,6),(20,7,7),(1,7,0),(0,8,8),(0,0,0),(14,2,0)]:inspect(case,[3])
