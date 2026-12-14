from pathlib import Path
import hashlib,json,os,sys,subprocess as sp,time,tempfile,shutil
assert __debug__
D=Path(__file__).parent.resolve()
def sha(p):
    with open(p,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def run(proof,lower,out):
    P,L,out=map(lambda x:x.resolve(),[proof,lower,out])
    out.mkdir(exist_ok=True,parents=True)
    env=dict(os.environ);env.pop('LEAN_PATH',None)
    exe=Path(env['EDEN_LEAN_BIN']).resolve()/'lean'
    version=sp.check_output([exe,'--version'],text=True,env=env).strip()
    assert version==load(L/'audit/index.json')['lean']
    checker=D/'CheckNumerals.lean'
    command=['nice','-n','10',exe,'-j1','-DautoImplicit=false','--run',checker.name]
    data=[]
    for m,x in load(L/'closure.json')['modules'].items():
        if x.get('number'):
            data.append((m,L/'build'/(m+'.olean'),1,load(L/'audit'/(m+'.json'))['object']))
    assert len(data)==34
    for m in sorted(load(P/'base.json')):
        r=load(P/'receipts'/(m+'.json'))
        if 'literal'not in r:continue
        q=r['literal']
        n=q['stop']-q['offset'] if m.startswith('Global')else q['stamp']['end']-q['stamp']['first']
        data.append((m,P/'common'/(m+'.olean'),n,r['object']))
    assert len(data)==64
    for i in range(821):
        m=f'Bundle{i:04d}'
        spec=P.parent/'core/sectors'/(m+'.json')
        r=load(spec)
        assert r['module']==m and [s['id']for s in r['pages']]==list(range(i*8,min(6567,i*8+8)))
        data.append((m,spec.with_suffix('.olean'),len(r['pages']),r['output']))
    assert len(data)==len(set(m for m,_,_,_ in data))==885
    assert sum(n for _,_,n,_ in data)==13374
    start=time.monotonic()
    report={}
    batch=[]
    size=0
    def verify(rows):
        for m,p,n,h in rows:
            assert sha(p)==h,m
        args=[str(p)+'|'+m+'|'+str(n) for m,p,n,_ in rows]
        expected=[f'accepted {m} {n}'for m,_,n,_ in rows]+[f'replayed {len(rows)} modules {sum(n for _,_,n,_ in rows)} definitions']
        r=sp.run(command+args,cwd=D,env=env,text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
        assert r.returncode==0 and r.stdout.splitlines()==expected,(rows[0][0],r.returncode,r.stdout[-500:])
        for m,p,n,h in rows:
            report[m]=dict(definitions=n,object=h)
        print('accepted',len(report),'of',len(data),'literal modules',round(time.monotonic()-start,1),'s',flush=True)
    for item in data:
        s=item[1].stat().st_size
        if size+s>1500*1024**2:
            verify(batch);batch=[];size=0
        batch.append(item)
        size+=s
    if batch:verify(batch)
    assert len(report)==885
    with tempfile.TemporaryDirectory(dir=out)as wd:
        wd=Path(wd)
        # Rejections of an omitted field, a wrong logical identity and a computed definition.
        for m,src,n,why in [('WrongCard','def WrongCard.v0 : Nat := 7',2,'unexpected declarations'),
                            ('WrongName','def WrongName.v1 : Nat := 7',1,'rejected'),
                            ('WrongBody','def WrongBody.v0 : Nat := Nat.succ Nat.zero',1,'rejected')]:
            t=wd/(m+'.lean');t.write_text('prelude\nimport Init\nnoncomputable '+src+'\n')
            sp.run([exe,'-j1','-o',m+'.olean',t.name],cwd=wd,env=env,check=True)
            result=sp.run(command+[str(wd/(m+'.olean'))+'|'+m+'|'+str(n)],cwd=D,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
            assert result.returncode!=0 and why in result.stdout,(m,result.stdout)
            print('REJECT',m,flush=True)
    summary=dict(compiler=version,program=sha(checker),modules=report,count=len(report),
                 definitions=sum(r['definitions'] for r in report.values()),seconds=round(time.monotonic()-start,2))
    (out/'numerals.json').write_text(json.dumps(summary,sort_keys=True,indent=2)+'\n')
    print('PASS 885 numeric modules and 13374 isolated kernel replays of safe Nat definitions')
if __name__=='__main__':run(*map(Path,sys.argv[1:]))
