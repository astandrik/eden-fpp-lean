"""Assemble the clean leaves. Read-only with respect to the data and proof queues."""
from pathlib import Path
import sys,time,re,json,os,collections,subprocess as sp,threading,hashlib
sys.path.insert(0,str(Path(__file__).parent.resolve()))
import finish as f
assert __debug__
q=f.q
D=f.D
def ready(i):
    return (q.R/f'Zone{i:04d}.json').is_file()
def wait_series(groups):
    for k in groups:
        todo=range(32*k,min(821,32*k+32))
        while not all(ready(i)for i in todo):
            if (D/'PAUSE').exists():raise RuntimeError('paused')
            log=(D/'series.log').read_text()
            if 'Traceback' in log or 'FAILED' in log:raise RuntimeError('series failure')
            if time.time()-(D/'series.log').stat().st_mtime>900:raise RuntimeError('series not progressing')
            time.sleep(20)
        print(q.now(),'group',k,'from',min(todo),'to',max(todo),flush=True)
        f.leaf(k)
def final():
    assert all(ready(i) for i in range(821))
    f.build_math()
    for k in range(26):
        if not (q.R/f'Group{k:02d}.json').exists():f.leaf(k)
    group=[f'Group{k:02d}'for k in range(26)]
    f.join('AllBlocks',0,6567,group,['EdenBatch.'+m for m in group])
    for m in ('PaperBounds','PaperAudit'):
        f.attach(m,(D/(m+'.lean')).read_text())
    out=(q.S/'PaperAudit.log').read_text()
    print(out)
    for s in ['EdenBatch.AllBlocks : EdenBatch.Covered 0 6567',
        'EdenPaper.lower : 3843339737 / 10000000000 ≤ actualSourceTimeConstant (latticeEmbed (1, 0))',
        'EdenPaper.upper : actualSourceTimeConstant (latticeEmbed (1, 0)) ≤ 434953314 / 1000000000',
        'EdenPaper.interval :','EdenPaper.eden_fpp_time_constant_z2 :','EdenPaper.unique_limit :',
        'Measure.infinitePi','expMeasure 1','sInf','pathCost','Tendsto','displacement','atTop']:
        assert s in out,s
    assert out.count("depends on axioms: ")==9
    for line in out.splitlines():
        if line.startswith("'") and 'axioms' in line:
            assert set(line.split('[')[1][:-1].split(', '))=={'Classical.choice','Quot.sound','propext'}
    print(q.now(),'PASS both bounds, literal types, existence, uniqueness, standard axioms')
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='join':wait_series(range(26))
    elif mode=='close':final()
    else:raise ValueError(mode)
