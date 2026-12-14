"""Reconstruct the numerical inputs from the packaged records, with byte readback."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess as sp,sys,time,tempfile,platform,concurrent.futures as cf
assert __debug__
K=Path(__file__).parent.resolve().parent
sys.path.insert(0,str(K/'code'))
from table_io import sha,decode,WIDTHS
def load(p):return json.loads(Path(p).read_text())
D=Path(sys.argv[1]).resolve()
C=D/'core'
T=D/'route'
P=D/'proof'
B=Path(os.environ['EDEN_LEAN_BIN']).resolve()
expected=K/'results'
env=dict(os.environ,PATH=str(B)+os.pathsep+os.environ['PATH'])
env.pop('LEAN_PATH',None)
leanversion=sp.check_output([B/'lean','--version'],text=True,env=env).strip()
assert 'version 4.33.1,'in leanversion and sys.byteorder=='little'
def place(src,dst):
    if dst.exists():
        assert not dst.is_symlink() and sha(dst)==sha(src),dst
    else:shutil.copyfile(src,dst)
def prepare():
    for d in (D,C,T,P,C/'cert',C/'cache',P/'release'):
        d.mkdir(exist_ok=True,parents=True)
        assert not d.is_symlink()and d.resolve()==d
    for name in ('MakeNumbers.lean','route.cpp','cert.sha256','generate.py'):
        place(K/'code'/name,C/name)
    for name in ('series.py','common.py','finish.py','complete.py'):
        place(K/'code'/name,P/name)
    for name in ('PaperBounds.lean','PaperAudit.lean'):
        place(K/'source'/name,P/name)
    for s,target in [('common',C),('math',P/'release')]:
        for f in (K/'source'/s).glob('*.lean'):place(f,target/f.name)
    for n in WIDTHS:
        decode(K/'inputs',C/'cert',n)
        print('checked',n,sha(C/'cert'/n),flush=True)
    inputs=dict(lean=leanversion,generator=sha(C/'MakeNumbers.lean'),cpp=sha(C/'route.cpp'))
    rec=C/'tools.json'
    if rec.exists():
        r=load(rec)
        assert r['inputs']==inputs and r['output']=={m:sha(C/m)for m in ('generate','wire')}
        return
    for cmd in ([B/'lean','-j2','-DautoImplicit=false','-c','MakeNumbers.c','MakeNumbers.lean'],
                [B/'leanc','-O3','-o','generate','MakeNumbers.c'],
                [os.environ.get('CXX','c++'),'-O3','-std=c++17','route.cpp','-o','wire']):
        sp.run(cmd,check=True,cwd=C,env=env)
    rec.write_text(json.dumps(dict(inputs=inputs,output={m:sha(C/m)for m in ('generate','wire')}))+'\n')
def make_literal(spec):
    name,offset,count,kib=spec
    base=(kib==5120)
    work=C if base else T
    dest=work/(name+'.olean')
    receipt=(C/'cache' if base else T)/(name+'.json')
    stamp=load(expected/'receipts'/(name+'.json'))['literal']
    raw=stamp if base else stamp['stamp']
    assert sha(C/'MakeNumbers.lean')==raw['generator']
    if base:assert offset==raw['offset']and count==raw['stop']-offset
    else:assert offset==raw['first']and count==raw['end']-offset
    if receipt.exists():
        old=load(receipt)
        assert old['object']==sha(dest)
        if base:
            assert {k:v for k,v in old.items()if k!='object'}=={k:v for k,v in stamp.items()if k!='object'}
        else:assert old['stamp']==raw
        return
    size=kib*1024
    with tempfile.TemporaryDirectory(dir=work)as home:
        tmp=Path(home);src=tmp/'numbers.bin'
        with (C/'cert/words').open('rb') as f,src.open('wb') as g:
            pad=f.read(80)
            f.seek(offset*size)
            for i in range(count):
                part=f.read(size)
                assert len(part)%80==0
                g.write(part)
                g.write(pad*((size-len(part))//80))
        assert src.stat().st_size==size*count
        assert sha(src)==raw['sha256'if base else 'source']
        logs=[]
        for op in ('write','check'):
            o=sp.check_output(['nice','-n','9',C/'generate',op,name,src,str(kib),str(count)],
                text=True,cwd=tmp,env=dict(env,LEAN_PATH=str(tmp)),stderr=sp.STDOUT).strip()
            assert o.startswith(f'{op} {name} pages {count} bytes {size*count} ms ')
            logs.append(o)
        obj=tmp/dest.name
        rec=dict(raw)if base else dict(stamp=raw,logs=logs)
        rec['object']=sha(obj)
        if dest.exists():assert sha(dest)==rec['object']
        else:os.rename(obj,dest)
        temp=tmp/receipt.name
        temp.write_text(json.dumps(rec,indent=2)+'\n')
        os.rename(temp,receipt)
    print('checked',name,count,'pages',flush=True)
def literals(workers):
    specs=[(f'Global{a}',a,min(64,206-a),5120)for a in [0,64,128,192]]
    specs+=[(f'UTileRaw{i}',256*i,min(256,6567-256*i),160)for i in range(26)]
    with cf.ThreadPoolExecutor(max_workers=workers)as pool:list(pool.map(make_literal,specs))
    sp.run([sys.executable,'-I','-B','-u','common.py'],cwd=P,env=env,check=True)
    assert set(load(P/'base.json'))==set(load(expected/'base.json'))
def bundles(full,workers):
    parts=[(0,821)] if full else [(0,1),(53,54),(820,821)]
    for a,b in parts:
        sp.run([sys.executable,'-I','-B','-u','generate.py',str(a),str(b),str(workers)],
               check=True,cwd=C,env=env)
        for i in range(a,b):
            nm=f'Bundle{i:04d}'
            ref=load(expected/'bundles'/(nm+'.json'))
            got=load(C/'sectors'/(nm+'.json'))
            for field in ('module','pages','raw_sha256'):
                assert ref[field]==got[field],(nm,field)
            assert sha(C/'sectors'/(nm+'.olean'))==got['output'],nm
    print('PASS all requested raw bytes, route plans and numeral definitions')
if __name__=='__main__':
    mode=sys.argv[2]; workers=int(sys.argv[3])
    assert mode in ('sample','full') and 1<=workers<=6
    prepare()
    literals(workers)
    bundles(mode=='full',workers)
