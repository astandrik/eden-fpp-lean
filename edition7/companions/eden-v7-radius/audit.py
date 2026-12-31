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
    assert q==[int(i==branch['idx'])for i in range(12)]and type(lo)is int and type(hi)is int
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
    assert (r.base+r.goal-1)*4086485<=10**24<(r.base+r.goal)*4086485
    assert t.baseR==1008067821832 and t.radius==96
    u=read('bracket.json');inp=u['input'];coarse=u['coarse'];v=u['center']
    assert (u['target'],u['width'],u['R'],u['unit'],v)==(r.goal,96,t.baseR,10**9,t.center)
    for file,radius,gain in [('int-box.json',10**12,53359999572),('found-3.json',1008067821833,53384759182)]:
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
    s=read('splita.json');assert s['factor']==10**18
    assert forest(s['tree'],coarse)==188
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
    print('Verified 24 ranges, 14 rounded conditions, 188 nodes, two examples, five negative controls.',flush=True)
modules=['Linear7','Branch7','Seven7','Partition7','Radius7','Assertions7']
def axlog(s,module):
    txt=(here/(module+'.lean')).read_text()
    assert not re.search(r'\b(sorry|admit|native_decide|unsafe|extern|axiom|sorryAx|implemented_by|run_tac|skipKernelTC|ofReduceNat|ofReduceBool|elab|macro)\b|#eval|#run',txt)
    assert not re.search(r'\b(warning|error|failed|sorry|sorryAx|PANIC|ofReduceBool|ofReduceNat)\b',s,re.I)
    names=re.findall(r'(?m)^#print axioms (\S+)',txt)
    reports=re.findall(r"(?m)^'([^']+)' depends on axioms: \[([^\]]*)\]$",s)
    assert names and len(names)==len(reports)
    for n,(name,a)in zip(names,reports,strict=True):
        assert name==n or name=='Box7.'+n
        assert set(a.split(', '))<={'propext','Quot.sound','Classical.choice'}
    return len(names)
def run(bin):
    bin=bin.resolve()
    with tempfile.TemporaryDirectory()as new:
        q=Path(new).resolve()
        env=dict(HOME=os.environ['HOME'],TMPDIR=str(q),TZ='UTC',LC_ALL='C',LEAN_PATH=str(q),
                 PATH=str(bin)+':/usr/bin:/bin',LEAN_NUM_THREADS='1')
        def call(tool,args,exit=0):
            time0=time.monotonic()
            x=subprocess.run([bin/tool,*args],cwd=q,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            assert x.returncode==exit,(args,x.returncode,x.stdout[:600])
            print(' '.join([tool,*args]),round(time.monotonic()-time0,3),'s',flush=True)
            return x.stdout
        version=call('lean',['--version'])
        assert 'version 4.33.1,'in version and '819816b2e0a3bf405af45ae5c7af2491d8f5bee6' in version
        count=0
        for name in modules:
            f=name+'.lean'
            shutil.copyfile(here/f,q/f)
            s=call('lean',['-j1','-DElab.async=false','-DwarningAsError=true','-o',name+'.olean',f])
            count+=axlog(s,name)
        f='Invalid.lean'
        shutil.copyfile(here/'Invalid.txt',q/f)
        bad=call('lean',['-j1','-DElab.async=false','-DwarningAsError=true',f],1)
        assert re.findall(r'(?m)^Invalid.lean:(\d+):\d+: error: Type mismatch$',bad)==['5','8','11','14','17']
        assert bad.count('error:')==5 and 'PANIC'not in bad
        assert call('leanchecker',['-v','Assertions7'])=='replaying Assertions7\n'
        assert call('leanchecker',['-v','--fresh','Radius7'])=='replaying Radius7 with --fresh\n'
        print('Accepted Kernel: Radius7;',count,'axiom reports; 5 ill-typed statements rejected.',flush=True)
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--bin',type=Path,help='Directory with the pinned lean and leanchecker executables')
    cfg=ap.parse_args()
    initial=manifest()
    math_checks()
    import physical as ph
    ph.k.audit()
    ph.recover(read('seven.json')['rows'],[read(n)['x']for n in ('int-box.json','found-3.json')])
    if cfg.bin:run(cfg.bin)
    else:print('Integer checks only. Use --bin to run Lean.')
    assert initial==manifest()
if __name__=='__main__':main()

