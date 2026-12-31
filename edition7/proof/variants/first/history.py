"""Check the archived clean compilation and grouped kernel records for the first pair.
No Lean process or package manager is run by this reader.
"""
from pathlib import Path as P
import datetime as dt, hashlib, json, re, sys, collections, copy
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
here=P(__file__).resolve().parent
sys.path.insert(0,str(here))
import check as c, layers
assert P(c.__file__)==here/'check.py'and P(layers.__file__)==here/'layers.py'
def text(roots):return ''.join('import '+m+'\n' for m in roots).encode()
def combine(keys,db):
    return {p:h for m in sorted(keys)for p,h in db[m].items()}
def command_for(label,roots,fresh):
    if fresh:
        return ['leanchecker','-v','--fresh','Segment'+label]
    return ['leanchecker','-v',*roots]
def bindings(plan,records,logs,profile,partial=False):
    if not partial:assert set(records)==set(plan['order'])
    assert set(logs)==set(records)
    assert profile['plan']==c.INPUT and not profile['portable'] and plan['toolchain']==profile['toolchain']
    assert profile['libraries']==plan['libraries']
    active=c.key(profile);box={};accepted={};names={}
    for k in plan['order']:
        if k not in records:
            assert partial
            continue
        item=records[k];v=plan['modules'][k]
        assert k==item['name']and v['sha']==item['source']and item['runtime']==active
        assert item['seconds']>0 and item['origin']in {'lower','core','stamps','supplement','grid','upper','final'}
        assert item['log']==hashlib.sha256(logs[k].encode()).hexdigest()
        assert not re.search(r'PANIC|unreachable code|uncaught exception|backtrace|stack overflow',logs[k],re.I)
        assert c.reports(logs[k],v['checks'])==item['claims'],k
        for n,axis in item['claims']:
            if n in names:assert axis==names[n],('inconsistent axiom lists',n)
            names[n]=axis
        assert item['imports']=={d:accepted[d]for d in v['deps']},k
        assert set(item['objects'])=={c.loc(k,e)for e in v['outputs']},k
        for h in [item['original'],*item['objects'].values()]:assert re.fullmatch('[a-f0-9]{64}',h)
        box[k]=item['objects'];accepted[k]=c.key(item)
    return box,names
def replay(plan,profile,objects,units):
    fresh,relative=layers.partition(plan)
    assert set(units)==set(fresh)|set(relative)
    targets=set();seen=set();imported=set()
    costs=collections.Counter()
    for label,r in units.items():
        mode=label in fresh
        roots=(fresh if mode else relative)[label]
        terms=layers.closure(plan,roots)
        detail=r['meta']
        assert detail==dict(key=label,targets=roots,modules=len(terms),mode='fresh'if mode else'module',
             object_set=c.key(combine(terms,objects)),runtime=c.key(profile),manifest=c.INPUT,
             source_set=c.key({m:plan['modules'][m]['sha']for m in terms})),label
        test=r['stats']
        command=command_for(label,roots,mode)
        assert test['command']==command and test['exit']==0
        assert test['seconds']>0 and test['cpu']>0 and test['rss_bytes']>0
        assert test['log']==hashlib.sha256(r['text'].encode()).hexdigest()
        layers.assert_log(r['text'],command[3:]if mode else roots,mode)
        costs['cpu']+=test['cpu'];costs['job_seconds']+=test['seconds'];costs['max_bytes']=max(costs['max_bytes'],test['rss_bytes'])
        if mode:
            assert r['import_text']==hashlib.sha256(text(roots)).hexdigest()
            assert re.fullmatch('[a-f0-9]{64}',r['root_object'])
            seen.update(terms)
        else:
            assert not(imported&set(roots))
            imported.update(roots)
        targets.update(roots)
    assert not seen&imported and len(seen)==5057 and len(imported)==1386
    for m in plan['order']:
        if m in seen:continue
        assert m in imported and set(plan['modules'][m]['deps'])<=seen,m
        seen.add(m)
    assert seen==set(plan['modules']) and plan['root'] in targets
    return {'fresh':len(fresh),'relative':len(relative),'covered':len(seen),'cpu':costs['cpu'],
            'sum_job_seconds':costs['job_seconds'],'largest_rss_bytes':costs['max_bytes']}
def serialized(x):
    return hashlib.sha256((json.dumps(x,indent=1,sort_keys=True)+'\n').encode()).hexdigest()
def duration(row):
    assert row['seconds']==row['elapsed_ns']/10**9 and row['seconds']>0
    assert row['cpu']>=0 and row['rss_bytes']>0 and type(row['exit'])is int and row['exit']==0
    start,stop=map(dt.datetime.fromisoformat,(row['start'],row['stop']))
    assert start<=stop
    return row['cpu'],row['seconds'],row['rss_bytes']
def clean(c,data,runtime,actual,modules,logs,begin,partial=False):
    assert begin['plan']==c.INPUT and begin['initial_objects']==0
    assert begin['runtime']==c.key(runtime)and runtime['plan']==c.INPUT
    order=data['order'];memo={};out={};tally=0;cpu=seconds=0;peak=0
    assert set(actual)==set(modules)==set(logs)<=set(order)
    if not partial:assert len(order)==len(actual)==6443
    for m in order:
        if m not in actual:continue
        item=actual[m];report=modules[m];target=data['modules'][m]
        assert item['source']==target['sha']==report['source']
        assert item['name']==m==report['name']
        assert report['origin']in ('lower','upper','grid','core','supplement','stamps','final')
        assert item['runtime']==begin['runtime']==report['runtime']
        assert item['flags']==target['flags'],m
        assert item['uses']=={k:c.key(actual[k])for k in target['deps']}
        assert report['imports']=={k:memo[k]for k in target['deps']}
        assert report['original']==serialized(item)
        assert item['log']==hashlib.sha256(logs[m].encode()).hexdigest()==report['log']
        assert c.reports(logs[m],target['checks'])==item['answers']==report['claims']
        assert set(item['outputs'])=={c.loc(m,suf)for suf in target['outputs']}
        assert item['outputs']==report['objects']and not(set(out)&set(item['outputs']))
        assert all(re.fullmatch('[0-9a-f]{64}',h)for h in item['outputs'].values())
        u,s,b=duration(item)
        assert (u,s,b)==(report['cpu'],report['seconds'],report['rss'])
        cpu+=u;seconds+=s;peak=max(peak,b);tally+=len(target['checks'])
        out.update(item['outputs']);memo[m]=c.key(report)
    parts={m:v['outputs']for m,v in actual.items()}
    state={'modules':len(actual),'plan':c.INPUT,'files':len(out),'objects':c.key(out),
           'runtime':c.key(runtime),'records':c.key(actual)}
    return {'binding':state,'objects':c.key(parts),'axioms':tally,'sum_job_seconds':seconds,
            'cpu':cpu,'largest_rss_bytes':peak,'module_metadata':c.key(modules)}

def history():
    data=c.load(here)
    # This one source has two bit-distinct .olean files depending on Elab.async.
    # The old clean compilation used the following flags. The default current
    # tree and both normal rebuilds use the flags in their own inputs.json.
    stored=copy.deepcopy(data)
    assert stored['modules']['X7Codes']['flags']==c.COMPILER
    stored['modules']['X7Codes']['flags']=['-j1','-DwarningAsError=true']
    old=here/'reference'
    idx=c.read(here.parent.parent/'reference/first-build.json')
    assert idx['input']==c.INPUT
    profile=c.read(old/'runtime.json')
    table=c.read(old/'modules.json')
    logs=c.read(old/'logs.json')
    assert c.key(table)==idx['records']
    compile_log=clean(c,stored,profile,c.read(old/'compiler.json'),table,logs,c.read(old/'start.json'))
    assert compile_log==idx['clean'] and compile_log['axioms']==9959
    objects,claims=bindings(data,table,logs,profile)
    assert c.key(objects)==idx['objects'] and len(claims)==9949
    assert objects['X7Codes']['X7Codes.olean']=='013364a88c8a6948d7dabd630f1250efd3720b506829a05366c4808d212a4fa9'
    records=replay(data,profile,objects,c.read(old/'kernel.json'))
    assert records==idx['replay']and records['covered']==6443
    assert (records['fresh'],records['relative'])==(137,621)
    print('Archived first pair checked. Clean compile of 6,443 sources. Grouped checks, 137 fresh and 621 import-relative.')
    directory=old/'applications'
    order=(directory/'controls-replayed.log').read_text().splitlines()
    tasks={p.stem:p for p in (here/'applications').glob('*.lean')}
    assert len(tasks)==32 and set(order)=={'replaying '+n for n in [*tasks,'Assert7']} and len(order)==33
    seen=set(data['order'])
    for line in reversed(order):
        n=line.removeprefix('replaying ')
        if n=='Assert7':continue
        t=tasks[n].read_text()
        assert set(re.findall(r'(?m)^import (\S+)',t))<=seen
        seen.add(n)
        c.reports((directory/(n+'.log')).read_text(),re.findall(r'(?m)^#print axioms (\S+)',t))
    print('32 application files and their import order checked.')
if __name__=='__main__':
    history()
