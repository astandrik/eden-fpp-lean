"""Verify the strengthened real-time corollary against the revised article imports.

Use Python 3.12 -IB -S. The --check mode only reads an existing result.
The parent tree must have a recorded fresh replay of the revised graph.
"""
from pathlib import Path
import argparse,fcntl,hashlib,itertools,json,os,re,sys
if not (__debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB -S verify_time.py")
root=Path(__file__).resolve().parent
plan="7fa025e07c6fb8254dee9647fb960682129c820ada8bff95ee2c59cbb1a5db32"
checker="f7ffe53c82afdde524054d0080ff26ab41095dbc66d5b846b8cd48dbfb58b905"
mutations_digest="6bcbee813865fc4b16aad1beef470c41c5672d3dea1213c94d4443703a4eda78"
sequence=['FrontRate7','Hit7','Equation21','Clock7','Cross7','Shared7','RimTime7','RimRead7']
def sha(file):
    assert file.resolve()==file and file.is_file()
    with file.open('rb')as stream:return hashlib.file_digest(stream,'sha256').hexdigest()
def read(file):return json.loads(file.read_bytes())
def store(file,data):
    if not file.exists():
        with file.open('x')as f:json.dump(data,f,indent=1,sort_keys=True);f.write('\n')
    assert read(file)==data,file
def assemble(c,tree):
    assert sha(root/'current_image.py')=="ea1ac2e815d9329d99758bc9559f8e27c1be33f8b5a88e0acb3502acfe5ec499"
    sys.path.insert(0,str(root))
    import current_image
    assert Path(current_image.__file__)==root/'current_image.py'
    return current_image.validate(c,tree)

def run(opts):
    tree=opts.joint.resolve();work=opts.work.resolve()
    assert work.parent.is_dir() and not any(work.is_relative_to(p) for p in [root,tree])
    assert sha(tree/'check.py')==checker and sha(tree/'inputs.json')==plan
    sys.path.insert(0,str(tree))
    import check as c
    assert Path(c.__file__)==tree/'check.py'
    db=c.load(tree)
    assert db['root']=='ArticleRim7' and set(c.closure(db,['ArticleRim7']))==set(db['modules'])
    c.check_sources(tree/'src',db,False)
    parent,profile,records=assemble(c,tree)
    assert set(records)==set(db['modules'])
    if not opts.check:
        work.mkdir(exist_ok=True)
        for folder in ['obj','src','tmp','log']:(work/folder).mkdir(exist_ok=True)
    with (work/'lock').open('rb' if opts.check else 'ab')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        bins,env,current=c.tools(tree,parent,db,opts.portable)
        assert current==profile
        env.update(TMPDIR=str(work/'tmp'),LEAN_PATH=str(work/'obj')+os.pathsep+env['LEAN_PATH'])
        lib=work/'obj';targets=work/'src';log=work/'log'
        manifest=read(root/'scripts.json')
        assert sha(root/'mutations.py')==mutations_digest
        assert not any((Path(v)/'RimTime7.olean').exists() for v in env['LEAN_PATH'].split(os.pathsep)[1:])
        assert set(c.inventory(root/'src'))==set(manifest)
        assert list(sorted(manifest))==sorted(n+'.lean'for n in sequence)
        for f,status in manifest.items():
            assert status['digest']==sha(root/'src'/f)
            assert not c.risky.search((root/'src'/f).read_text())
        identity=dict(sources=sha(root/'scripts.json'),parent=c.key(records),runtime=c.key(current),
            root=plan,driver=sha(Path(__file__).resolve()),flags=c.COMPILER,check=checker)
        if not (work/'start.json').exists():
            assert not opts.check and not list(lib.iterdir()) and not list(log.iterdir())
        if opts.check:assert read(work/'start.json')==identity
        else:store(work/'start.json',identity)
        seen={};queries={};logs={}
        def textfile(file,blob):
            if not file.exists():
                assert not opts.check
                with file.open('xb')as f:f.write(blob)
            assert file.read_bytes()==blob and file.resolve()==file
        def command(n,args,base,expected=0,output=None):
            proof=log/(n+'.json');capture=log/(n+'.log')
            fixed=dict(plan=c.key(identity),predecessors=c.key(logs),args=args)
            if not proof.exists():
                assert not opts.check and not capture.exists()
                if output is not None:assert not output.exists()
                print(c.now(),n,flush=True)
                stats=c.run([bins/args[0],*args[1:]],env,base,capture)
                assert stats['exit']==expected,(n,capture.read_text()[:650])
                store(proof,dict(binding=fixed,stats=stats,output=sha(output)if output else None))
            x=read(proof);s=x['stats']
            assert x['binding']==fixed and s['exit']==expected and s['log']==sha(capture),n
            assert s['seconds']==s['elapsed_ns']/1e9 and s['cpu']>0 and s['rss_bytes']>0
            assert x['output']==(sha(output) if output else None)
            logs[n]=sha(proof)
            return capture.read_text()
        for mod in sequence:
            file=mod+'.lean';item=manifest[file]
            src=root/'src'/file
            assert all(not (Path(directory)/(mod+'.olean')).exists()for directory in env['LEAN_PATH'].split(os.pathsep)[1:])
            assert mod not in records
            imports=re.findall(r'^import (\w+)$',src.read_text(),re.M)
            assert imports==item['imports'] and set(imports)<=set(seen)|{'DistanceTheorem','ArticleRim7'}
            textfile(targets/file,src.read_bytes())
            name=mod+'.olean'
            content=command(mod,['lean',*c.COMPILER,'-o','../obj/'+name,file],targets,output=lib/name)
            assert re.findall(r'^#print axioms (\S+)$',src.read_text(),re.M)==item['queries']
            values=c.reports(content,item['queries'])
            assert [v[0]for v in values]==item['queries']
            queries[mod]=values
            seen[mod]=sha(lib/name)
        assert sum(map(len,queries.values()))==32
        assert queries['RimTime7'][0][0]=='V7Front.revised' and queries['RimRead7'][0][0]=='V7TimeRead.exact_reading'
        assert c.inventory(lib)=={n+'.olean':v for n,v in seen.items()}
        result=command('relative',['leanchecker','-v',*sequence],lib)
        assert result==''.join('replaying '+n+'\n'for n in reversed(sequence))
        sys.path.insert(0,str(root))
        import mutations
        assert Path(mutations.__file__)==root/'mutations.py'
        checks=mutations.checks
        texts=checks(targets,command,textfile,c.COMPILER)
        assert c.inventory(lib)=={n+'.olean':v for n,v in seen.items()}
        assert assemble(c,tree)==(parent,profile,records)
        assert sha(root/'mutations.py')==mutations_digest
        assert c.inventory(root/'src')=={n:item['digest'] for n,item in manifest.items()}
        assert sha(root/'scripts.json')==identity['sources'] and sha(Path(__file__).resolve())==identity['driver']
        assert all(sha(targets/f)==item['digest'] for f,item in manifest.items())
        assert set(logs)==set(sequence)|{'relative','ExpectedTimes7','ChangedTimes7'}
        note=dict(binding=identity,modules=seen,reports=queries,logs=logs,diagnostics=texts,
                  scope='import-relative',parent_modules=len(records),name='V7Front.revised')
        dest=work/'verification.json'
        if opts.check:assert read(dest)==note
        else:store(dest,note)
        print('Verified',len(seen),'modules relative to imports,',sum(map(len,queries.values())),
              'axiom reports.',texts,flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('joint',type=Path)
    ap.add_argument('work',type=Path)
    for flag in ['check','portable']:ap.add_argument('--'+flag,action='store_true')
    opts=ap.parse_args()
    run(opts)
