"""Lean 4.33.1 supplemental upper certificate over a completed Eden kernel v1 replay.
Run with python3.12 -I -B. The two inputs are read only. The supplied scratch
path is the sole location of new artifacts. The kernel checks all new prices."""
import argparse,fcntl,hashlib,json,os,sys,time
from pathlib import Path
assert __debug__ and sys.version_info>=(3,12)
S=Path(__file__).parent.resolve()
def digest(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def absolute(x):
    p=Path(x)
    if not p.is_absolute():raise argparse.ArgumentTypeError('an absolute path is required')
    return p.resolve()
def unpack(work):
    manifest=S/'SHA256SUMS';names=set();used={}
    for line in manifest.read_text().splitlines():
        h,s=line.split('  ',1);src=S/s
        assert src.resolve()==src and src.is_relative_to(S) and digest(src)==h and s not in names,s
        names.add(s)
        if '/' in s or not s.endswith(('.lean','.py','.in')):continue
        dst=work/s
        if not dst.exists():
            with dst.open('xb') as f:f.write(src.read_bytes())
        assert dst.resolve()==dst and digest(dst)==h,s
        used[s]=h
    assert 'build.py' in used and 'replay.py' in used
    return used
def run(args,work,source):
    from build import setup,cmd,env,D,sha
    import analytic,anchor,join,series,validate,subprocess
    assert D==work
    setup()
    anchor.public_manifest()
    anchor.original()
    identity=dict(prior=digest(D/'prior-upper.json'),program=source)
    sig=D/'session.json'
    if sig.exists():assert anchor.load(sig)==identity,'Select a fresh --work directory for changed inputs.'
    else:anchor.dump(sig,identity)
    if args.mode=='bind':
        print('PASS data and prior object bindings only. No new proof compiled.')
        return
    scaled={k:sha(D/f'{k}.lean') for k in ('Scaled','ScaledLink')}
    analytic.generate()
    assert scaled=={k:sha(D/f'{k}.lean') for k in scaled},'source regeneration mismatch'
    analytic.exclusive(['SlackOps','Recover','Scaled','ScaledLink','SlackSound','SharpUpper',
                        'Regeneration','Negative','Affine','InspectProof'])
    negative=subprocess.run([*cmd,'--stdin'],input=(D/'Reject.in').read_text(),text=True,
            cwd=D,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (D/'Reject.log').write_text(negative.stdout)
    assert negative.returncode!=0 and 'error: different numerical witness'in negative.stdout
    print('PASS rejected the substituted prior witness',flush=True)
    (D/'bindings').mkdir(exist_ok=True)
    sample=[0,245,820]
    ids=sample if args.mode=='smoke'else sample+[i for i in range(821)if i not in sample]
    for j,i in enumerate(ids,1):
        m=f'Margin{i:04d}'
        if (D/f'{m}.json').exists():assert (D/'bindings'/f'{m}.json').is_file(),m
        k,reused,rss,wall=series.check(i)
        print(j,'/',len(ids),m,'cached' if reused else 'checked',wall,'s',flush=True)
    if args.mode=='smoke':
        print('PASS 23 blocks and generic lemmas. A full endpoint requires --mode full.')
        return
    join.aggregate()
    analytic.exclusive(['Improved','ImprovedAudit'])
    validate.verify()
    print((D/'ImprovedAudit.log').read_text(),flush=True)
    print('PASS all 821 packets, 6567 blocks, 13448351 words and 107586808 masked rows.')
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--kit',required=True,type=absolute,help='extracted public eden-paper-kernel v1 directory')
    parser.add_argument('--work',required=True,type=absolute,help='dedicated scratch directory outside both inputs')
    parser.add_argument('--objects',type=absolute,help='optional separate root with byte-matched v1 full replay artifacts')
    parser.add_argument('--mode',choices=['bind','smoke','full'],default='full')
    args=parser.parse_args()
    base=args.objects or args.kit
    for p in (args.kit,base,S):
        assert p.is_dir()and not args.work.is_relative_to(p)and not p.is_relative_to(args.work)
    assert (base/'work/wide/proof/imports.json').is_file(),'first finish the kernel v1 verify.py full replay'
    assert (base/'eden-lower-kernel/work/audit/index.json').is_file()
    for key in ('EDEN_LEAN_BIN','EDEN_PROJECT'):
        p=absolute(os.environ[key]);assert p.is_dir()
        os.environ[key]=str(p)
    os.environ['EDEN_KIT']=str(args.kit)
    os.environ['EDEN_OBJECTS']=str(base)
    work=args.work;work.mkdir(parents=True,exist_ok=True)
    assert not any(work.iterdir())or (work/'session.json').is_file(),'choose a clean --work directory'
    with (work/'replay.lock').open('a')as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        source=unpack(work)
        sys.path.insert(0,str(work))
        t=time.monotonic();run(args,work,source)
        print('Elapsed seconds',round(time.monotonic()-t,2))
if __name__=='__main__':main()
