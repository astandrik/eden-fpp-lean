"""Independent checks of the integer reductions, examples, and generated Lean source.
Always derive the seven physical rows. With --bin run the isolated proof from source."""
from pathlib import Path
from fractions import Fraction as F
import sys,os,re,json,hashlib,subprocess,tempfile,shutil,time,argparse,copy,math
assert sys.version_info>=(3,11)and __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
def digest(f):
    assert f.resolve()==f and f.is_file()and not f.is_symlink()
    return hashlib.sha256(f.read_bytes()).hexdigest()
def manifest():
    contents={}
    for item in (here/'SHA256SUMS').read_text().splitlines():
        h,n=item.split('  ',1)
        assert n not in contents and re.fullmatch(r'[a-zA-Z0-9_./-]+',n) and '..'not in n
        assert h==digest(here/n),n
        contents[n]=h
    assert set(contents)=={f.relative_to(here).as_posix()for f in here.rglob('*')if f.is_file()and f.name!='SHA256SUMS'}
    return contents
def read(n):return json.loads((here/n).read_bytes())
def dot(x,y):return sum(a*b for a,b in zip(x,y,strict=True))
def enough(c,scope,t,D,B):
    """c is nonnegative and t is a target (coefficients, upper bound)."""
    assert type(D)is int and D>0 and all(type(i)is int and i>=0 for i in c) and len(c)==len(scope)
    a,k=t
    h=[D*v-sum(g*x[i] for g,(x,b) in zip(c,scope,strict=True)) for i,v in enumerate(a)]
    rhs=sum(g*b for g,(x,b) in zip(c,scope,strict=True))+B*sum(map(abs,h))
    assert len(a)==12 and rhs<D*(k+1)
def forest(branch,rows,depth=0):
    assert depth<15
    lo,hi=branch['lo'],branch['hi']
    q=branch['q']
    assert len(q)==12 and all(type(x)is int for x in q) and type(lo)is int and type(hi)is int
    nq=[-t for t in q]
    enough(branch['ml'],rows,(nq,-lo),10**18,96)
    enough(branch['mh'],rows,(q,hi),10**18,96)
    children=branch['children']
    assert len(children)==max(0,hi-lo+1)
    count=1
    for z,c in zip(range(lo,hi+1),children,strict=True):
        count+=forest(c,rows+[(q,z),(nq,-z)],depth+1)
    return count
def expect_no(op):
    try:op()
    except AssertionError:return
    raise AssertionError('negative fixture unexpectedly passed')
def math_checks():
    import rational as r,bracket as t,emit7
    assert r.certificate()==read('limit.json')
    assert r.p==[1,2,3,4,5,6,7,8,1,2,3,4] and len(r.r)==7
    assert r.base==244709030338783178 and r.goal==53393120000 and r.base+r.goal==244709083731903178
    assert t.baseR==1010792161687 and t.radius==96
    u=read('bracket.json');inp=u['input'];coarse=u['coarse'];v=u['center']
    assert (u['target'],u['width'],u['R'],u['unit'],v)==(r.goal,96,t.baseR,10**9,t.center)
    for file,radius,gain in [('int-box.json',10**12,53359999572),('found-4.json',1010792161688,53393120000)]:
        item=read(file);y=item['x']
        assert len(y)==12 and all(type(x)is int for x in y)and max(map(abs,y))==item['radius']==radius
        assert dot(y,r.p)==item['gain']==gain and min(q['a']+dot(q['r'],y)for q in r.r)>=0
    assert max(map(abs,v))<=t.baseR
    physical=[([-s for s in z['r']],z['a']+dot(z['r'],v))for z in r.r]
    outer=[([s*int(i==j)for j in range(12)],t.baseR-s*v[i]) for i,s in ((2,-1),(8,1),(9,1),(10,1),(11,1))]
    assert inp==[[a,b]for a,b in physical+outer+[([-x for x in r.p],dot(r.p,v)-r.goal)]]
    assert len(u['anchor'])==24
    for j,c in enumerate(u['anchor']):
        a=[((-1)**(j%2))*int(j//2==i)for i in range(12)]
        enough(c['a'],inp,(a,96),c['D'],2*t.baseR)
    assert len(coarse)==14
    for i,(a,b) in enumerate(inp):
        g=max(map(abs,a));simple=g<=10
        mul=[int(i==j)*(1 if simple else t.I)for j in range(13)]
        enough(mul,inp,coarse[i],1 if simple else g,96)
    cert=read('limit.json')
    enough(cert['mul']+[0],inp,coarse[-1],cert['dualDen'],96)
    s=read('short240.json');assert s['factor']==10**18
    assert forest(s['tree'],coarse)==326
    for plain,txt in emit7.prepare().items():assert txt==(here/plain).read_text(),plain
    bad=copy.deepcopy(s['tree']);bad['children'].pop()
    expect_no(lambda:forest(bad,coarse))
    bad=copy.deepcopy(s['tree']);bad['ml']=[0]*14
    expect_no(lambda:forest(bad,coarse))
    bad=copy.deepcopy(s['tree']);bad['hi']-=1
    expect_no(lambda:forest(bad,coarse))
    bad=copy.deepcopy(s['tree']);bad['mh'][0]=-1
    expect_no(lambda:forest(bad,coarse))
    expect_no(lambda:enough(cert['mul']+[0],inp,(r.p,coarse[-1][1]-1),cert['dualDen'],96))
    print('Verified 24 ranges, 14 rounded conditions, 326 nodes, two examples, five negative controls.',flush=True)

names={
 'Linear7':'verified layer_ok valid_box translate_ok',
 'Branch7':'excluded',
 'Seven7':'dual_receipt center_receipt simplify_receipt',
 'Partition7':'branch_receipt',
 'Radius7':'bounded_gain attainable impossible radius',
 'CurrentRadius7':'actual size necessary_scale sharp_percentage',
 'GainData7':'Full.center_receipt Full.simplify_receipt',
 'GainCuts7':'Full.branch_receipt',
 'FullGain7':'Full.impossible Full.witness Full.minimum Full.both Full.cost_ratio Full.decimal_after_rounding',
 'StatementFull7':'Full.minimum Full.both Full.cost_ratio actual'}
def inspect_axioms(n,source,log):
    want=['Box7.'+s for s in names[n].split()]
    assert not re.search(r'\b(sorry|admit|native_decide|unsafe|extern|axiom|sorryAx|implemented_by|run_tac|skipKernelTC|ofReduceNat|ofReduceBool|elab|macro)\b|#eval|#run',source)
    assert not re.search(r'\b(warning|error|failed|sorry|sorryAx|PANIC|ofReduceBool|ofReduceNat)\b',log,re.I)
    imports=re.findall(r'(?m)^import (\S+)$',source)
    i=list(names).index(n)
    assert imports==(['Std']if i==0 else [list(names)[i-1]])
    requests=re.findall(r'(?m)^#print axioms (\S+)$',source)
    ns='Box7.Full.' if n in ('GainData7','GainCuts7','FullGain7') else 'Box7.'
    assert [v if v.startswith('Box7.') else ns+v for v in requests]==want
    got=[]
    for key,ax in re.findall(r"(?m)^'([^']+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)$",log):
        items=re.split(r',\s*',ax) if ax else []
        assert set(items)<={'propext','Quot.sound','Classical.choice'} and len(set(items))==len(items)
        got.append([key,items])
    assert want==[key for key,_ in got],(n,got)
    return got

def direct():
    import physical as ph
    ph.k.audit()
    cfg=read('seven.json')
    text=(here/'Seven7.lean').read_text()
    for i,v in enumerate(cfg['rows']):
        hs='def contact'+str(i)+' : Row :=\n  ⟨'+', '.join(map(str,[v['a'],*v['r']]))+'⟩\n'
        assert text.count(hs)==1
    # The actual witness and the relaxation witness need not agree away from these seven rows.
    s=(here/'CurrentRadius7.lean').read_text()
    dx=list(map(int,re.findall(r'-?\d+',s.split('def revised : Change :=')[1].split('⟩')[0])))
    w=cfg['weights']
    assert len(dx)==12 and max(map(abs,dx))==1033631834952 and dot(dx,w)==53393120000
    assert min(q['a']+dot(q['r'],dx) for q in cfg['rows'])>=0
    ph.recover(cfg['rows'],[read(k)['x']for k in ['int-box.json','found-3.json','found-4.json']]+[dx])
    x=read('found-4.json')['x']
    assert x!=dx
    assert 102259*max(map(abs,x)) < 100000*max(map(abs,dx)) < 102260*max(map(abs,x))
    t=F(read('limit.json')['radius'])
    assert 1010792161683<t<1010792161684
    assert 1010792161688-math.ceil(t)==4

def run(bins,q):
    q.mkdir(parents=True,exist_ok=False)
    bins=bins.resolve();q=q.resolve()
    assert not q.is_relative_to(here)
    env=dict(HOME=os.environ['HOME'],TMPDIR=str(q),TZ='UTC',LC_ALL='C',
             LEAN_PATH=str(q),PATH=str(bins)+':/usr/bin:/bin',LEAN_NUM_THREADS='1')
    ver=subprocess.check_output([bins/'lean','--version'],env=env,text=True,cwd=q).strip()
    assert 'version 4.33.1,' in ver and '819816b2e0a3bf405af45ae5c7af2491d8f5bee6' in ver
    flags=['-j1','-DElab.async=false','-DwarningAsError=true']
    note=dict(version=ver,lean=digest((bins/'lean').resolve()),checker=digest((bins/'leanchecker').resolve()),items={})
    def call(key,args,root=None,rc=0):
        l=q/(key+'.log')
        before=time.monotonic_ns()
        with l.open('xb')as log:
            p=subprocess.Popen([bins/args[0],*args[1:]],env=env,cwd=q,stdout=log,stderr=subprocess.STDOUT)
            pid,code,usage=os.wait4(p.pid,0);p.returncode=os.waitstatus_to_exitcode(code)
        item=dict(command=args,wall=(time.monotonic_ns()-before)/1e9,cpu=usage.ru_utime+usage.ru_stime,
            rss_bytes=usage.ru_maxrss*(1 if sys.platform=='darwin' else 1024),exit=p.returncode,log=digest(l))
        out=l.read_text();print(key,round(item['wall'],3),'exit',p.returncode,flush=True)
        assert pid==p.pid and p.returncode==rc and 'PANIC' not in out, (key,out[:490])
        if root is not None:
            path=root+'.lean';item['object']=digest(q/(root+'.olean'))
            item['source']=digest(q/path);assert item['source']==digest(here/path)
            item['axioms']=inspect_axioms(root,(q/path).read_text(),out)
        with (q/(key+'.json')).open('x')as f:json.dump(item,f,sort_keys=True)
        note['items'][key]=item
        return out
    for name in names:
        fname=name+'.lean';shutil.copyfile(here/fname,q/fname)
        call(name,['lean',*flags,'-o',name+'.olean',fname],name)
    shutil.copyfile(here/'Invalid.txt',q/'Invalid.lean')
    err=call('invalid',['lean',*flags,'Invalid.lean'],rc=1)
    lines=re.findall(r'(?m)^Invalid.lean:(\d+):\d+: error: Type mismatch$',err)
    assert list(map(int,lines))==list(range(6,35,4)) and err.count('error:')==8,lines
    def image():return {n:digest(q/(n+'.olean'))for n in names}
    before=image()
    assert call('literal',['leanchecker','-v','StatementFull7'])=='replaying StatementFull7\n'
    assert call('fresh',['leanchecker','-v','--fresh','FullGain7'])=='replaying FullGain7 with --fresh\n'
    assert image()==before=={k:note['items'][k]['object']for k in names}
    assert all(digest(q/(n+'.log'))==row['log']for n,row in note['items'].items())
    assert all(digest(here/(n+'.lean'))==note['items'][n]['source'] for n in names)
    return note

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--bin',type=Path)
    ap.add_argument('--work',type=Path)
    opt=ap.parse_args();assert (opt.bin is None)==(opt.work is None)
    remaining=manifest();math_checks();direct()
    if opt.bin is not None:
        receipts=run(opt.bin,opt.work)
        receipts['files']=remaining
        assert manifest()==remaining
        with (opt.work/'complete.json').open('x')as f:json.dump(receipts,f,sort_keys=True,indent=1)
        print('PASS FullGain7',sum(len(v.get('axioms',[])) for v in receipts['items'].values()),'axiom reports, 8 altered types rejected')
    else:print('Integer checks passed. Rebuild with --bin and --work for the kernel checks.')

