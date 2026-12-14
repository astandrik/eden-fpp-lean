from pathlib import Path
import tempfile,json,hashlib,subprocess as sp,sys,resource,concurrent.futures as cf,os,time,math,shutil,re,random,datetime
assert __debug__
D=Path(__file__).parent.resolve()
os.chdir(D)
A=D/'sectors';A.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=str(A))
def sha(f):
    with open(f,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
raw_inputs=['cert/words','cert/offsets','cert/groups']
def meta():
    ids={f:sha(f)for f in ['wire','route.cpp','generate','MakeNumbers.lean','cert.sha256']}
    return dict(tool=ids,schema=1)
def sourcecheck():
    data={s.split()[1]:s.split()[0] for s in Path('cert.sha256').read_text().splitlines()}
    assert data=={'cert/words':'119f210f5fa3cf30ee174178bff35d9a859d2587fe0c381292683dcb6ab8c61a','cert/groups':'2755b06c79fa96f4ef51351dc2faade335cd0c5b0d384220db669141dc138d85','cert/offsets':'15a213aeb09ba2b8ca449f40914a483d3e20fa46c0364eb3cc0897f7e353bf60'}
    assert {f:sha(f)for f in raw_inputs}==data
def name(j):return 'Bundle'+str(j).zfill(4)
def blockIds(j):return list(range(8*j,min(6567,8*j+8)))
def receipt(j):
    nm=name(j)
    return A/(nm+'.json')
def make(j):
    if (D/'PAUSE').exists():raise RuntimeError('pause')
    nm=name(j);out=A/(nm+'.olean');rec=receipt(j)
    indexes=blockIds(j)
    if rec.exists():
        r=json.loads(rec.read_text())
        assert r['inputs']==fingerprint and r['output']==sha(out)
        assert [x['id']for x in r['pages']]==indexes
        return (j,'reused')
    assert shutil.disk_usage(D).free>32*2**30
    start=time.monotonic()
    with tempfile.TemporaryDirectory(dir=A,prefix='input_')as wd:
        wd=Path(wd)
        raw=wd/'raw.bin';plan=wd/'plan.txt'
        t=sp.check_output(['nice','-n','10',D/'wire',D/'cert','packed',raw,plan,*map(str,indexes)],cwd=wd,env=env,text=True).strip()
        assert raw.stat().st_size==len(indexes)*5792*1024
        pages=[]
        for idx,l in zip(indexes,plan.read_text().splitlines(),strict=True):
            block,n,d,b,pattern=l.split(' ',4)
            assert int(block)==idx and (int(n)-1).bit_length()==int(d)
            assert 0<int(n)<=6553 and int(b)<=80 and int(b)%8==0
            assert re.fullmatch(r'\[\(\d+,(?:true|false)\)(?:, \(\d+,(?:true|false)\))*\]',pattern)
            assert len(re.findall(r'\(',pattern))<=int(b)
            pages.append(dict(id=idx,bits=int(b),size=int(n),depth=int(d),program=pattern))
        dig=sha(raw)
        marks=[t]
        for op in ('write','check'):
            o=sp.check_output(['nice','-n','10',D/'generate',op,nm,raw,'5792',str(len(indexes))],cwd=wd,env=dict(env,LEAN_PATH=str(wd)),text=True,stderr=sp.STDOUT).strip()
            assert o.startswith(f'{op} {nm} pages {len(indexes)} bytes {raw.stat().st_size} ms ')
            marks.append(o)
        tmp=wd/out.name
        info=dict(module=nm,inputs=fingerprint,raw_sha256=dig,output=sha(tmp),pages=pages,
                  logs=marks,seconds=round(time.monotonic()-start,3),size=tmp.stat().st_size)
        if out.exists():
            assert not rec.exists() and sha(out)==info['output']
        else:os.rename(tmp,out)
        t=wd/rec.name
        t.write_text(json.dumps(info,indent=2)+'\n')
        os.rename(t,rec)
        return (j,'accepted',info['seconds'],info['size'])
fingerprint=meta()
def run():
    start,stop,workers=map(int,sys.argv[1:])
    assert 0<=start<stop<=821 and 1<=workers<=6
    sourcecheck()
    print(datetime.datetime.now(datetime.timezone.utc).isoformat(),'selected',start,stop,workers,flush=True)
    t0=time.monotonic()
    with cf.ThreadPoolExecutor(max_workers=workers) as pool:
        for index,res in enumerate(pool.map(make,range(start,stop)),1):
            print(index,res,round(time.monotonic()-t0,1),flush=True)
    sourcecheck()
    assert fingerprint==meta()
    print('PASS generation',start,stop,workers,round(time.monotonic()-t0,2),'s')
if __name__=='__main__':run()
