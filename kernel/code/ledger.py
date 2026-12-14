from pathlib import Path
import collections,csv,hashlib,io,json,re,sys,time,datetime as dt
assert __debug__
def sha(p):
    with open(p,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def render(up,bundles,partial=False):
    base=load(up/'base.json')
    inp=up/'receipts'
    traces=up/'traces'
    nums=sorted(int(p.stem[4:])for p in inp.glob('Zone*.json'))
    out=io.StringIO()
    table=csv.writer(out,delimiter='\t',lineterminator='\n')
    table.writerow(['packet','first_block','past_block','first_word','past_word','masks','begin_utc','end_utc','seconds','cpu_seconds','peak_rss','lean_source_sha256','raw_sha256','traces_sha256','object_sha256','receipt_sha256'])
    rows=0;cells=0;blocks=[];finishes=[];starts=[]
    for i in nums:
        fn=inp/f'Zone{i:04d}.json'
        row=load(fn)
        f=bundles/f'Bundle{i:04d}.json'
        b=load(f)
        assert row['key']['incoming']==dict(baseline=sha(up/'base.json'),data=sha(f))
        assert row['log']==sha(traces/f'Zone{i:04d}.log')and row['reports']==[f'Zone{i}.ready']
        a=8*i;z=min(6567,a+8)
        assert [p['id']for p in b['pages']]==list(range(a,z))
        l=a*2048;r=min(z*2048,13448351)
        assert 0<r-l<=8*2048
        table.writerow([i,a,z,l,r,(r-l)*8,row['start'],row['end'],row['seconds'],row['cpu'],row['rss'],row['key']['source'],b['raw_sha256'],row['log'],row['object'],sha(fn)])
        rows+=r-l;cells+=(r-l)*8;blocks.extend(range(a,z))
        finishes.append(dt.datetime.fromisoformat(row['end']));starts.append(dt.datetime.fromisoformat(row['start']))
    if not partial:
        assert nums==list(range(821))and blocks==list(range(6567))
        assert rows==13448351 and cells==107586808
    active=0
    prev=None
    for start,stop in sorted(zip(starts,finishes)):
        assert start<=stop
        if prev is None or start>prev:active+=(stop-start).total_seconds()
        elif stop>prev:active+=(stop-prev).total_seconds()
        prev=max(prev,stop)if prev is not None else stop
    return out.getvalue(),dict(packets=len(nums),blocks=len(blocks),words=rows,cells=cells,
       union_of_packet_intervals_seconds=active,wall_including_all_gaps_seconds=(max(finishes)-min(starts)).total_seconds())
if __name__=='__main__':
    P=Path(sys.argv[1]).resolve();b=Path(sys.argv[2]).resolve()
    s,stats=render(P,b,partial='--partial'in sys.argv)
    print(stats)
    if '--write'in sys.argv:
        (P/'packets.tsv').write_text(s)
        (P/'timing.json').write_text(json.dumps(stats,sort_keys=True,indent=2)+'\n')
