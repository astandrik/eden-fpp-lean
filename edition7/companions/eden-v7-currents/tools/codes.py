from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import *
def extra():
    return [(x,u,3)for u in masks for x in range(-5,2)if
       any(k in occupied(u) and k+1 not in occupied(u) and x-2< -k<=x+3 for k in range(3))]
extra_codes=extra()
assert len(extra_codes)==47
meta=laws+tuple(extra_codes)
@cache(None)
def scalar(x,u):
    parts=[2*A+3*mark(i,1)*bias[1]+mark(i,2)*bias[2]for i in colors]
    assert sum(parts)==6*A and min(parts)>=0
    masses=[sum(a*p for a,p in zip(k,parts,strict=True))for k in zip(*(law(u,x,i)for i in colors),strict=True)]
    assert all(t%(6*A)==0 for t in masses) and min(masses)>=0 and sum(masses)==6*A*M
    return tuple(t//(6*A)for t in masses)
@cache(None)
def book():return catalogue()+tuple(scalar(x,u)for x,u,_ in extra_codes)
