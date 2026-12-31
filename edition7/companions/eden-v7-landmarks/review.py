"""Check the independent statement and trace after a clean landmark replay.
Optionally check the last applications against the verified main proof objects."""
from pathlib import Path as P
import sys,os,json,re,hashlib,argparse,fcntl,shutil
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
here=P(__file__).resolve().parent
pins='2ba16cb30dc354baee210e0cda2e03c6030f2d19e5995ea3175f5f03be34f0ee'
driver='4c02ef1db1c6174dc2bc2fe0ca84673e3eea24c030652ead933244e5aa42b864'
traditional='2c2d33dcdda865ea803f4e766ae66a6f72c9577a996e150ca19e437f69ca01cd'
roots=['Scheduled7.'+n for n in ('forty_one','without_inputs','twenty_three','readings','table_ok','first_both','one_probability')]
def digest(f):
    assert f.resolve()==f and f.is_file()
    with f.open('rb')as stream:return hashlib.file_digest(stream,'sha256').hexdigest()
def write(c,path,rec):
    if not path.exists():c.create(path,rec)
    assert rec==c.read(path)
def install(source,f):
    if not f.exists():
        with f.open('xb')as target:target.write(source.read_bytes())
    assert digest(source)==digest(f)
def load(folder,work,portable):
    assert digest(folder/'inputs.json')==pins and digest(folder/'check.py')==driver
    sys.path.insert(0,str(folder))
    import check as c
    assert P(c.__file__)==folder/'check.py' and c.ROOT=='Landmark7' and c.INPUT==pins
    plan=c.load(folder);assert (work/'replay.json').exists()
    c.check_sources(work/'src',plan)
    b=c.Build(folder,work,plan,portable)
    before=b.complete();r=c.read(work/'replay.json')
    assert r['command']==['leanchecker','-v','--fresh','Landmark7'] and r['stats']['exit']==0
    assert r['binding']==dict(**before,audit=dict(root=c.ROOT,source=pins,kernel=True))
    fresh=b.tmp/r['attempt']
    assert r['started']==c.digest(fresh/'start.json') and c.read(fresh/'result.json')==r['stats']
    assert c.read(fresh/'start.json')['binding']==r['binding']
    assert c.digest(fresh/'output.log')==r['stats']['log']
    assert (fresh/'output.log').read_bytes()==b'replaying Landmark7 with --fresh\n'
    return c,b,r
def read_graph(f,owned):
    ranks={n:i for i,n in enumerate(owned)};trace={};identities={}
    for line in f.read_text().splitlines():
        m,t,n,*links=line.split('\t')
        assert m in ranks and n not in trace and t in {'thm','def','nat','inductive','ctor','rec','opaque'}
        assert all(s and s[0]in 'BVTS'for s in links)
        trace[n]=links;identities[n]=m
    assert all(ranks[identities[d[1:]]]<=ranks[identities[k]]for k,v in trace.items()for d in v)
    def visit(seed,tags='BV'):
        left=list(seed);out=set()
        while left:
            name=left.pop()
            if name in out:continue
            out.add(name)
            left.extend(d[1:]for d in trace[name]if d[0]in tags)
        return out
    assert visit(roots,'BVTS')==set(trace)
    use=visit([roots[0]])
    application=visit([roots[3]])
    independent=visit([roots[1]])
    for v in (use,independent,application):
        assert {'Scheduled7.first_both','Scheduled7.first_threshold','Scheduled7.cylinder',
          'Scheduled7.exit_charge','Scheduled7.scheduled','Scheduled7.finite_charge',
          'V7Front.grid','V7Front.invert','V7Front.line_attained','V7Front.strictly','EdenDistance.straight_mean',
          'IndependentAxis.cost','IndependentAxis.graph','IndependentAxis.law','IndependentAxis.line','IndependentAxis.passage'}<=v
    assert not any(n.startswith(('X7','W7','U7','Q7'))for n in owned)
    assert not {'V7Anytime.lowerRate','V7Anytime.upperRate','Scheduled7.table_ok'}&independent
    assert not any(n.startswith('Scheduled7.test')for n in independent)
    assert {'Scheduled7.test'+str(i)for i in range(18)}|{'Scheduled7.table_ok','Scheduled7.located',
       'Scheduled7.verify','Scheduled7.twenty_three','V7Anytime.lowerRate','V7Anytime.upperRate'}<=application
    changed=0
    for important in ['Scheduled7.test0','Scheduled7.test10','Scheduled7.test17','Scheduled7.cylinder','Scheduled7.first_both']:
        saved={n:d for n,d in trace.items()if any(q[1:]==important and q[0]in'BV'for q in d)}
        assert saved
        try:
            for n,edges in saved.items():trace[n]=['T'+q[1:]if q[1:]==important else q for q in edges]
            assert important not in visit([roots[3]])and important in visit([roots[3]],'BVTS')
            changed+=1
        finally:trace.update(saved)
    return dict(declarations=len(trace),modules=len(set(identities.values())),edges=sum(map(len,trace.values())),
        standalone=len(independent),applied=len(application),generic=len(use),body_controls=changed,roots=roots)
def perform(c,b,where,name,main=None):
    source=here/'checks'/(name+'.lean')
    install(source,where/source.name)
    folders=[str(where/'extra'),b.env['LEAN_PATH']]
    if main is not None:folders.insert(1,str(main/'obj'))
    env=dict(b.env,LEAN_PATH=os.pathsep.join(folders),TMPDIR=str(where/'tmp'))
    log=where/(name+'.log');rec=where/(name+'.json')
    trace=name=='TraceMarks';negative=name=='WrongMarks'
    args=[b.bin/'lean',*c.COMPILER]
    if not trace and not negative:args+=['-o','extra/'+name+'.olean']
    args+=[name+'.lean']
    if not rec.exists():
        print(c.now(),'checking',name,flush=True)
        assert not log.exists()
        stamp=c.run(args,env,where,log)
        assert stamp['exit']==int(negative),(name,log.read_text()[:511])
        if trace:stamp['data']=digest(where/'proof.tsv')
        if not negative and not trace:stamp['object']=digest(where/'extra'/(name+'.olean'))
        stamp['source']=digest(source)
        c.create(rec,stamp)
    stamp=c.read(rec)
    assert stamp['source']==digest(source)and stamp['log']==digest(log)and stamp['exit']==int(negative)
    raw=log.read_text()
    if trace:assert stamp['data']==digest(where/'proof.tsv')
    if negative:
        assert re.findall(r'(?m)^WrongMarks\.lean:(\d+):\d+: error: Type mismatch$',raw)==[
          '8','10','16','19','21','22','23','24','27','29','32']
        assert raw.count('error:')==11 and not re.search(r'(?i)panic|warning|sorry|stack overflow|timeout|heartbeats',raw)
    else:
        answers=c.reports(raw,re.findall(r'(?m)^#print axioms (\S+)',source.read_text()))
        expected={'StatementMarks':3,'TraceMarks':7,'UseMarks':5,'AllRates7':1}
        assert len(answers)==expected[name]
        if trace:assert [n for n,a in answers]==roots
        else:
            assert stamp['object']==digest(where/'extra'/(name+'.olean'))
            out=where/(name+'-checker.log');ticket=where/(name+'-checker.json')
            if not ticket.exists():
                checked=c.run([b.bin/'leanchecker','-v',name],env,where/'extra',out)
                assert checked['exit']==0
                c.create(ticket,checked)
            result=c.read(ticket)
            assert result['exit']==0 and result['log']==digest(out)
            assert out.read_text()=='replaying '+name+'\n'
    print(c.now(),'accepted',name,stamp['seconds'],flush=True)
    return raw
def agreement(c,b,main,source=None):
    if source is None:source=main/'src'
    required=c.read(here/'checks/shared.json')
    assert required['main']==traditional and len(required['shared'])==103
    for n,h in required['shared'].items():
        assert digest(source/c.loc(n,'.lean'))==h==b.data['modules'][n]['sha']
        for f,z in b.cache[n]['outputs'].items():assert digest(main/'obj'/f)==z,n
    for n in ['ArticleV7','UpperV7','LowerV7','Bundle7']:
        assert digest(source/c.loc(n,'.lean'))==required['roots'][n] and (main/'obj'/c.loc(n,'.olean')).exists()
    inv=c.inventory(main/'obj')
    assert len(inv)==required['files']==6459 and c.key(sorted(inv))==required['paths']
    result=c.key(inv)
    if not b.portable:assert result==required['identity']
    return dict(main=traditional,shared=c.key(required['shared']),objects=result)
def review(cfg):
    c,b,r=load(cfg.source,cfg.work,cfg.portable);prefix=cfg.output
    prefix.mkdir(exist_ok=True,parents=True);(prefix/'extra').mkdir(exist_ok=True);(prefix/'tmp').mkdir(exist_ok=True)
    stamp=dict(binding=r['binding'],sources={f:digest(here/'checks'/f)for f in
          ('StatementMarks.lean','TraceMarks.lean','WrongMarks.lean','AllRates7.lean','UseMarks.lean','shared.json','owned.txt')})
    write(c,prefix/'start.json',stamp)
    install(here/'checks/owned.txt',prefix/'owned.txt')
    labels=(prefix/'owned.txt').read_text().splitlines()
    assert labels==b.data['order']
    perform(c,b,prefix,'StatementMarks')
    perform(c,b,prefix,'AllRates7')
    perform(c,b,prefix,'WrongMarks')
    trace=perform(c,b,prefix,'TraceMarks')
    result=read_graph(prefix/'proof.tsv',labels)
    assert trace.splitlines()[0]=='Checked local closure of '+str(result['declarations'])+' declarations'
    write(c,prefix/'graph.json',result)
    if cfg.main:
        model=agreement(c,b,cfg.main,cfg.main_src)
        write(c,prefix/'main.json',model)
        perform(c,b,prefix,'UseMarks',cfg.main)
        assert model==agreement(c,b,cfg.main,cfg.main_src)
    assert b.complete()=={k:v for k,v in r['binding'].items()if k!='audit'}
    print('Verified',result,flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser(description=__doc__)
    for f in ['source','work','output']:a.add_argument(f,type=lambda s:P(s).resolve())
    a.add_argument('--main',type=lambda s:P(s).resolve())
    a.add_argument('--main-src',type=lambda s:P(s).resolve())
    a.add_argument('--portable',action='store_true')
    cfg=a.parse_args()
    cfg.output.mkdir(parents=True,exist_ok=True)
    with (cfg.output/'review.lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);review(cfg)

