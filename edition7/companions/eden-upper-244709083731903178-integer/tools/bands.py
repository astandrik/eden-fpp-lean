from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from witness import *
@cache(None)
def band(u,i):
    return sum(1<<(128*q+s)for q in range(44)for s in range(98)if
        sig(u,q//4,clamp(s-43),q%4-6)==TAGS[i])
def sidekeys(d,u,v):
    return [(sum(band(u,TAGS.index(i)) for i in ll),sum(band(v,TAGS.index(i))for i in rr))for ll,rr in rect(min(d,4),u,v)]
