"""Replay the second theorem over an already checked, unpacked v1 kit.
Only the standard library, the pinned dependencies and local compilers are used."""
from pathlib import Path
import collections,datetime as dt,fcntl,hashlib,json,os,re,shutil,subprocess as sp,sys,time
if not __debug__ or sys.version_info<(3,12):
    raise SystemExit('Use Python 3.12 or later without -O.')
sys.dont_write_bytecode=True
D=Path(__file__).parent.resolve()
S=D/'source';R=D/'reference';W=D/'work'
P=W/'inputs';B=W/'objects';A=W/'receipts';I=W/'imports';O=W/'reports'
sys.path.insert(0,str(D))
from proof_fence import scan,selftest,guard
PINNED = {
    "checks/Inspect.lean": "003a2dd0135b73b78695137adf3cd1f27ea2862277f6b0a19e71349a66a83df9",
    "graph.py": "7455f032200c0fc0ea4367456594e64e98ba27e3b640127a1a1f645626e994cb",
    "prices.cpp": "c8a3866f3bdef27745441eec76016bb0ceca5aa858a7aa701a24727452920e25",
    "proof_fence.py": "849808dced9f23247423fa3cc4b76faaf8816e17672e5695ac3f13d9c7e1369f",
    "reference/TheoremTwo.log": "86debf84dcba836582b3af2c97556dcedf1e8ea29f5b579a70cd4dc9c2e678de",
    "reference/TheoremTwoAudit.log": "11070e82469427a4470439190d27c99ec3c3c5e54d6989ee82a6ee3ecdf14b6a",
    "reference/TheoremTwoMargins.log": "c634774ab45304fc441d82840dfe68fdcabcbe5793efde6b986f40c7373605a5",
    "reference/TiltAudit.log": "ee1f3381742a96c2685458ed8a537e5c5bec143bb5fe03dd0456000cd9b17f54",
    "reference/aux.json": "852b3b2c6d5c9089b69d316d0b796b69e4158bb94b8521b4e09db063920570ca",
    "reference/plan.json": "7fb0d97d5be5b937d371e84833e4be5ef7c42d3aa6972df9e97e94ef7de32b9d",
    "reference/result.json": "4ac9a7466e1a991b2def6cf99a9377a5ac04bf97ea5e87385c4065eb161a63ae",
    "reference/statement.json": "78da21d10521bfecc7736c87891f300a591df1b6e39efa1f5d6a8e85f73ae396"
}
EXPECT_BASE='0612c72dff3c96c6536e502b46746eecb1c75ffb67e17734573f113c11377a59'
EXPECT_NUM='337445dbe605468045b333a61e69a34e2c50937211dd144d8db309f2d2d2a676'
REFERENCE_LOGS=('TheoremTwo','TheoremTwoAudit','TheoremTwoMargins','TiltAudit')
WITNESS='b2671eff78c01747a4867ecfd4303b1c9432d006d528aa9e0343acbd21ef049b'
FLAGS=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
def sha(p):
    with open(p,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_bytes())
def now():return dt.datetime.now(dt.timezone.utc).isoformat(timespec='seconds')
def out(*x):print(now(),*x,flush=True)
def write(p,x):
    assert not p.is_symlink()
    tmp=p.with_name(p.name+'.partial')
    assert not tmp.is_symlink()
    tmp.write_text(json.dumps(x,indent=2,sort_keys=True,ensure_ascii=False)+'\n')
    os.replace(tmp,p)
def match(p,x):
    if p.exists():assert load(p)==x,('Changed state, use a fresh extraction',p)
    else:write(p,x)
def paths(name):
    x=Path(os.environ[name])
    assert x.is_absolute()and x.is_dir(),name
    return x.resolve()
def rel(name):return Path(*name.split('.')).with_suffix('.olean')
def manifest(root,complete=False):
    listing=root/'SHA256SUMS';members=set()
    for line in listing.read_text().splitlines():
        h,q=line.split('  ',1);p=root/q
        assert p.is_relative_to(root)and p.resolve()==p and q not in members and sha(p)==h,q
        members.add(q)
    if complete:
        actual={str(p.relative_to(root))for p in root.rglob('*')if p.is_file()
          and not p.is_relative_to(W)and p!=listing}
        assert actual==members,sorted(actual^members)[:8]
    return len(members)
def closure(graph,roots):
    marked=set();todo=list(roots)
    while todo:
        n=todo.pop()
        if n not in marked:
            marked.add(n);todo.extend(graph[n])
    return marked
def metadata():
    plan=load(R/'plan.json')
    assert plan['schema']==1 and len(plan['prior'])==2128
    graph={k:v['imports']for k,v in plan['prior'].items()}
    assert len(plan['tables'])==26
    for v in plan['tables']:graph[v['name']]=[]
    assert set(plan['modules']).isdisjoint(graph)
    for n,r in plan['modules'].items():
        assert re.fullmatch('[a-zA-Z0-9_]+',n),n
        src=S/(n+'.lean');assert sha(src)==r['source'],n
        text=src.read_text()
        assert re.findall(r'^(?:(?:public|meta) )*import\s+(\S+)',text,re.M)==r['refs'],n
        assert r['deps']==[m for m in r['refs'] if m.split('.')[0] not in
            ('Mathlib','Std','Lean','Init','Aesop','Batteries','Qq')],n
        assert re.findall(r'^#print axioms (\S+)',text,re.M)==r['checks'],n
        assert not re.search(r'\b(sorry|sorryAx|ofReduceBool|admit|native_decide|run_tac)\b|^\s*(axiom|unsafe|partial)\b',text,re.M),n
        graph[n]=r['deps']
    assert closure(graph,plan['roots'])==graph.keys()
    assert {p.stem for p in S.glob('*.lean')}==plan['modules'].keys()
    st=load(R/'statement.json')
    for n,h in st['files'].items():assert h==plan['modules'][n]['source']
    lines=(S/'TheoremTwo.lean').read_text().splitlines(keepends=True)
    for label,v in st['declarations'].items():
        start,stop=v['lines'];s=''.join(lines[start-1:stop])
        assert hashlib.sha256(s.encode()).hexdigest()==v['sha256']
        assert s.startswith('theorem '+label.split('.')[-1]+' :')and not v['binders']
    assert len(st['declarations'])==5
    selftest()
    return plan,graph

class Check:
    def __init__(self,plan,graph):
        self.plan=plan;self.graph=graph;self.items=plan['modules']
        self.expected=load(R/'result.json')['files']
        self.verified={};self.fresh=[];self.cached=[]
        self.bin=paths('EDEN_LEAN_BIN')
        self.base=paths('EDEN_KIT')
        self.project=paths('EDEN_PROJECT')
        self.core=self.base/'work/wide/core';self.lower=self.base/'eden-lower-kernel'
        assert not W.is_relative_to(self.base)and not self.base.is_relative_to(W)
        for folder in (P,B,A,I,O):
            assert folder.resolve()==folder
            folder.mkdir(exist_ok=True)
        assert not any(S.glob('*.olean*'))
        self.env=dict(os.environ,PATH=str(self.bin)+os.pathsep+os.environ['PATH'],
            GIT_OPTIONAL_LOCKS='0',LEAN_NUM_THREADS='1')
        self.env.pop('LEAN_PATH',None)
        self.lean=self.bin/'lean'
        self.ver=sp.check_output([self.lean,'--version'],cwd=W,env=self.env,text=True).strip()
        assert 'version 4.33.1,'in self.ver and sys.byteorder=='little'
        deps=self.lower/'source/lake-manifest.json'
        assert sha(deps)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
        cfg=load(deps)
        self.libs=[]
        for pkg in cfg['packages']:
            path=self.project/cfg['packagesDir']/pkg['name']
            def git(*args):
                return sp.check_output(['git','-C',path,*args],text=True,env=self.env).strip()
            assert git('rev-parse','HEAD')==pkg['rev']and not git('status','--porcelain','-uno'),path
            lib=(path/'.lake/build/lib/lean').resolve()
            if pkg['name']=='mathlib':assert lib.is_dir(),lib
            self.libs.append(lib)
        assert len(self.libs)==9
        self.external=[self.bin.parent/'lib/lean',*self.libs]
        self.env['LEAN_PATH']=os.pathsep.join(map(str,[B,I,*self.libs]))
        match(W/'session.json',dict(lean=self.ver,compiler=sha(self.lean),pins=sha(deps),
          prices=WITNESS,plan=sha(R/'plan.json'),base=EXPECT_BASE,flags=FLAGS))
        out('PASS version and pins',self.ver)
    def anchor(self):
        K=self.base
        assert sha(K/'SHA256SUMS')==EXPECT_BASE
        count=manifest(K)
        assert count==4779
        assert sha(K/'code/MakeNumbers.lean')==EXPECT_NUM
        assert sha(K/'results/imports.json')=='d4881c088216b07eb8e8926e23671879d7fa9264b49972d372c8fce37982d5e8'
        imports=load(K/'results/imports.json')
        assert len(imports)==2131
        table=self.plan['prior'];base=K/'work/wide/proof'
        low=self.lower/'work/build'
        dirs=[base/'math',base/'checked',base/'common',self.core/'sectors',low]
        assert load(base/'imports.json')==imports,'Complete verify.py full of v1 first'
        def attach(p,q):
            assert p.is_file()and p.resolve()==p and p.is_relative_to(K)
            q.parent.mkdir(exist_ok=True,parents=True)
            assert q.parent.resolve()==q.parent
            if not q.is_symlink():q.symlink_to(p)
            assert q.resolve()==p
        amount=0
        pinned=set()
        for n,r in sorted(table.items()):
            assert re.fullmatch('[a-zA-Z0-9_.]+',n)and r['imports']==imports[n]
            location=rel(n)
            available=[p/location for p in dirs if (p/location).is_file()]
            assert len(available)==1 or (n=='WideOps'and len(available)==2),n
            data=K/'results/receipts'/(n+'.json')
            if data.exists():old=load(data)['object']
            elif n.startswith('Bundle'):old=load(K/'results/bundles'/(n+'.json'))['output']
            else:old=load(self.lower/'audit'/(n+'.json'))['object']
            for p in available:assert sha(p)==old==r['object'],n
            p=available[0]
            attach(p,I/location);pinned.add(I/location);amount+=p.stat().st_size
            self.verified[n]=old
        for path,h in load(R/'aux.json').items():
            f=low/path
            assert sha(f)==h
            attach(f,I/path);pinned.add(I/path)
        assert {p for p in I.rglob('*')if p.is_file()}==pinned
        out('PASS verified v1 source hashes',count,'imports',len(table),'object bytes',amount)
    def check_data(self):
        for line in (self.base/'code/cert.sha256').read_text().splitlines():
            h,n=line.split()
            assert sha(self.core/n)==h,n
        out('PASS three v1 inputs')

    def numeric(self):
        data=P/'prices.bin'
        for name in ('prices','prices.bin','proposed.bin','MakeNumbers.lean','MakeNumbers.c','generate'):
            assert not (P/name).is_symlink()
        if not data.exists():
            self.check_data()
            sp.run([os.environ.get('CXX','c++'),'-O3','-std=c++17',D/'prices.cpp','-o','prices'],
                env=self.env,cwd=P,check=True)
            out('Regenerating the proposal using 25+15 integer sweeps')
            start=time.monotonic()
            import tempfile
            with tempfile.TemporaryDirectory(dir=P)as td:
                p=Path(td)/'prices.bin'
                with (O/'generator.log').open('wb')as f:
                    sp.run([P/'prices',self.core/'cert',p],env=self.env,cwd=P,
                        stdout=f,stderr=sp.STDOUT,check=True)
                assert p.stat().st_size==430347232 and sha(p)==WITNESS
                os.replace(p,data)
            out('PASS regenerated proposal',round(time.monotonic()-start,2),'seconds')
        assert data.stat().st_size==430347232 and sha(data)==WITNESS
        env=dict(self.env,LEAN_PATH=str(B))
        literal=self.base/'code/MakeNumbers.lean'
        tool=P/'generate'
        saved=P/'tool.json'
        if not saved.exists():
            shutil.copyfile(literal,P/'MakeNumbers.lean')
            assert sha(P/'MakeNumbers.lean')==EXPECT_NUM
            msg=sp.check_output([self.lean,'-j1','-DautoImplicit=false','-c','MakeNumbers.c',
                 'MakeNumbers.lean'],env=env,cwd=P,text=True,stderr=sp.STDOUT)
            guard('literal generator',msg)
            sp.run([self.bin/'leanc','-O3','-o','generate','MakeNumbers.c'],env=env,cwd=P,check=True)
            write(saved,dict(source=EXPECT_NUM,tool=sha(tool)))
        assert load(saved)==dict(source=EXPECT_NUM,tool=sha(tool))and sha(P/'MakeNumbers.lean')==EXPECT_NUM
        total=0
        with data.open('rb') as f:
            for j,rec in enumerate(self.plan['tables']):
                n=rec['name'];count=rec['pages'];size=count*2048
                assert n==f'TPrice{j:02d}'and rec['first']==total and count==min(256,6567-total)
                raw=f.read(32*size)
                assert len(raw)==32*min(size,13448351-total*2048)
                raw=raw.ljust(32*size,b'\0')
                block=bytearray(80*size)
                for k in range(8):
                    for r in range(4):block[40+5*k+r::80]=raw[4*k+r::32]
                assert hashlib.sha256(block).hexdigest()==rec['data']
                p=B/(n+'.olean');receipt=A/(n+'.json')
                assert not p.is_symlink()and not receipt.is_symlink()
                if not receipt.exists():
                    table=P/(n+'.bin')
                    assert not table.is_symlink()
                    table.write_bytes(block)
                    result=[]
                    for op in ('write','check'):
                        text=sp.check_output([tool,op,n,table,'160',str(count)],cwd=B,
                            env=env,text=True,stderr=sp.STDOUT)
                        guard(n,text)
                        assert re.fullmatch(f'{op} {n} pages {count} bytes {len(block)} ms '+r'[0-9]+',text.strip()),n
                        result.append(text.strip())
                    assert sha(p)==rec['object'],n
                    table.unlink()
                    write(receipt,dict(spec=rec,log=result))
                    out('PASS numeral readback',n,count)
                saved=load(receipt)
                assert saved['spec']==rec and sha(p)==rec['object']and len(saved['log'])==2,n
                for op,line in zip(('write','check'),saved['log']):
                    assert re.fullmatch(f'{op} {n} pages {count} bytes {len(block)} ms '+r'[0-9]+',line),n
                self.verified[n]=rec['object'];total+=count
        assert total==6567
        out('PASS all natural-number pages checked',total)

    def selected(self,n):
        return I/rel(n) if n in self.plan['prior'] else B/rel(n)
    def dependency_paths(self,n,spec):
        src=S/(n+'.lean')
        files=sp.check_output([self.lean,'--deps',src.name],cwd=S,env=self.env,text=True)
        got=set()
        for line in files.splitlines():
            p=Path(line).absolute()
            if any(p.is_relative_to(root) for root in self.external):continue
            got.add(p)
        want={self.selected(k) for k in spec['deps']}
        assert got==want,(n,got^want)
    def preflight(self):
        names=set(self.items)|{v['name']for v in self.plan['tables']}
        for p in B.iterdir():
            assert not p.is_symlink()and p.suffix=='.olean'and p.stem in names,p
    def one(self,n,fresh=False):
        if n in self.verified and not fresh:return
        if n not in self.items:raise RuntimeError('missing object: '+n)
        spec=self.items[n];src=S/(n+'.lean')
        for d in spec['deps']:self.one(d)
        if (W/'PAUSE').exists():raise SystemExit('Paused between kernel calls. Remove work/PAUSE to continue.')
        inputs={k:self.verified[k]for k in spec['deps']}
        key=dict(inputs=inputs,source=spec['source'],lean=self.ver,flags=FLAGS)
        obj=B/(n+'.olean');log=O/(n+'.log');rec=A/(n+'.json')
        assert not any(p.is_symlink()for p in (src,obj,log,rec))
        assert sha(src)==spec['source'],n
        self.dependency_paths(n,spec)
        if rec.exists()and not fresh:
            row=load(rec)
            assert row['key']==key and row['object']==sha(obj)and row['log']==sha(log),n
            assert row['reports']==scan(n,src.read_text(),log.read_text())
            self.cached.append(n)
        else:
            start=time.monotonic()
            prev=load(rec)if rec.exists()else None
            for attempt in range(3):
                with log.open('wb')as f:
                    q=sp.Popen([self.lean,*FLAGS,'-o',obj,src.name],cwd=S,env=self.env,
                        stdout=f,stderr=sp.STDOUT)
                    _,status,usage=os.wait4(q.pid,0);q.returncode=os.waitstatus_to_exitcode(status)
                text=log.read_text()
                if not (q.returncode and '.olean'in text and 'Interrupted system call'in text):break
            if q.returncode or any(t in text for t in ('error:','sorryAx','ofReduceBool','declaration uses')):
                print(text[-1300:],flush=True);raise RuntimeError((n,'Lean failed',q.returncode))
            answers=scan(n,src.read_text(),text)
            assert sorted(answers)==sorted(spec['checks'])
            assert sha(src)==key['source']
            row=dict(key=key,object=sha(obj),log=sha(log),reports=answers,
                seconds=round(time.monotonic()-start,3),rss=usage.ru_maxrss,
                warnings=text.count('warning:'),finished=now())
            if prev:
                for k in ('key','object','log','reports'):assert prev[k]==row[k],(n,k)
            write(rec,row)
            if n not in self.fresh:self.fresh.append(n)
            if n.startswith('TiltSeg'):
                j=int(n[7:])
                out('segment',j+1,'/ 1642',n,row['seconds'],'s')
            else:out('PASS',n,row['seconds'],'s',len(answers),'reports')
        assert row['object']==self.expected[n],('Different reference object',n)
        self.verified[n]=row['object']
    def build(self,roots):
        self.preflight()
        for n in roots:self.one(n)
        data={m:self.verified[m]for m in sorted(self.verified)if m in self.items}
        scope=closure(self.graph,roots)
        assert scope<=self.verified.keys()
        out('Verified extension modules',len(data),'new',len(self.fresh),'reused',len(self.cached))
        return data

    def paths(self,full):
        """Decode a graph from the environment, distinct from the source import DAG."""
        import graph as g
        seeds=g.SEEDS if full else g.PILOT
        main='TheoremTwoMargins' if full else 'T2Reduce'
        assert main in self.verified
        root='proof'if full else 'analytic'
        names=root+'-modules.txt'
        tsv=root+'.tsv';src=O/(root+'Links.lean')
        assert not any(p.is_symlink()for p in (src,O/names,O/tsv))
        (O/names).write_text('\n'.join(sorted(self.verified))+'\n')
        report='\n'.join('#print axioms '+n for n in seeds)
        body=(D/'checks/Inspect.lean').read_text().replace('import Lean\n','import Lean\nimport '+main+'\n',1)
        body+=f'\n#inspectEden "{names}" "{tsv}" '+' '.join(seeds)+'\n'+report+'\n'
        src.write_text(body)
        output=O/(root+'Links.log')
        assert not output.is_symlink()
        with output.open('wb')as f:
            q=sp.run([self.lean,*FLAGS,src.name],cwd=O,env=self.env,stdout=f,stderr=sp.STDOUT)
        text=output.read_text()
        guard('dependency export',text)
        assert q.returncode==0 and 'error:'not in text and 'Checked local closure'in text,text[-600:]
        answers=scan(main+'Links',body,text)
        assert sorted(answers)==sorted(seeds)and all(set(v)=={'propext','Classical.choice','Quot.sound'}for v in answers.values())
        details=g.verify(O/tsv,self.plan,full=full)
        assert f"Checked local closure of {details['graph']['declarations']} declarations"in text
        write(O/(root+'-graph.json'),details)
        out('PASS closure from Lean terms',details)
        return details
    def reenter(self,modules):
        for m in modules:
            assert m in self.items and sha(B/(m+'.olean'))==self.verified[m]
            f=O/(m+'-checker.log')
            assert not f.is_symlink()
            r=sp.run([self.bin/'leanchecker','--verbose',m],cwd=W,env=self.env,
                text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
            f.write_text(r.stdout)
            guard(m,r.stdout)
            assert r.returncode==0 and r.stdout.splitlines()==['replaying '+m],m
            out('PASS separate kernel replay',m)
    def negative(self,full):
        """Reject six wrong model identities and, in full mode, four altered results."""
        source=['import T2Literal','open ProbabilityTheory MeasureTheory OAI.PlanarFPP',
            'open EdenFiniteDistance','set_option autoImplicit false']
        if full:source[0]='import TheoremTwo\nimport T2Literal'
        tests=[
          '(fun w : Edge → ℝ ↦ passageTime w (0:Vertex) (999999,0)) = T',
          '(fun w : Edge → ℝ ↦ passageTime w (0:Vertex) (1000000,1)) = T',
          'L = T',
          'P = Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 2)',
          'Step.east.edge 0 = Step.north.edge 0',
          'Step.west.edge 0 = Step.east.edge 0']
        for target in tests:source.append('example : '+target+' := rfl')
        if full:
            src=S/'TheoremTwo.lean'
            t=src.read_text().split('theorem theorem2 :\n',1)[1].split(' :=\n',1)[0].strip()
            for old,new in (('435810','435809'),('995073164971','995073164972'),
                ('≤ T w ∧ T w ≤ 439102','≤ L w ∧ L w ≤ 439102'),('∧\n      (384326 ≤ T w','∨\n      (384326 ≤ T w')):
                assert t.count(old)==1,(old,t)
                source.append('example : '+' '.join(t.replace(old,new).split())+' := EdenFiniteDistance.theorem2')
        test=O/'Rejected.lean'
        assert not test.is_symlink()
        test.write_text('\n'.join(source)+'\n')
        r=sp.run([self.lean,*FLAGS,test.name],cwd=O,env=self.env,
            text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
        (O/'Rejected.log').write_text(r.stdout)
        hits=re.findall(r'^Rejected\.lean:(\d+):[0-9]+: error(?:\([^)]*\))?: (.*)$',r.stdout,re.M)
        expected=[i+1 for i,line in enumerate(test.read_text().splitlines())if line.startswith('example')]
        guard('negative control',r.stdout,negative=True)
        assert len(re.findall(r'\berror(?:\([^)]*\))?:',r.stdout))==len(expected)
        assert r.returncode==1 and [int(k)for k,s in hits]==expected and all(
            'type mismatch'in s.lower()or 'definitionally equal'in s.lower()for _,s in hits),r.stdout[:650]
        out('PASS negative type controls',len(hits))

def receipt(b,objects,detail):
    assert set(objects)==set(b.items)
    assert len(b.verified)==len(b.graph)
    assert all(sha(b.selected(n))==digest for n,digest in b.verified.items())
    answers={m:load(A/(m+'.json'))['reports']for m in objects}
    for m in REFERENCE_LOGS:
        assert answers[m]
        assert (O/(m+'.log')).read_bytes()==(R/(m+'.log')).read_bytes(),m
    stats=dict(lean=b.ver,inputs=len(b.plan['prior']),fresh=len(set(b.fresh)),reused=len(set(b.cached)-set(b.fresh)),
        modules=len(objects),numeral_modules=len(b.plan['tables']),
        spent_seconds=sum(load(A/(m+'.json'))['seconds']for m in objects),
        max_rss=max(load(A/(m+'.json'))['rss']for m in objects),
        checks=sum(len(x)for x in answers.values()),anchors=answers['TheoremTwo'],
        files=objects,graph=detail,prices=WITNESS)
    expected=load(R/'result.json')
    for k in ('inputs','modules','numeral_modules','checks','anchors','files','graph','prices'):
        assert stats[k]==expected[k],k
    out('PASS matching references, objects, declarations and axiom lists')
    write(W/'result.json',stats)
    out('PASS complete new kernel replay',stats['checks'],'reports')
def inspect_saved(plan):
    for p in [R/'result.json',*(R/(m+'.log')for m in REFERENCE_LOGS)]:
        if not p.is_file()or p.is_symlink():raise SystemExit('Missing reference: '+p.name)
    data=load(R/'result.json')
    assert set(data['files'])==plan['modules'].keys()
    assert data['modules']==len(plan['modules'])and data['prices']==WITNESS
    assert data['checks']==sum(len(r['checks'])for r in plan['modules'].values())
    assert data['graph']['complete']and data['graph']['segments']==1642
    assert data['graph']['blocks']==6567 and data['graph']['rows']==107586808
    for m in REFERENCE_LOGS:
        text=(R/(m+'.log')).read_text()
        got=scan(m,(S/(m+'.lean')).read_text(),text)
        if m=='TheoremTwo':assert got==data['anchors']
    for name,h in PINNED.items():
        assert sha(D/name)==h,('Pinned file changed',name)
    out('PASS reference reports. File evidence alone does not run Lean.')
def main(mode):
    count=manifest(D,True)
    plan,graph=metadata()
    out('PASS package integrity',count,'files')
    inspect_saved(plan)
    if mode=='audit':return
    if mode not in ('analysis','sample','full','fresh'):raise SystemExit('Use audit, analysis, sample, full or fresh.')
    assert W.resolve()==W
    empty=not W.exists() or not any(W.iterdir())
    if mode=='fresh'and not empty:raise SystemExit('fresh requires an unused extraction. Use full to resume.')
    W.mkdir(exist_ok=True)
    guard=W/'build.lock'
    assert not guard.is_symlink()
    with guard.open('a')as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if mode=='fresh'and any(p!=guard for p in W.iterdir()):raise SystemExit('Nonempty workspace')
        b=Check(plan,graph);b.anchor()
        if mode=='analysis':
            b.build(['T2Reduce','T2Literal','T2Minimum','GammaLiteral','MirrorAudit','ReserveResult'])
            b.negative(False)
            out('PASS conditional reduction and unconditional mean. Positive price checks omitted.')
            return
        b.numeric()
        b.build(['TiltNegative','TiltSeg0000','TiltSeg0490','TiltSeg1641'])
        if mode=='sample':
            out('PASS 11 blocks and two rejection tests. No full coverage claim.')
            return
        objs=b.build(plan['roots'])
        b.one('TheoremTwoAudit',fresh=True)
        b.negative(True)
        detail=b.paths(True)
        b.reenter(['TheoremTwo','TheoremTwoAudit','TheoremTwoMargins','T2Apply','MeanClosed','T2Reduce'])
        if mode=='fresh':
            assert not b.cached and len(b.fresh)==len(plan['modules'])
        receipt(b,objs,detail)
        out('Built from empty work directory'if empty else'Validated a resumed work directory',
            'new source modules',len(b.fresh),'reused',len(set(b.cached)-set(b.fresh)))
        print((O/'TheoremTwoAudit.log').read_text())
        out('PASS Theorem 2. Five tails, two mean endpoints, three probabilities and the earlier thresholds.')
if __name__=='__main__':
    if len(sys.argv)!=2:raise SystemExit('Choose audit, analysis, sample, full or fresh.')
    start=time.monotonic()
    main(sys.argv[1])
    out('Elapsed seconds',round(time.monotonic()-start,3))

