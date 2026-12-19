"""Check every class and its projection ray certificate, including all alignments.
Read-only on numerical inputs. Writes only the final machine-readable summary.
"""
from pathlib import Path
from array import array
from collections import Counter
import ctypes as ct,os,hashlib,sys,time,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import root,catalogue,plan,load,sha,spare
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
assert sys.byteorder=='little' and array('q').itemsize==8
dll=ct.CDLL(str(root/'tmp/proof_check.dylib'))
fn=dll.verify;fn.argtypes=[ct.c_int,ct.c_int]+[ct.c_void_p]*7
fn.restype=ct.c_int
def packed(seq):return array('q',seq)
from pointers import addr as p
weight=packed(a for row in catalogue()for m in row for a in (m>>143,(m+(1<<143)-1)>>143))
def readfile(key):
    d,u,v=key
    st='%02d-%02d-%02d'%(d,u,v)
    raw=(root/'tmp/grid'/(st+('.no'if d<=2 else'.bin'))).read_bytes()
    expected=load((root/'data/survey'/(st+'.json')).read_bytes())
    assert expected['case']==list(key) and sha(raw)==expected['adjusted']
    q=array('q',raw)
    assert len(q)==(159+3*d)*159
    return q
def align(key,e,D):
    assert key[0]<=e<=20
    C=readfile(key);offset=3*(e-key[0])
    for i in range(159+3*e):
        j=max(0,i-offset)
        a=D[159*i:159*(i+1)];b=C[159*j:159*(j+1)]
        if not all(s<=t for s,t in zip(a,b,strict=True)):
            raise AssertionError((key,i,j))
def run():
    start=time.monotonic();ledger=root/'data/classes'
    cfg=load((ledger/'plan.json').read_bytes())
    totals=[0]*5;used=[];seq=[];combined=hashlib.sha256();formCount=0
    for key in cfg['trivial']:
        assert min(readfile(key))>=0
        used.append(tuple(key))
    for serial,name in enumerate(cfg['cover'],1):
        path=ledger/(name+'.json')
        info=load(path.read_bytes())
        combined.update(path.read_bytes())
        e=info['d'];z=info['zone'];spec=info['recipe'];groups=spec['groups']
        data=(root/'tmp/class'/(name+'.bin')).read_bytes()
        assert sha(data)==info['matrix']
        D=array('q',data);n=159+3*e;assert len(D)==n*159
        support=sorted(j for j in range(159)if any(D[j::159]))
        assert set(support)<=set(spec['cols'])
        for k in z:align(k,e,D);used.append(tuple(k))
        H=e+78
        select=packed([-1])*(H*828);tags=array('q');rays=array('q')
        for idx,g in enumerate(groups):
            tags.append(g['pivot'])
            b=packed([0])*159
            for k,v in g['beta']:assert b[k]==0;b[k]=v
            rays.extend(b)
            t=0
            for length,mask in g['runs']:
                assert 0<=mask<1<<H and 0<length<=828-t
                while mask:
                    bit=mask&-mask;h=bit.bit_length()-1;mask-=bit
                    a=h*828+t
                    assert select[a:a+length]==packed([-1])*length
                    select[a:a+length]=packed([idx])*length
                t+=length
            assert t==828
        summary=packed([0])*5;failure=packed([0])*3
        status=fn(n,len(tags),*map(p,[weight,D,rays,tags,select,summary,failure]))
        assert status==0,(name,status,list(failure))
        assert sum(summary[:2])==len(groups)*828*78 and sum(summary[2:4])==H*828*159
        assert summary[4]==spec['summary'][0]
        formCount+=len(groups)
        for i,v in enumerate(summary):totals[i]+=v
        seq.append(dict(name=name,hash=sha(path.read_bytes()),active=len(spec['cols']),summary=list(summary)))
        if serial%10==0:print('verified',serial,len(used),round(time.monotonic()-start,2),flush=True)
    assert sorted(used)==sorted(plan)
    result=dict(blocks=len(used),trivial=len(cfg['trivial']),classes=len(seq),rays=formCount,
                totals=totals,source=combined.hexdigest(),items=seq,hashes={
                p.relative_to(root).as_posix():sha(p.read_bytes())for p in [Path(__file__).resolve(),
                root/'src/proof_check.cpp',root/'src/pointers.py',root/'tmp/proof_check.dylib',ledger/'plan.json',
                root/'data/integer.json',root/'data/survey/summary.json']})
    spare(root/'data/classes_audited.json',(json.dumps(result,separators=(',',':'),sort_keys=True)+'\n').encode())
    print('PASS',result['source'],totals,'classes',len(seq),'rays',formCount,'elapsed',round(time.monotonic()-start,2))
if __name__=='__main__':run()
