from pathlib import Path
import sys,os,time,shutil,re,json,threading,math,subprocess as sp,statistics
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0,str(Path(__file__).parent.resolve()))
import common as q
assert __debug__
D=q.D;C=q.C;A=q.A;B=q.B;R=q.R;T=q.T
sha=q.sha
base=q.load(D/'base.json')
for m,h in base.items():
    assert sha(R/(m+'.json'))==h and q.load(R/(m+'.json'))['object']==sha(A/(m+'.olean')),m
def pair(names):
    if len(names)==1:return names[0]
    p=len(names)//2
    return '(EdenBatch.merge '+pair(names[:p])+' '+pair(names[p:])+')'
def get(raw):
    f=T/(raw+'.json')
    while not f.exists():
        if (C/'PAUSE').exists() or (D/'PAUSE').exists():raise RuntimeError('paused')
        time.sleep(8)
    d=q.load(f)
    assert d['module']==raw and d['output']==sha(T/(raw+'.olean'))
    return d
def source(uid,info):
    start=uid*8;end=min(6567,start+8)
    raw=info['module']
    plans=info['pages']
    assert [r['id'] for r in plans]==list(range(start,end))
    lines=['import '+raw,'import BatchAPI','import RouteRead']+['import UTilePack'+str(n) for n in range(26)]
    lines+=['open WideRoute EdenBatch EdenWorld','set_option Elab.async false','set_option maxHeartbeats 60000000','set_option maxRecDepth 8192','set_option exponentiation.threshold 1024', 'namespace Zone'+str(uid)]
    terms=[]
    for j,r in enumerate(plans):
        k=r['id'];bits=r['bits'];program=r['program'];v=f'{raw}.v{j}'
        assert re.fullmatch(r'\[\(\d+,(?:true|false)\)(?:, \(\d+,(?:true|false)\))*\]',program)
        assert program.count('(')<=bits and bits in range(8,81,8)
        lines.append(f'''
private noncomputable def refs{j} : Deck := deck% {v}
private noncomputable def prog{j} : List (Nat × Bool) := {program}
private theorem route{j} : checked refs{j} {v} {bits} prog{j} = true := by decide +kernel
private theorem prices{j} : EdenCap.accept {1183 if k==6566 else 2048} (block {k})
    (groups {v}) (deliver {v}) 32 = true := by decide +kernel
theorem valid{j} : Certified {k} :=
  ⟨{v},members (v:=refs{j}) (b:={bits}) (program:=prog{j}) route{j},prices{j}⟩''')
        terms.append('(EdenBatch.single valid'+str(j)+')')
    lines+=['','theorem ready : Covered '+str(start)+' '+str(end)+' :=','  '+pair(terms),'end Zone'+str(uid),'#print axioms Zone'+str(uid)+'.ready','']
    return '\n'.join(lines)
def proof(uid):
    if (D/'PAUSE').exists():raise RuntimeError('paused')
    assert shutil.disk_usage(D).free>24*2**30
    nm=f'Zone{uid:04d}';raw=f'Bundle{uid:04d}'
    info=get(raw)
    src=source(uid,info)
    dest=B/(nm+'.lean')
    if dest.exists():assert dest.read_text()==src,nm
    else:dest.write_text(src)
    key=dict(baseline=sha(D/'base.json'),data=sha(T/(raw+'.json')))
    old=(R/(nm+'.json')).exists()
    r=q.execute(nm,B,key)
    assert r['reports']==['Zone'+str(uid)+'.ready']
    print(q.now(),uid,'cached' if old else 'verified',8*uid,min(8*uid+8,6567),'wall',r['seconds'],'cpu',r['cpu'],'rss',r['rss'],flush=True)
    return r
def main():
    if sys.argv[1]=='list':
        todo=list(map(int,sys.argv[2:]));jobs=1
    else:
        start,stop,jobs=map(int,sys.argv[1:])
        assert 0<=start<stop<=821 and 1<=jobs<=5
        todo=list(range(start,stop))
    assert len(set(todo))==len(todo)and all(0<=x<821 for x in todo)
    print(q.now(),'proof queue',min(todo),max(todo),len(todo),jobs,flush=True)
    t0=time.monotonic()
    with ThreadPoolExecutor(max_workers=jobs)as executor:
        it=iter(todo)
        active={executor.submit(proof,v) for v in [next(it)for _ in range(min(len(todo),jobs))]}
        summaries=[]
        while active:
            import concurrent.futures as cf
            done,active=cf.wait(active,return_when=cf.FIRST_COMPLETED)
            for x in done:summaries.append(x.result())
            while len(active)<jobs:
                a=next(it,None)
                if a is None:break
                active.add(executor.submit(proof,a))
    print(q.now(),'PASS jobs',len(summaries),'elapsed',round(time.monotonic()-t0,2),'max_rss',max(x['rss'] for x in summaries),flush=True)
if __name__=='__main__':main()
