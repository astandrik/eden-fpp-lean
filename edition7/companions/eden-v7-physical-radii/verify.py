"""Rebuild the exact family-level argument. Python assists with file identity and transport.
The separate connect mode applies it to the actual ArticleRim7 proof."""
from pathlib import Path as P
import sys,os,fcntl,zipfile,subprocess as sp,hashlib,math,time,json,re,shutil,argparse
assert sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode and __debug__
here=P(__file__).resolve().parent
sys.path.insert(0,str(here))
import check as c
assert P(c.__file__)==here/'check.py'
def check_inventory():
    expected={}
    for line in (here/'SHA256SUMS').read_text().splitlines():
        sha,f=line.split('  ',1)
        assert f not in expected and re.fullmatch('[a-zA-Z0-9_./+-]+',f) and not set(f.split('/'))&{'.','..',''}
        expected[f]=sha
    assert c.inventory(here)==dict(expected,SHA256SUMS=c.digest(here/'SHA256SUMS'))
    return c.load(here)
def copy_bytes(f,b):
    if not f.exists():
        f.parent.mkdir(exist_ok=True,parents=True)
        with f.open('xb')as h:h.write(b)
    assert f.resolve()==f and f.read_bytes()==b
def save(f,record):
    if not f.exists():c.create(f,record)
    assert c.read(f)==record
def install(w,data,upper,gain,parts):
    assert c.digest(upper/'inputs.json')==parts['upper']
    assert c.digest(gain)==parts['gain']
    old=c.read(upper/'inputs.json')['modules']
    assert not w.is_relative_to(upper)
    with zipfile.ZipFile(gain)as z:
        assert not z.testzip() and len(z.namelist())==len(set(z.namelist()))
        for n in data['order']:
            name=c.loc(n,'.lean')
            if n in parts['shared']:
                assert old[n]==data['modules'][n]
                blob=(upper/'src'/name).read_bytes()
            elif n in parts['gain_modules']:blob=z.read(name)
            else:blob=(here/'src'/name).read_bytes()
            assert hashlib.sha256(blob).hexdigest()==data['modules'][n]['sha'],n
            copy_bytes(w/'src'/name,blob)
    c.check_sources(w/'src',data)
def output(w,data,portable=False):
    c.check_sources(w/'src',data)
    job=c.Build(here,w,data,portable)
    assert c.read(w/'start.json')['initial_objects']==0
    return job
def inspect(job):
    info=job.complete()
    assert info['plan']==c.INPUT and info['modules']==len(job.data['order'])
    assert c.tools(here,job.work,job.data,job.portable)[2]==job.profile
    assert c.read(job.work/'start.json')['runtime']==c.key(job.profile)
    assert not set(job.data['readers'])
    must={'BudgetLimit7':['Port7.Budget.at_trillion','Port7.Budget.at_actual','Port7.Budget.at_search','Port7.Budget.price_limit','Port7.Budget.least'],
          'PhysicalRadii7':['Port7.necessary_radii','Port7.extract','Port7.present_signs','Port7.speed_revised'],
          'FullGain7':['Box7.Full.minimum','Box7.Full.both'],
          'SevenGeometry7':['GateProof7.geometric_tests'],'PortMix7':['Port7.weighted','Port7.scaled'],
          'PortMass7':['Port7.mix_orig','Port7.mix_inc'],'PortTest7':['Port7.compression','Port7.actual_matrix'],
          'PortAffine7':['Port7.price_aff'],'PortEval7':['Port7.compact_eq']}
    must.update({
        'MoreRows7':['MoreProof7.pass'+str(i)for i in range(7,15)],
        'BorderRows7':['LastProof7.pass15','LastProof7.pass16'],
        'DualFree7':['Port7.Cap.'+t for t in ('exact_dual','free_bound','chosen_bound','search_bound')],
        'FamilyCeiling7':['Port7.Cap.'+t for t in ('unrestricted','price_floor','headroom','bound_actual','bound_search','free_valid','budget_valid')]+['Port7.Cap.measured'+str(i)for i in range(7,15)],
        'ClipSignals7':['Port7.Clip.'+t for t in ('derive','aggregate','agg_orig','agg_inc')],
        'ClipBill7':['Port7.Boundary.'+t for t in ('aff','right_truncated','exact_bill')],
        'PortCell16':['Port7.Boundary.table16','Port7.Boundary.value16'],
        'StrictFamily7':['Port7.Tight.'+t for t in ('row15','row16','active_valid','active_bound','certificate','speed','floor','limit','difference','separation')],
        'FiveOptima7':['Port7.Finite.'+t for t in ('count','needed','restricted','straight','high_ok','budgeted_ok','small_ok','hit_ok','full_ok','between','same_five')]})
    for i in range(16):must['PortCell'+str(i)]=['Port7.table'+str(i),'Port7.value'+str(i)]
    for n,goals in must.items():
        assert set(goals)<={k for k,_ in job.cache[n]['answers']},n
    return dict(articles=info,count=sum(len(v['answers'])for v in job.cache.values()),start=c.read(job.work/'start.json'),
       objects={k:v['outputs']for k,v in job.cache.items()},manifest=c.digest(here/'SHA256SUMS'))
def unit(job,dest,stem,rc=0,source=None,paths=None,relative=False):
    name=stem+'.lean';log=dest/(stem+'.log');ticket=dest/(stem+'.json')
    blob=(source or (here/'controls'/name)).read_bytes()
    assert not c.risky.search(blob.decode())
    copy_bytes(dest/name,blob)
    env=dict(job.env)
    if paths is not None:env['LEAN_PATH']=paths
    if not ticket.exists():
        assert not log.exists()
        assert not (dest/(stem+'.olean')).exists()
        args=[job.bin/'lean',*c.COMPILER]
        if not rc:args.extend(['-o',stem+'.olean'])
        result=c.run(args+[name],env,dest,log)
        result['source']=c.digest(dest/name)
        assert result['exit']==rc,(stem,log.read_text()[:514])
        if rc==0:result['object']=c.digest(dest/(stem+'.olean'))
        save(ticket,result)
    q=c.read(ticket);text=log.read_text()
    assert q['log']==c.digest(log) and q['source']==c.digest(dest/name) and q['exit']==rc
    if rc:return text
    assert not c.bad.search(text)and q['object']==c.digest(dest/(stem+'.olean'))
    if relative:
        name=stem+'-check'
        ticket=dest/(name+'.json');log=dest/(name+'.log')
        env['LEAN_PATH']=str(dest)+os.pathsep+env['LEAN_PATH']
        if not ticket.exists():
            assert not log.exists()
            result=c.run([job.bin/'leanchecker','-v',stem],env,dest,log)
            result['object']=q['object']
            assert result['exit']==0
            save(ticket,result)
        m=c.read(ticket)
        assert m['log']==c.digest(log) and m['exit']==0 and m['object']==q['object']
        assert log.read_text()=='replaying '+stem+'\n'
    return text
def pairs(ref):
    items=[x for x in re.split(r'(?m)(?=^\S)',ref)if x.strip()]
    assert len(items)==56
    r=[]
    clean=lambda s:' '.join(s.split())
    for i in range(0,len(items),2):
        term,t=items[i].split(' : ',1);prog=clean(items[i+1]);assert prog.endswith(' : Prop')
        r.append((term,clean(t),prog[:-7]))
    assert len(set(q[-1]for q in r))==28
    return r
def negatives(ref,bad):
    assert not re.search(r'(?i)\bPANIC\b|sorryAx|warning:|unknown identifier|timeout|resource limit|exception|tactic .+ failed|stack overflow',bad)
    tests=bad.split('InvalidPhysical7.lean:');assert not tests.pop(0).strip()
    assert len(tests)==bad.count('error:')==28
    for i,(orig,case)in enumerate(zip(ref,tests,strict=True),5):
        line,rest=case.split('\n',1)
        assert re.fullmatch(str(i)+r':\d+: error: Type mismatch',line)
        f,g=rest.split('\nhas type\n')
        a,b=g.split('\nbut is expected to have type\n')
        actual=tuple(' '.join(t.split())for t in (f,a,b))
        assert actual==orig,(i,actual,orig)
def controls(job):
    folder=job.work/'audit';folder.mkdir(exist_ok=True)
    text=unit(job,folder,'StatementPhysical7',relative=True)
    req=['PhysicalAudit7.speed_limit','PhysicalAudit7.constrained','PhysicalAudit7.obstruction','PhysicalAudit7.values','Port7.Tight.difference','Port7.Finite.between','PhysicalAudit7.objective_cap','Port7.Budget.price_limit','PhysicalAudit7.certified','Port7.necessary_radii','Port7.extract','GateProof7.geometric_tests']
    results=c.reports(text,req)
    assert [k for k,_ in results]==req
    reference=pairs(unit(job,folder,'ReferencePhysical7'))
    bad=unit(job,folder,'InvalidPhysical7',1,here/'controls/InvalidPhysical7.txt')
    negatives(reference,bad)
    n=0
    for i in range(len(reference)):
        for j in range(i):
            mutated=list(reference)
            mutated[i]=(*reference[i][:2],reference[j][2])
            mutated[j]=(*reference[j][:2],reference[i][2])
            try:negatives(mutated,bad)
            except AssertionError:n+=1
            else:raise ValueError('swapped diagnostics were accepted')
    assert n==378
    print('Statement, signs, 28 intentional type errors, 378 exchanges verified.',flush=True)
    return dict(answers=results,typed=c.key(reference),negative=28,swaps=n,inventory=c.key(c.inventory(folder)))
def verify_fresh(job,new):
    w=job.work
    t=w/'replay.json'
    if not t.exists():
        assert not (w/'PAUSE').exists()
        job.replay(c.key(new))
    receipt=c.read(t)
    assert receipt['command']==['leanchecker','-v','--fresh','FiveOptima7'] and receipt['stats']['exit']==0
    assert receipt['binding']==dict(**new['articles'],audit=c.key(new))
    tmp=w/'attempts'/receipt['attempt']
    assert receipt['started']==c.digest(tmp/'start.json') and receipt['stats']==c.read(tmp/'result.json')
    assert (tmp/'output.log').read_bytes()==b'replaying FiveOptima7 with --fresh\n'
    assert receipt['stats']['log']==c.digest(tmp/'output.log')
    assert inspect(job)==new and check_inventory()==job.data
    return receipt
def connect(job,joint,parts):
    w=job.work
    assert joint.is_dir()and c.digest(joint/'inputs.json')==parts['joint']
    plan=c.read(joint/'inputs.json')
    assert set(job.data['modules'])&set(plan['modules'])==set(parts['shared'])
    import current_image
    assert P(current_image.__file__)==here/'current_image.py'
    assert c.digest(here/'current_image.py')=="ea1ac2e815d9329d99758bc9559f8e27c1be33f8b5a88e0acb3502acfe5ec499"
    _,import_profile,objects=current_image.validate(c,joint)
    joined=joint/'obj'
    first={k:h for q in objects.values()for k,h in q.items()}
    authority=c.digest(joint/'replay.json')
    assert import_profile['toolchain']==job.profile['toolchain'] and import_profile['plan']==parts['joint']
    assert job.profile['libraries'].items()<=import_profile['libraries'].items()
    add=w/'connected'; add.mkdir(exist_ok=True)
    binding=dict(joint=c.key(first),authority=authority,physical=c.digest(w/'replay.json'),runtime=c.key(job.profile),
        source=c.digest(here/'controls/ApplyPhysical7.lean'),article=first['ArticleRim7.olean'])
    if not (add/'binding.json').exists():assert not any(add.iterdir())
    save(add/'binding.json',binding)
    for n in parts['shared']:
        assert plan['modules'][n]==job.data['modules'][n]
        assert all(first[name]==d for name,d in job.cache[n]['outputs'].items()),n
    # Expose each module once. The shared objects have just been compared.
    new=add/'other';new.mkdir(exist_ok=True)
    unique={f:h for n,r in job.cache.items()if n not in parts['shared']for f,h in r['outputs'].items()}
    for f,h in unique.items():
        assert c.digest(w/'obj'/f)==h
        copy_bytes(new/f,(w/'obj'/f).read_bytes())
    assert c.inventory(new)==unique
    split=job.env['LEAN_PATH'].split(os.pathsep)
    assert P(split[0])==w/'obj'
    path=os.pathsep.join([str(new),str(joined),*split[1:]])
    output=unit(job,add,'ApplyPhysical7',paths=path,relative=True)
    names=['PhysicalResult7.interval_and_limit','PhysicalResult7.least_radius','PhysicalResult7.price_comparison','PhysicalResult7.actual_signs','PhysicalResult7.complete','EdenArticle7.joint_rim']
    ans=c.reports(output,names)
    assert [n for n,a in ans]==names
    assert c.inventory(joined)==first and c.inventory(new)==unique
    note=dict(joint=parts['joint'],authority=authority,binding=c.digest(add/'binding.json'),files=c.key(first),added=c.key(unique),shared=len(parts['shared']),
        answers=ans,article=c.digest(joined/'ArticleRim7.olean'),receipt=c.digest(add/'ApplyPhysical7-check.json'))
    save(w/'connected.json',note)
    print('Application checked against imports. Verify the full-graph evidence separately.',flush=True)
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('work',type=P)
    ap.add_argument('stage',choices=['build','both','check','connect'])
    ap.add_argument('--upper',type=P)
    ap.add_argument('--gain',type=P)
    ap.add_argument('--joint',type=P)
    ap.add_argument('--portable',action='store_true')
    args=ap.parse_args()
    w=args.work.resolve();assert not w.is_relative_to(here)
    data=check_inventory()
    parts=c.read(here/'parts.json')
    assert set(parts['shared']).isdisjoint(parts['gain_modules'])
    assert len(parts['shared'])==58 and len(parts['gain_modules'])==9
    w.mkdir(parents=True,exist_ok=True)
    with (w/'active.lock').open('a')as h:
        fcntl.flock(h,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if args.stage in ['build','both']:
            assert args.gain and args.upper
            install(w,data,args.upper.resolve(),args.gain.resolve(),parts)
        job=output(w,data,args.portable)
        for i,n in enumerate(data['order']):
            if (w/'accepted'/(n+'.json')).exists():
                job.validate(n);continue
            assert args.stage in ['build','both']
            if (w/'PAUSE').exists():raise SystemExit(75)
            print(c.now(),'BEGIN',i+1,len(data['order']),n,flush=True)
            job.build_one(n)
        # Reread the exact integer rows and cross-check the link to the source literals.
        sp.run([sys.executable,'-IB','-S',here/'dual/audit75.py',w/'src'],check=True)
        bound=inspect(job);save(w/'built.json',bound)
        status=controls(job);save(w/'tested.json',status)
        if args.stage!='build':
            if args.stage in ['check','connect']:assert (w/'replay.json').exists()
            replay=verify_fresh(job,bound)
            if args.stage=='connect':
                assert args.joint is not None
                connect(job,args.joint.resolve(),parts)
            assert inspect(job)==bound and check_inventory()==data
            print('Accepted',bound['articles']['modules'],'modules,',bound['count'],'axiom reports.',flush=True)
if __name__=='__main__':main()
