"""Independent exact sign checker with restartable, version-bound receipts."""
import sys,os,subprocess,platform,hashlib,struct,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from forest import *

def coord(d,h,id):
    assert -43<=h<=34+d and 0<=id<828
    law=catalogue()[id]
    pairs=defaultdict(int)
    for k,v in enumerate(law):
        i=max(0,3*(h+18)+k)
        if i<3*(53+d) and v:pairs[i]+=v
    assert sum(pairs.values())<=M
    return pairs
def margin(H,d,u,v,h,l,k,r):
    x=coord(d,h,l);y=coord(0,k,r)
    val=sum(b*sum(w*H[j][i] for i,w in x.items()) for j,b in y.items())
    if abs(h)<=2:val+=M*sum(w*tpart(u,v,d,h,l,j)for j,w in y.items())
    if abs(k)<=2:val+=M*sum(w*tpart(v,u,-d,k,r,i)for i,w in x.items())
    return val
def bindings():
    seq=[root/'src'/f for f in ('kernel.py','price.py','forest.py','columns.py','price.cpp','forest.cpp','read_witness.py','verify.py','pointers.py')]
    seq += [root/'tmp/price.dylib',root/'tmp/forest.dylib',root/'data/integer.json']
    return {str(f.relative_to(root)):sha(f.read_bytes())for f in seq}
def block(case,bad=False):
    d,u,v=case
    H,a,t2,t3,mins,tc,tj=prices(d,u,v)
    assert len(t2)==4140*159 and len(t3)==4140*(159+3*d)
    for h in offsets:
        assert all(projJ(u,h,k)==projJ(v,h,k)==(0,)*9 for k in (825,826,827))
    stats=new(12);out=new(4*20000)
    fcheck(d,*map(addr,(shapes(),a,t2,t3,mins,stats,out)),3)
    flags=list(zip(*[iter(out[:4*stats[4]])]*4))
    if stats[7] or stats[5]:
        if bad:return flags
        print('uncertified',case,list(stats),flags[:6],flush=True)
        raise AssertionError('uncertified')
    assert stats[6]==78*828
    assert stats[0]==stats[1]*2-78 and len(flags)==len(set(flags))==stats[4]
    worst=None
    for key in flags:
        score=margin(H,*case,*key)
        if worst is None or score<worst[0]:worst=(score,key)
    if bad:return flags
    assert worst is None or worst[0]>=0,(case,worst)
    # Full matrix hash and six independently evaluated direct entries per block.
    md=hashlib.sha256()
    for j,col in enumerate(H):
        for i,c in enumerate(col):
            md.update(c.to_bytes(60,'little',signed=True))
    ys=[(0,0),(63,63),(72+3*d,62),(114+3*d,76),(87,130),(158+3*d,158)]
    for i,j in ys:
        assert H[j][i]==triplet(d,u,v,i,j),(d,u,v,i,j)
    for t,du,dv,dd in ((t2,u,v,d),(t3,v,u,-d)):
        n=159+max(0,-dd)*3
        for h in offsets:
            for v0,x in [(0,23),(477,65),(812,73),(26,152),(826,9)]:
                s=t[(828*(h+2)+v0)*n+x]
                actual=tpart(du,dv,dd,h,v0,x)*one
                assert s*UNIT<=actual<(s+4)*UNIT
    return dict(key=case,raw=md.hexdigest(),C61=sha(a.tobytes()),T2=sha(t2.tobytes()),T3=sha(t3.tobytes()),
                counts=list(stats[:8]),minimum=worst,original=(13+(78+d)*828)*(13+78*828),raw_neg=sum(v<0 for r in H for v in r))
def encode_json(x):return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()
def filename(k):return '%02d-%02d-%02d.json'%k
def run(lane,num,target,sub=None):
    assert 0<=lane<num and sys.byteorder=='little'and new(1).itemsize==8
    target.mkdir(parents=True,exist_ok=True)
    pin=bindings();spare(target/'inputs.json',encode_json(pin))
    sig=sha(encode_json(pin))
    audit()
    order=sub or plan
    start=monotonic()
    for idx,key in enumerate(order[lane::num],1):
        # Release the sparse d-dependent matrices once per block.
        movement.cache_clear()
        side.cache_clear()
        if (target/'PAUSE').exists():
            print('PAUSE',lane,idx,key);return
        f=target/filename(key)
        if not f.exists():
            rec=block(key);rec['pin']=sig
            assert bindings()==pin
            temp=target/(f.name+'.part-'+str(os.getpid()))
            spare(temp,encode_json(rec))
            assert not f.exists()
            temp.rename(f)
        rec=load(f.read_bytes());assert rec['pin']==sig and tuple(rec['key'])==key
        if idx%10==1 or rec['counts'][4] or sub:
            print(lane,idx,key,round(monotonic()-start,2),rec['counts'],rec['raw'][:10],flush=True)
    print('done lane',lane,idx,round(monotonic()-start,3),flush=True)
def combine(f):
    sig=sha(encode_json(bindings()));assert sha((f/'inputs.json').read_bytes())==sig
    assert set(p.name for p in f.glob('??-??-??.json'))==set(map(filename,plan))
    digest=hashlib.sha256();counts=defaultdict(int);m0=[]
    for key in plan:
        a=(f/filename(key)).read_bytes();rec=load(a);assert rec['pin']==sig and rec['key']==list(key)
        d,u,v=key
        t=rec['counts'];assert len(t)==8 and t[0]==2*t[1]-78 and t[6]==78*828 and t[7]==t[5]==0
        assert rec['original']==(13+(78+d)*828)*(13+78*828)
        assert t[4]==0 or rec['minimum'][0]>=0
        if t[4]:m0.append((key,rec['minimum']))
        counts['blocks']+=1
        counts['windowPairs']+=rec['original']
        counts['raw']+=159*(159+3*d)
        counts['rawNegative']+=rec['raw_neg']
        for i,k in enumerate(('right','rAccepted','left','lAccepted','exact')):counts[k]+=t[i]
        digest.update(a)
    summary=dict(input=sig,block_digest=digest.hexdigest(),counts=dict(counts),worst=m0,upper=str(Q(10**17,244506386786418781)))
    spare(f/'summary.json',encode_json(summary))
    print('PASS all finite signs on specified scope',summary)
def control():
    d,u,v=0,8,8
    a,b=1668,1266
    ll,rr=divmod(a,828);kk,ss=divmod(b,828)
    key=ll-2,rr,kk-2,ss
    before=margin(columns(d,u,v),d,u,v,*key)
    assert before>0
    q['shifts'][0]+=5*10**11
    terms.cache_clear();piece.cache_clear();side.cache_clear()
    after=margin(columns(d,u,v),d,u,v,*key)
    print('mutated shift[0]',key,before/(UNIT*M*M),after/(UNIT*M*M),flush=True)
    assert after<0
    bad=block((0,8,8),True)
    print('failed controls',len(bad),bad[:2])
    assert bad and (key in bad or len(bad)==20000)
if __name__=='__main__':
    assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
    mode=sys.argv[1]
    if mode=='control':control()
    elif mode=='pilot':
        run(0,1,root/'data/pilot2',[(0,8,8),(1,7,0),(2,2,1),(4,1,7),(10,9,0),(16,9,9),(18,10,0),(19,6,2),(20,7,7)])
    elif mode=='run':run(int(sys.argv[2]),int(sys.argv[3]),root/'data/full')
    elif mode=='combine':combine(root/'data/full')
    else:raise ValueError('expected control,pilot,run or combine')
