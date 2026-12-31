"""Verify the scale comparison over the exact radius companion, in an empty directory."""
from pathlib import Path as P
import subprocess as sp,os,hashlib,sys,tempfile,zipfile,re,json
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode and len(sys.argv)==3
here=P(__file__).resolve().parent
bins=P(sys.argv[1]).resolve();archive=P(sys.argv[2]).resolve()
table=json.loads(sp.check_output([sys.executable,'-IB','-S',here/'currents.py']))
with tempfile.TemporaryDirectory()as work:
    root=P(work).resolve()
    env=dict(HOME=os.environ['HOME'],TMPDIR=str(root),TZ='UTC',LC_ALL='C',
       LEAN_PATH=str(root),LEAN_NUM_THREADS='1',PATH=str(bins)+':/usr/bin:/bin')
    def call(tool,args,rc=0):
        result=sp.run([bins/tool,*args],cwd=root,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
        assert result.returncode==rc,(args,result.returncode,result.stdout[:200])
        assert not re.search(r'(?i)\b(PANIC|warning|sorryAx|failed|native_decide|unreachable)\b',result.stdout)
        return result.stdout
    assert '819816b2e0a3bf405af45ae5c7af2491d8f5bee6'in call('lean',['--version'])
    units=['Linear7','Branch7','Seven7','Partition7','Radius7']
    with archive.open('rb')as raw:
        assert hashlib.file_digest(raw,'sha256').hexdigest()=='58fc0216b620eb7c887e8c131d33f64d48bb3774c391eabfa09d9b09ec188b7d'
        raw.seek(0)
        with zipfile.ZipFile(raw)as z:
            for m in units:(root/(m+'.lean')).write_bytes(z.read(m+'.lean'))
            assert json.loads(z.read('seven.json'))==json.loads((here/'seven.json').read_text())
    code=(here/'CurrentRadius7.lean').read_text()
    limits=re.search('def revised : Change :=\\s+⟨([^⟩]+)⟩',code)
    assert list(map(int,limits[1].split(',')))==table['changes']
    assert not re.search(r'\b(sorry|admit|unsafe|axiom|native_decide|run_tac|sorryAx|implemented_by)\b|#eval',code)
    (root/'CurrentRadius7.lean').write_text(code)
    flags=['-j1','-DElab.async=false','-DwarningAsError=true']
    for m in [*units,'CurrentRadius7']:
        res=call('lean',[*flags,'-o',m+'.olean',m+'.lean'])
        names=re.findall(r'(?m)^#print axioms (\S+)',(root/(m+'.lean')).read_text())
        answers=re.findall(r"(?m)^'([^']+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)$",res)
        assert len(names)==len(answers)and names
        for n,(checked,ax)in zip(names,answers,strict=True):
            assert checked=='Box7.'+n
            assert set(ax.split(', ')if ax else [])<={'propext','Classical.choice','Quot.sound'}
        print('Verified',m,len(names),'reports',flush=True)
    pre='import CurrentRadius7\nopen Box7\n'
    exact='example : ∀ R : Int, within R revised ↔ 1033631834952 ≤ R := size\n'
    goal='example : ∀ (R : Int) (x : Change), Valid seven x → within R x → (10 : Int)^24 < 4086485 * (244709030338783178 + gain x) → 100000 * 1033631834952 < 102536 * R := necessary_scale\n'
    (root/'Pin.lean').write_text(pre+exact+goal)
    assert call('lean',[*flags,'Pin.lean'])==''
    (root/'Wrong.lean').write_text(pre+exact.replace('4952','4951')+goal.replace('102536','102535'))
    bad=call('lean',[*flags,'Wrong.lean'],1)
    assert re.findall(r'(?m)^Wrong.lean:(\d+):\d+: error: Type mismatch$',bad)==['3','4'] and bad.count('error:')==2
    assert call('leanchecker',['-v','--fresh','CurrentRadius7'])=='replaying CurrentRadius7 with --fresh\n'
    print('Single fresh replay of CurrentRadius7 passed. Both altered types rejected.')

