"""Offline saved-evidence audit, small pilot, or full kernel verification."""
from pathlib import Path
import sys,os,re,subprocess as sp,hashlib,time,argparse,json,shutil,fcntl
assert __debug__
K=Path(__file__).parent.resolve()
sys.path.insert(0,str(K/'code'))
import evidence as e
import extra
from declarations import walk
def run(*a,here=K):
    sp.run([sys.executable,'-I','-B','-u',*map(str,a)],cwd=here,check=True)
def compare_replay(P,indices):
    for i in indices:
        m=f'Zone{i:04d}';raw=f'Bundle{i:04d}'
        ref=e.load(K/'results/receipts'/(m+'.json'))
        record=e.load(P/'receipts'/(m+'.json'))
        src=P/'checked'/(m+'.lean')
        assert e.sha(src)==ref['key']['source']==record['key']['source']
        assert e.sha(P/'checked'/(m+'.olean'))==record['object']
        assert (P/'traces'/(m+'.log')).read_bytes()==(K/'results/traces'/(m+'.log')).read_bytes()
        meta=P.parent/'core/sectors'/(raw+'.json')
        assert record['key']['incoming']==dict(baseline=e.sha(P/'base.json'),data=e.sha(meta))
        assert e.load(meta)['raw_sha256']==e.load(K/'results/bundles'/meta.name)['raw_sha256']
        assert record['reports']==[f'Zone{i}.ready']
def replay(mode,jobs,builders):
    W=K/'work'
    W.mkdir(exist_ok=True)
    assert W.resolve()==W and not W.is_symlink()
    with (W/'check.lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        for k in ('EDEN_LEAN_BIN',)if mode=='sample'else ('EDEN_LEAN_BIN','EDEN_PROJECT'):
            assert os.environ.get(k) and Path(os.environ[k]).is_absolute() and Path(os.environ[k]).is_dir(),k
            os.environ[k]=str(Path(os.environ[k]).resolve())
        os.environ.pop('LEAN_PATH',None)
        os.environ['PATH']=os.environ['EDEN_LEAN_BIN']+os.pathsep+os.environ['PATH']
        os.environ['ORX_NO_UPDATE_CHECK']='1'
        full=(mode=='full')
        L=K/'eden-lower-kernel'
        if full:
            run('verify.py',here=L)
            os.environ['EDEN_LOWER']=str(L/'work')
        target=W/'wide'
        run(K/'code/data_prep.py',target,mode,builders)
        P=target/'proof'
        if not full:
            run('series.py','list',0,53,820,here=P)
            compare_replay(P,[0,53,820])
            print('PASS kernel sample only: 23 blocks, 46239 words, including last block. No interval claimed by this mode.')
            return
        run('finish.py','math',here=P)
        run('series.py',0,821,jobs,here=P)
        compare_replay(P,range(821))
        run('complete.py','close',here=P)
        e.check(P,L/'work')
        assert e.load(P/'imports.json')==e.load(K/'results/imports.json')
        import finish as f
        other=W/'independent'
        other.mkdir(exist_ok=True)
        proof=(K/'independent/Independent.lean').read_bytes()
        (other/'Independent.lean').write_bytes(proof)
        result=sp.check_output([f.q.lean,*f.q.flags,'-o','Independent.olean','Independent.lean'],
            cwd=other,env=f.q.env,text=True,stderr=sp.STDOUT)
        assert not any(t in result for t in ('sorryAx','ofReduceBool','declaration uses','error:'))
        assert result.strip() in (K/'independent/openresearch.log').read_text()
        assert result.count('depends on axioms:')==3
        (other/'Independent.log').write_text(result)
        walk(P,W/'reachability',K/'code/Paths.lean')
        assert e.load(W/'reachability/counts.json')==e.load(K/'results/counts.json')
        extra.replay(P,L/'work',W)
        print('PASS full local kernel replay of both endpoints and the joint almost-sure limit.')
if __name__=='__main__':
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument('mode',choices=['audit','sample','full'],nargs='?',default='audit')
    a.add_argument('--jobs',type=int,choices=range(1,6),default=1)
    a.add_argument('--builders',type=int,choices=range(1,7),default=2)
    args=a.parse_args()
    start=time.monotonic()
    e.saved()
    extra.saved()
    if args.mode!='audit':replay(args.mode,args.jobs,args.builders)
    print('Elapsed seconds',round(time.monotonic()-start,1))
