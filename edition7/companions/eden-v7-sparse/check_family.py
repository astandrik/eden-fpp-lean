"""Recheck 495 exact primal/dual certificates, the support cover and the recorded diagnostics.
Use --derive to recompute contacts or --lean-bin to build both Lean files in a clean folder."""
import sys,os,re,hashlib,shutil,tempfile,subprocess as sp,math,json,copy,itertools,argparse
from fractions import Fraction as F
from pathlib import Path
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
root=Path(__file__).resolve().parent
def sha(p):
    assert p.is_file()and not p.is_symlink()and p.resolve()==p
    return hashlib.sha256(p.read_bytes()).hexdigest()
def read(name):return json.loads((root/name).read_bytes())
def intact():
    files={p.relative_to(root).as_posix():sha(p)for p in root.rglob('*')if p.is_file()and p.name!='SHA256SUMS'}
    provided={}
    for row in (root/'SHA256SUMS').read_text().splitlines():
        q,k=row.split('  ',1)
        assert k not in provided
        provided[k]=q
    assert files==provided
    return files
cost=[1,2,3,4,5,6,7,8,1,2,3,4]
def dot(a,b):return sum((x*y for x,y in zip(a,b,strict=True)),F())
def certificate(rows,cols,mul,primal):
    assert len(set(cols))==len(cols)and set(cols)<=set(range(1,13))
    a=list(map(F,primal));w={int(i):F(e)for i,e in mul.items()}
    assert len(a)==len(cols)and min(w.values())>0 and min(w)>=0 and max(w)<len(rows)
    val=dot(a,[cost[i-1]for i in cols])
    assert val==sum(w[k]*rows[k]['a']for k in w)
    for i in cols:
        assert sum(-w[k]*rows[k]['r'][i-1]for k in w)==cost[i-1]
    for q in rows:
        assert q['a']+dot(a,[q['r'][i-1]for i in cols])>=0
    return val
def check_all(derive):
    c=read('cover.json');rows=c['rows']
    assert len(rows)==len({tuple(q['addr'])for q in rows})==55
    if derive:
        sys.path.insert(0,str(root))
        import expanded
        assert all(expanded.problem(q['addr'])==q for q in rows)
        print('55 contacts reconstructed with their 12 coefficients and masks.',flush=True)
    universe=set(itertools.combinations(range(1,13),4));assert len(universe)==495
    values={}
    entries=read('projections.json')
    for j,u,v in entries:
        name=tuple(j);assert name in universe and name not in values
        values[name]=certificate(rows,j,u,v)
    assert set(values)==universe
    leader=max(values,key=values.get)
    assert leader==(2,8,10,12)and math.floor(values[leader])==52619806262
    used=set();cap=0;needed=set()
    for q in c['selected']:
        subset=q['variables'];v=certificate(rows,subset,q['dual'],q['arg'])
        assert v==F(q['value']) and q['floor']==math.floor(v)
        cap=max(cap,math.floor(v));needed.update(map(int,q['dual']))
        used.update(itertools.combinations(sorted(subset),4))
    assert used==universe and len(c['selected'])==67
    assert cap==53362391267 and len(needed)==16
    q=read('scalar.json')
    assert set(map(int,q['dual']))<=needed and q['variables']==list(range(1,9))
    assert math.floor(certificate(rows,q['variables'],q['dual'],q['arg']))==50354810892
    assert cap<math.ceil(F(10**24,4086485))-244709030338783178==53384759182
    print('495 exact projection optima. 16 contacts suffice in the Lean cover of 67 families and the scalar case.')
    for i in (0,59,307,494):
        name,u,v=entries[i]
        wrong=copy.deepcopy(u);index=next(iter(wrong));wrong[index]=str(F(wrong[index])+1)
        try:certificate(rows,name,wrong,v)
        except AssertionError:continue
        raise ValueError('accepted a changed multiplier')
    text=sp.check_output([sys.executable,'-IB','-S',root/'write_family.py'],cwd=root)
    assert text==(root/'Currents.lean').read_bytes()
    print('Reproduced Currents.lean and rejected four changed multipliers.')
def diag(m,text):
    assert not re.search(r'warning:|error:|PANIC|sorryAx|unsafe|native_decide|unknown identifier|unreachable code',text)
    expected=re.findall(r'^#print axioms (\S+)',(root/(m+'.lean')).read_text(),re.M)
    reports=re.findall(r"^'([^']+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)$",text,re.M)
    assert len(reports)>0 and [v[0]for v in reports]==expected
    for n,r in reports:
        if r:assert set(r.split(', '))<={'propext','Quot.sound','Classical.choice'}
def check_records():
    for m in ['Currents','Obstruction']:
        diag(m,(root/'records'/(m+'.log')).read_text())
    assert (root/'records/fresh.log').read_bytes()==b'replaying Obstruction with --fresh\n'
    assert (root/'records/negative.log').read_text().count('error:')==3
    print('Reference logs checked. This alone does not run Lean.')
def run(bins):
    with tempfile.TemporaryDirectory()as tmp:
        path=Path(tmp);bp=bins.resolve()
        env=dict(HOME=os.environ['HOME'],PATH=str(bp)+':/usr/bin:/bin',TMPDIR=tmp,LEAN_PATH=tmp,
                 TZ='UTC',LC_ALL='C',LEAN_NUM_THREADS='1')
        def execute(k,args,rc=0):
            p=sp.run([bp/k,*args],env=env,cwd=tmp,stdout=sp.PIPE,stderr=sp.STDOUT)
            assert p.returncode==rc,(p.returncode,p.stdout[:240])
            return p.stdout
        t=execute('lean',['--version'])
        assert b'4.33.1,'in t and b'819816b2e0a3bf405af45ae5c7af2491d8f5bee6'in t
        flags=['-j1','-DElab.async=false','-DwarningAsError=true','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
        for m in ('Currents','Obstruction'):
            shutil.copyfile(root/(m+'.lean'),path/(m+'.lean'))
            output=execute('lean',[*flags,'-o',m+'.olean',m+'.lean'])
            diag(m,output.decode())
            assert output==(root/'records'/(m+'.log')).read_bytes()
            print('Checked',m,flush=True)
        shutil.copyfile(root/'negative.txt',path/'LimitChanges.lean')
        assert execute('lean',[*flags,'LimitChanges.lean'],1)==(root/'records/negative.log').read_bytes()
        print('All intended mismatches found.',flush=True)
        assert execute('leanchecker',['-v','--fresh','Obstruction'])==b'replaying Obstruction with --fresh\n'
        print('Full fresh Obstruction replay passed.',flush=True)
if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--derive',action='store_true')
    cli.add_argument('--lean-bin',type=Path)
    options=cli.parse_args()
    filemap=intact()
    check_all(options.derive);check_records()
    if options.lean_bin:run(options.lean_bin)
    assert filemap==intact()
