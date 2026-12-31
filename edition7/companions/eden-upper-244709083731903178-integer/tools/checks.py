"""Local exact replay of the grouped certificate, independent of the discovery code."""
import ctypes as ct
from array import array
import sys,os,time
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bands import band,legal,TAGS
from filter import meta,gate,N,plan,book
from read_witness import root,sha,load,spare
from functools import lru_cache
from collections import Counter
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
assert N==875 and sys.byteorder=='little'and array('q').itemsize==8
def runlib(f,*args):
    raw=tuple(map(lambda a:a.buffer_info()[0] if isinstance(a,array)else a,args))
    return f(*raw)
dll=ct.CDLL(str(root/'tmp/verify.dylib'))
viz=dll.verify_projection;viz.argtypes=[ct.c_int]*3+[ct.c_void_p]*8;viz.restype=ct.c_int
cmp0=dll.verify_grid;cmp0.argtypes=[ct.c_int,ct.c_void_p,ct.c_void_p,ct.c_int,ct.c_void_p];cmp0.restype=ct.c_int
def zeros(n):return array('q',[0])*n
weights=array('q',(v for q in book()for x in q for v in (x//(1<<143),-(-x//(1<<143)))))
assert len(weights)==2*N*78
@lru_cache(4)
def expand(x):
    q=[(4*u+gate(p,c)+6)*128 for p,u,c in meta]
    return array('q',((x>>(a+s))&1 for s in range(98)for a in q))
def validate_record(r,d):
    n=159+3*d
    scale=r['cost'];assert 12<=scale<=62
    left=expand(int(r['left'],16));right=expand(int(r['right'],16))
    chosen=zeros((78+d)*N)
    m=len(r['groups'])
    signs=zeros(159*m)
    for j,g in enumerate(r['groups']):
        assert g['pivot']==-1
        for k,v in g['beta']:
            assert 0<=k<159 and v and not signs[159*j+k]
            signs[159*j+k]=v
        p=0
        for cnt,mask in g['runs']:
            assert 0<cnt<=N-p and 0<=mask<1<<(78+d)
            while mask:
                bit=mask & -mask
                s=bit.bit_length()-1
                a=N*s+p
                for pos in range(a,a+cnt):
                    assert not chosen[pos] and left[pos]
                    chosen[pos]=j+1
                mask-=bit
            p+=cnt
        assert p==N
    assert sum(k>0 for k in chosen)==r['summary'][0]
    return n,m,scale,weights,signs,chosen,left,right
def projected(c,r,d,control=False):
    n,m,scale,q,beta,selected,L,R=validate_record(r,d)
    assert len(c)==n*159
    stats=zeros(7);bad=zeros(4)
    if control:
        assert m>0
        missing=zeros(len(selected))
        status=runlib(viz,n,m,scale,q,c,beta,missing,L,R,stats,bad)
        assert status==2
        print('rejected empty prices',list(bad))
        altered=beta[:];altered[:159]=array('q',[-1])*159
        assert runlib(viz,n,m,scale,q,c,altered,selected,L,R,stats,bad)==1
        print('rejected negative ray',list(bad))
        stats=zeros(7);bad=zeros(4)
    status=runlib(viz,n,m,scale,q,c,beta,selected,L,R,stats,bad)
    assert not status,(status,list(bad))
    assert sum(stats[:3])==m*N*78 and sum(stats[3:6])==159*N*(78+d)
    assert stats[6]==r['summary'][0]
    return stats
