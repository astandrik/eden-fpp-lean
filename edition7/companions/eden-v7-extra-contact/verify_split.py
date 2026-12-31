"""Check a common additional contact over the 102-module physical proof.
Python 3.12. Read the parent README for its pinned Lean environment."""
from pathlib import Path as P
import sys,json,os,hashlib,re,fcntl,argparse,subprocess as sp
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
here=P(__file__).resolve().parent
def sha(p):
    assert p.resolve()==p and p.is_file(),p
    with p.open('rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(f):return json.loads(f.read_bytes())
def put(f,value):
    if not f.exists():
        f.parent.mkdir(parents=True,exist_ok=True)
        with f.open('xb')as s:s.write(value)
    assert f.resolve()==f and f.read_bytes()==value
def save(f,obj):put(f,(json.dumps(obj,sort_keys=True,indent=1)+'\n').encode())
def tree(d):
    return {x.relative_to(d).as_posix():sha(x) for x in d.rglob('*')if not x.is_dir()}
def inspect(d,pin=None):
    f=d/'SHA256SUMS'
    if pin:assert sha(f)==pin
    expected={}
    for line in f.read_text().splitlines():
        v,name=line.split('  ',1)
        assert re.fullmatch(r'[A-Za-z0-9._/+-]+',name)and not set(name.split('/'))&{'','.','..'}
        assert name not in expected
        expected[name]=v
    assert tree(d)==dict(expected,SHA256SUMS=sha(f))
    return sha(f)
def load(kit):
    inspect(kit,'89f5cd244049a2b261bb29f2b1d9db8e909705073ea02e804e31e26c7ac8733e')
    assert sha(kit/'verify.py')=='f7ff4a1e9cb505478529839bfed392107d323e24e048fa23355c3ad9b3d7246e'
    assert sha(kit/'check.py')=='617459f6ab4cab4eeec22a0524d090426c19de8952dd1c122948467c9035deee'
    sys.path[:0]=[str(kit),str(here)]
    import verify as v, diagnostics as tests
    c=v.c
    assert P(c.__file__)==kit/'check.py' and P(v.__file__)==kit/'verify.py'
    assert P(tests.__file__)==here/'diagnostics.py'
    return v,c,tests
def parent(v,c,contacts,portable):
    data=v.check_inventory()
    assert c.ROOT=='FiveOptima7' and len(data['order'])==102
    job=v.output(contacts,data,portable)
    for name in data['order']:job.validate(name)
    built=v.inspect(job)
    assert built==read(contacts/'built.json')
    assert (contacts/'replay.json').is_file()
    rec=v.verify_fresh(job,built)
    assert rec['binding']['modules']==102 and rec['stats']['exit']==0
    return job,dict(objects=rec['binding']['objects'],source=c.INPUT,
        records=rec['binding']['records'],runtime=c.key(job.profile),replay=sha(contacts/'replay.json'))
def main():
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument('kit',type=P);a.add_argument('contacts',type=P);a.add_argument('work',type=P)
    a.add_argument('--portable',action='store_true')
    a.add_argument('--check',action='store_true',help='Validate completed receipts only')
    opt=a.parse_args();kit,contacts,work=[f.resolve()for f in (opt.kit,opt.contacts,opt.work)]
    assert all(not work.is_relative_to(x)and not x.is_relative_to(work)for x in (here,kit,contacts))
    manifest=inspect(here)
    v,c,tests=load(kit)
    assert not opt.check or (work/'passed.json').is_file()
    work.mkdir(exist_ok=True,parents=True)
    with (work/'lock').open('a')as handle:
        fcntl.flock(handle,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(work,contacts,manifest,v,c,tests,opt)
def run(w,contacts,manifest,v,c,tests,opt):
    job,base=parent(v,c,contacts,opt.portable)
    extra=read(here/'source-map.json')
    order=['ExtraGates7','ExtraCell17','ExtraCell18','ExtraCell19','ExtraBound7','ContactSplit7','ExtraStatement7']
    assert set(extra)==set(order) and not (set(order)&set(job.data['modules']))
    pin=dict(inputs=manifest,base=base,graph=c.key(extra),flags=c.COMPILER)
    if not (w/'binding.json').exists():
        assert not opt.check and not any(f.name!='lock'for f in w.iterdir())
    save(w/'binding.json',pin)
    lib=w/'obj';lib.mkdir(exist_ok=True)
    cert=w/'checked';cert.mkdir(exist_ok=True)
    env=dict(job.env);env['LEAN_PATH']=str(lib)+os.pathsep+env['LEAN_PATH']
    sources=w/'source';sources.mkdir(exist_ok=True)
    used={};files={};outputs={};answers={}
    def run_command(name,args,rc=0,write=None):
        record=cert/(name+'.json');log=cert/(name+'.log')
        link=dict(pin=c.key(pin),inputs=c.key(used),command=args)
        if not record.exists():
            assert not opt.check and not log.exists()
            if (w/'PAUSE').exists():raise SystemExit(75)
            if write:assert not write.exists()
            print(c.now(),'Checking',name,flush=True)
            st=c.run([job.bin/args[0],*args[1:]],env,sources,log)
            assert st['exit']==rc,(name,log.read_text()[:500])
            save(record,dict(binding=link,stats=st,object=sha(write) if write else None))
        result=read(record)
        assert result['binding']==link and result['object']==(sha(write) if write else None)
        assert result['stats']['exit']==rc and result['stats']['log']==sha(log)
        assert result['stats']['seconds']>0
        text=log.read_text()
        if rc==0:assert not c.bad.search(text),name
        used[name]=sha(record)
        return text
    for i,name in enumerate(order):
        source=here/'source'/(name+'.lean');data=extra[name]
        assert sha(source)==data['sha'] and not c.risky.search(source.read_text())
        imports=re.findall(r'(?m)^import (\w+)$',source.read_text())
        assert imports==data['imports'] and set(imports)<=set(order[:i])|{'FiveOptima7'}
        if not i:assert imports==['FiveOptima7']
        assert all(not (P(part)/(name+'.olean')).exists()for part in job.env['LEAN_PATH'].split(os.pathsep))
        put(sources/source.name,source.read_bytes());files[source.name]=data['sha']
        obj=lib/(name+'.olean')
        text=run_command(name,['lean',*c.COMPILER,'-o','../obj/'+obj.name,source.name],write=obj)
        outputs[obj.name]=sha(obj)
        answers[name]=c.reports(text,data['expected'])
        assert [k for k,_ in answers[name]]==data['expected']
    assert tree(lib)==outputs and sum(map(len,answers.values()))==41
    printed=[]
    for name,rc,suffix in [('Pairs7',0,'.lean'),('Miss7',1,'.txt')]:
        source=here/(name+suffix);raw=source.read_bytes()
        assert not c.risky.search(raw.decode())
        put(sources/(name+'.lean'),raw);files[name+'.lean']=sha(source)
        printed.append(run_command(name,['lean',*c.COMPILER,name+'.lean'],rc))
    probes=tests.check(*printed)
    assert tree(sources)==files
    root='ExtraStatement7';todo=[root];seen=set()
    while todo:
        x=todo.pop()
        if x in seen:continue
        seen.add(x)
        todo.extend(extra[x]['imports']if x in extra else job.data['modules'][x]['deps'])
    assert seen==set(job.data['order'])|set(order) and len(seen)==109
    assert tree(lib)==outputs
    text=run_command('fresh',['leanchecker','-v','--fresh',root])
    assert text=='replaying '+root+' with --fresh\n'
    assert inspect(here)==manifest and tree(lib)==outputs and tree(sources)==files
    assert parent(v,c,contacts,opt.portable)[1]==base
    note=dict(pin=pin,records=used,inputs=files,objects=outputs,answers=answers,expected=c.key(probes),
        closure=109,added=7,mutations=17,swaps=136,root=root,checker=read(cert/'fresh.json'))
    save(w/'passed.json',note)
    print('Verified',len(seen),'modules from an empty kernel environment, 17 altered types and 136 exchanges.')
if __name__=='__main__':main()
