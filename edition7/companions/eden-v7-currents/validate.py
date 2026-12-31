"""Verify the material in this directory. A fresh Lean check is optional and separate."""
from pathlib import Path
import sys,hashlib,json,subprocess,os,tempfile,argparse,shutil,re,math
from fractions import Fraction as Q
assert sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site and __debug__
d=Path(__file__).resolve().parent
def h(p):
    assert p.is_file()and not p.is_symlink()and p.resolve()==p
    return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads((d/p).read_bytes())
def integrity():
    m={}
    for s in (d/'SHA256SUMS').read_text().splitlines():
        digest,name=s.split('  ',1)
        assert name not in m
        m[name]=digest
    assert all(not p.is_symlink() for p in d.rglob('*'))
    assert m=={p.relative_to(d).as_posix():h(p)for p in d.rglob('*')if p.is_file()and p.name!='SHA256SUMS'}
    return m
def regenerate():
    for file,out in [('derive.py','derived.json'),('expanded.py','extended.json'),('best4.py','best4.json'),
                     ('rounding.py','round.json'),('emit.py','TrialThree.lean'),('emit4.py','TrialFour.lean')]:
        data=subprocess.check_output([sys.executable,'-IB','-S',d/file],cwd=d)
        assert data==(d/out).read_bytes(),file
        print('matched',out,flush=True)
def verify_limits():
    a=read('derived.json');b=read('extended.json');f=read('best4.json');r=read('round.json')
    assert a['integer']==42490472687 and a['attainers']==r['attainers']==189
    assert r['passes']==62 and r['shifted_tests'][0]['raw_and_floor'][2][1]<0
    assert min(q[1] for q in r['shifted_tests'][-1]['raw_and_floor'])>=0
    assert f['attainers']==117 and f['ceiling']==50223535814 and len(b['cases'])==23
    required=math.ceil(Q(10**24,4086485))-244709030338783178
    assert required==53384759182 and required-f['ceiling']==3161223368
    costs=[1,2,3,4,5,6,7,8,1,2,3,4]
    for item in b['lp']:
        ii=[k-1 for k in item['variables']]
        score=[costs[i]for i in ii]
        if 'dual'in item:
            v=[Q(t)for t in item['arg']]; weights=[Q(item['dual'].get(str(i),0))for i in range(len(b['cases']))]
            assert min(weights)>=0
            assert all(sum(-w*t['r'][i] for w,t in zip(weights,b['cases'],strict=True))==costs[i]for i in ii)
            assert sum(w*t['a']for w,t in zip(weights,b['cases'],strict=True))==Q(item['value'])
            assert sum(s*u for s,u in zip(score,v,strict=True))==Q(item['value'])
            assert math.floor(Q(item['value']))==item['floor']
            ray=False
        else:
            ray=True
            v=[Q(t)for t in item['unbounded']]
            assert sum(s*u for s,u in zip(score,v,strict=True))>0
        for row in b['cases']:
            assert (0 if ray else row['a'])+sum(row['r'][i]*x for i,x in zip(ii,v,strict=True))>=0
    for m in ('TrialThree','TrialFour','Limits'):
        src=(d/(m+'.lean')).read_text()
        assert not re.search(r'\b(sorry|admit|native_decide|axiom|unsafe|sorryAx|ofReduceBool|ofReduceNat)\b',src)
        reports(d/'records'/(m+'.log'),src)
        assert (d/'records'/(m+'.fresh')).read_text()=='replaying '+m+' with --fresh\n'
    print('Exact certificates and saved diagnostics checked. Only the specified finite tests are covered.')
def reports(log,s):
    p=log.read_text()
    assert not re.search(r'warning:|error:|PANIC|sorryAx|unknown identifier|unexpected',p)
    pairs=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",p,re.M)
    assert [q[0]for q in pairs]==re.findall(r'^#print axioms (\S+)',s,re.M)
    for name,terms in pairs:
        if terms:assert set(re.split(r',\s*',terms))<={'Classical.choice','propext','Quot.sound'}
def replay(bins):
    cmd=['-j1','-DElab.async=false','-DwarningAsError=true','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
    binaries=bins.resolve()
    assert all((binaries/q).is_file()for q in ['lean','leanchecker'])
    with tempfile.TemporaryDirectory()as folder:
        tmp=Path(folder);env={'HOME':os.environ['HOME'],'PATH':str(binaries)+':/usr/bin:/bin','LEAN_PATH':str(tmp),
          'LEAN_NUM_THREADS':'1','LC_ALL':'C','TZ':'UTC','TMPDIR':str(tmp)}
        def run(tool,*args,exit=0):
            t=subprocess.run([binaries/tool,*args],env=env,cwd=tmp,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            assert t.returncode==exit,(tool,t.returncode,t.stdout[:500])
            return t.stdout
        version=run('lean','--version')
        assert b'4.33.1,'in version and b'819816b2e0a3bf405af45ae5c7af2491d8f5bee6'in version
        for m in ['TrialThree','TrialFour','Limits']:
            src=d/(m+'.lean');shutil.copyfile(src,tmp/src.name)
            compiled=run('lean',*cmd,'-o',m+'.olean',src.name)
            log=tmp/(m+'.log');log.write_bytes(compiled);reports(log,src.read_text())
            print('Lean typechecked',m,flush=True)
        shutil.copyfile(d/'negative.txt',tmp/'IntendedFailures.lean')
        wrong=run('lean',*cmd,'IntendedFailures.lean',exit=1)
        assert wrong==(d/'records/negative.log').read_bytes()
        print('Three incorrect endpoints rejected.',flush=True)
        check=run('leanchecker','-v','--fresh','Limits')
        assert check==b'replaying Limits with --fresh\n'
        print('Full fresh replay of Limits passed.')
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rebuild',action='store_true',help='Rederive the physical contacts and regenerate all numbers and both Lean certificates.')
    parser.add_argument('--lean-bin',type=Path,help='Path to the local Lean toolchain bin directory for a fresh kernel replay.')
    args=parser.parse_args()
    prev=integrity()
    if args.rebuild:regenerate()
    verify_limits()
    if args.lean_bin:replay(args.lean_bin)
    assert integrity()==prev
