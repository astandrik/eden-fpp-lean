from pathlib import Path
import sys,os,subprocess as sp,collections,time,hashlib,shutil,re,json
assert __debug__
D=Path(__file__).parent.resolve()
def run(P,output,mods):
    P=P.resolve()
    out=output.resolve()
    out.mkdir(exist_ok=True,parents=True)
    sys.path.insert(0,str(P))
    import finish as f
    q=f.q
    env=dict(q.env,LEAN_PATH=str(out)+os.pathsep+q.env['LEAN_PATH'])
    for name in mods:
        assert name in ('ReviewCore','ReviewPaper','ReviewSharp','ReviewAudit','RepeatedArrow')
        src=D/(name+'.lean')
        t=src.read_text()
        assert not re.search(r'\b(sorry|axiom|admit|unsafe|native_decide|ofReduceBool|run_tac)\b',t)
        path=out/src.name
        if path!=src:shutil.copyfile(src,path)
        required=f.imports(t)
        deps=set(Path(x).resolve()for x in sp.check_output([q.lean,'--deps',src.name],cwd=out,env=env,text=True).splitlines())
        local={x for x in deps if not x.is_relative_to(q.bin.parent/'lib/lean')}
        expected={out/(m+'.olean')if m.startswith('Review')else f.path(m)for m in required}
        assert local==expected,(name,local^expected)
        snap={n.stem:f.sha(n) for n in local}
        target=name+'.olean';start=time.monotonic()
        for attempt in range(3):
            r=sp.run(['nice','-n','10',q.lean,*q.flags,'-o',target,path.name],cwd=out,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
            if not (r.returncode and '.olean' in r.stdout and 'Interrupted system call'in r.stdout):break
        elapsed=round(time.monotonic()-start,3)
        dest=out/(name+'.log')
        dest.write_text(r.stdout)
        if r.returncode or any(x in r.stdout for x in ['error:','sorryAx','ofReduceBool','declaration uses']):
            print(r.stdout[:1750],flush=True);raise RuntimeError(name)
        reports=[]
        for line in r.stdout.splitlines():
            if line.startswith("'")and 'axioms'in line:
                m=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
                assert m,line
                assert not m[2]or set(m[2].split(', '))<={'Classical.choice','Quot.sound','propext'},line
                reports.append(m[1])
        assert reports and collections.Counter(reports)==collections.Counter(re.findall(r'^#print axioms (\S+)',t,re.M))
        assert f.sha(path)==f.sha(src)and snap=={n.stem:f.sha(n)for n in local}
        rec=dict(name=name,lean=q.version,imports=snap,flags=q.flags,source=f.sha(src),object=f.sha(out/target),log=f.sha(dest),reports=reports,seconds=elapsed)
        (out/(name+'.json')).write_text(json.dumps(rec,sort_keys=True,indent=2)+'\n')
        print('PASS',name,len(reports),'reports',elapsed,'s',flush=True)
if __name__=='__main__':run(Path(sys.argv[1]),Path(sys.argv[2]),sys.argv[3:])
