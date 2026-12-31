"""Generate one explicit isolated set for each exclusion recorded by the signatures."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from filter import *
TAGS=(0,1,3,9,17,33,51,129)
def word(u,q,h):
    w,x=divmod(q,4)
    t=sig(u,w,h-4,x-6)
    z=sides(u,w,h-4,x-6)
    return TAGS.index(t)+sum(b<<(3+3*a)for a,b in z.items())
def legal(d,u,v):
    return sum(1<<(8*i+j)for i,l in enumerate(TAGS)for j,r in enumerate(TAGS) if l and r and not unlinked(d,u,v,l,r))
def packed():
    cert=sum(word(u,q,h)<<(27*((11*0+u)*396+h*44+q))for u in masks for h in range(9)for q in range(44))
    pairs=sum(legal(d,u,v)<<(64*(121*d+11*u+v))for d in range(5)for u in masks for v in masks)
    return cert,pairs
