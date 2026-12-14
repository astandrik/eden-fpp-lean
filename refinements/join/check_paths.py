from pathlib import Path
import collections,json,hashlib,time,sys,os,re,subprocess as sp,shutil
if not __debug__:raise SystemExit('Run Python without optimization flags.')
D=Path(__file__).parent.resolve()
def load(p):return json.loads(Path(p).read_text())
def sha(p):
    with open(p,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def walk(out,lower):
    index=load(out/'join.json')
    assert index['mode']=='full'
    pin=lower/'source/lake-manifest.json'
    assert sha(pin)=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
    cfg=load(pin)
    libs=[Path(os.environ['EDEN_PROJECT']).resolve()/cfg['packagesDir']/r['name']/'.lake/build/lib/lean'for r in cfg['packages']]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[out/'modules',out/'imports',*libs])))
    exe=Path(env['EDEN_LEAN_BIN']).resolve()/'lean'
    assert sp.check_output([exe,'--version'],text=True,env=env).strip()==index['lean']
    (out/'names.txt').write_text('\n'.join(sorted(index['objects']))+'\n')
    shutil.copyfile(D/'Readback.lean',out/'Readback.lean')
    cmd=[exe,'-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false','Readback.lean']
    proc=sp.run(cmd,env=env,text=True,cwd=out,stdout=sp.PIPE,stderr=sp.STDOUT)
    (out/'walk.log').write_text(proc.stdout)
    labels=re.findall(r"^'EdenRevision\.strong' depends on axioms: \[([^\]]+)\]$",proc.stdout,re.M)
    assert proc.returncode==0 and len(labels)==1 and set(labels[0].split(', '))=={'propext','Quot.sound','Classical.choice'},proc.stdout[:680]
    return inspect(out/'joined.tsv')
def inspect(target):
    graph={};owner={};kind={}
    for line in target.read_text().splitlines():
        m,k,n,*refs=line.split('\t')
        assert n not in graph and k in ('def','thm','nat','inductive','ctor','rec','opaque'),n
        graph[n]=set(refs);owner[n]=m;kind[n]=k
    def close(start):
        seen=set();work=[start]
        while work:
            n=work.pop()
            if n not in seen:
                seen.add(n)
                work.extend(graph[n])
        return seen
    def stats(nodes):
        return dict(declarations=len(nodes),modules=len({owner[n]for n in nodes}),edges=sum(len(graph[n])for n in nodes),
              kinds=dict(collections.Counter(kind[n]for n in nodes)))
    joint=close('EdenRevision.strong')
    low=close('EdenRevision.sharp_lower');high=close('Tight.upper')
    assert joint==graph.keys() and low|high<=joint
    def need(ns,*arr):
        assert set(arr)<=ns,sorted(set(arr)-ns)[:15]
    need(low,'Quinn7463.checked','Quinn7463.same','Quinn7463.same_of_bands','EdenPeak.improved','EdenPeak.profiles42',
         'EdenPeak.local_allowance','EdenPeak.reserve','EdenPeak.improved_cap','EdenPeak.drift42','EdenPeak.cutoff42','EdenJoint.realization')
    need(high,'Tight.AllMargins','Tight.strengthened','Tight.extra_ok','Tight.rowOK','WideGeo.slots','WideRoute.members')
    need(joint,'EdenRevision.numerical','EdenRevision.limit','EdenRevision.uniqueness','OAI.PlanarFPP.pathCost',
         'OAI.PlanarFPP.actualSourceTimeConstant_lattice_limits','EdenPeak.logarithm42')
    assert not {'EdenPaper.lower','EdenPaper.upper','EdenPaper.eden_fpp_time_constant_z2'}&joint
    assert not {'Tight.upper','Tight.AllMargins'}&low and not {'Quinn7463.checked','Quinn7463.same'}&high
    count=0
    for i in range(821):
        tag=f'Margin{i}';zone=f'Zone{i}';a=f'Margin{i:04d}';b=f'Zone{i:04d}'
        for j in range(7 if i==820 else 8):
            packed=f'Bundle{i:04d}.v{j}'
            name=f'{tag}.done{j}'
            prior=f'_private.{a}.0.{tag}.prior{j}'
            extra=f'_private.{a}.0.{tag}.extra{j}'
            route=f'_private.{b}.0.{zone}.route{j}'
            price=f'_private.{b}.0.{zone}.prices{j}'
            need(high,packed,name,prior,extra,route,price)
            assert kind[packed]=='nat'and kind[extra]=='thm'
            need(graph[name],prior,extra,packed)
            need(graph[prior],route,price,packed)
            need(graph[extra],packed,'Tight.test')
            count+=1
    assert count==6567
    h=hashlib.sha256()
    for n in sorted(graph):
        h.update(('\t'.join([owner[n],kind[n],n,*sorted(graph[n])])+'\n').encode())
    return dict(sha256=sha(target),canonical_sha256=h.hexdigest(),blocks=count,lower=stats(low),upper=stats(high),joint=stats(joint))
if __name__=='__main__':
    out=Path(sys.argv[1]).resolve();lower=Path(sys.argv[2]).resolve()
    summary=walk(out,lower)
    (out/'walk.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n')
    print('PASS joint dependency graph',summary)
