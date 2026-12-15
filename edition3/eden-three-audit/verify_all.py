"""Rebuild and compare the three Eden statements. No downloads or dependency changes."""
from pathlib import Path
import sys,os,hashlib,json,subprocess as sp,fcntl,re,time
if not __debug__ or sys.version_info[:2]!=(3,12):raise SystemExit('Use Python 3.12 with assertions enabled.')
D=Path(__file__).resolve().parent;C=D/'common';P=D/'physical'
W=D/'work';CW=C/'work';PW=P/'work'
def sha(p):
 with p.open('rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(p):return json.loads(p.read_bytes())
def write(p,data):
 with p.open('w')as f:json.dump(data,f,sort_keys=True,indent=2);f.write('\n')
CONTRACT='d16a1b82b2e3390cfc1ca110235c2027079421b05a2891e5629e6c996dac5c13'
RELEASE_INDEX='f7ef937dd05103fd034bec829d01af50744958750de98dd9b40ea60db869fc98'
FLAGS=['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
def clean(s):
 assert not re.search('PANIC at|backtrace:|uncaught exception|fatal error|sorryAx|ofReduceBool',s,re.I)
def reports(text,want):
 clean(text)
 assert not re.search(r'\berror(?:\([^)]*\))?:',text)
 names={}
 for s in text.splitlines():
  if s.startswith("'")and'axiom'in s:
   m=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",s)
   assert m and m[1]not in names
   xs=m[2].split(', ')if m[2]else []
   assert len(set(xs))==len(xs)and set(xs)<={'propext','Classical.choice','Quot.sound'}
   names[m[1]]=xs
 assert sorted(names)==sorted(want)
 return names
def bundle_index(entries):
 body=json.dumps({n:sha(D/n)for n in entries if n!='verify_all.py'},sort_keys=True,separators=(',',':'))
 return hashlib.sha256(body.encode()).hexdigest()
def audit_book(r):
 contract=D/'proof_contract.json'
 assert sha(contract)==CONTRACT
 names=read(contract)
 assert set(names)==set(r['environment'])and len(names)==26
 assert r['reports']==sum(len(x['names'])for x in names.values())==129
 light={'EdenCommon.opposite','EdenMoment.seedMean','EdenMoment.seedMeanLe','Witness5064.numerical_price'}
 for key,s in names.items():
  a=r['environment'][key];src=D/s['path'];m=key.rsplit('/',1)[-1]
  assert a['module']==m and a['source']==s['sha']==sha(src),key
  assert re.fullmatch('[a-f0-9]{64}',a['object']),key
  assert sorted(a['checks'])==sorted(re.findall(r'^#print axioms (\S+)',src.read_text(),re.M))==s['names'],key
  log=D/'reference/logs'/(key.replace('/','_')+'.log')
  assert a['log']==sha(log) and reports(log.read_text(),s['names'])==a['checks'],key
  for n,xs in a['checks'].items():
   assert xs==(['propext']if n in light else ['propext','Classical.choice','Quot.sound']),(key,n,xs)
def inventory(folder,expected):
 assert folder.is_dir() and folder.resolve()==folder
 names=set()
 for p in folder.rglob('*'):
  if p.is_symlink():assert p.is_file() and not p.is_dir(),p.name
  if p.is_file():names.add(p.relative_to(folder).as_posix())
 assert names==set(expected),(folder.name,sorted(names^set(expected))[:5])
def typed_receipt(f,n,s,maps,ver):
 base=f/'work'
 rec=base/'receipts'/(n+'.json')
 src=f/'source'/(n+'.lean');log=base/'reports'/(n+'.log');obj=base/'objects'/(n+'.olean')
 assert all(x.resolve()==x for x in (rec,src,log,obj))
 r=read(rec)
 assert sha(src)==s['source'] and r['object']==maps[n]==sha(obj),n
 assert r['key']==dict(inputs={a:maps[a]for a in s['deps']},flags=FLAGS,source=s['source'],lean=ver),n
 assert sha(log)==r['log'] and r['reports']==reports(log.read_text(),s['checks']),n
 assert sorted(re.findall(r'^#print axioms (\S+)',src.read_text(),re.M))==sorted(s['checks']),n
def check_diagnostics(*folders):
 for folder in folders:
  for p in folder.rglob('*'):
   if p.is_file() and p.suffix in ('.err','.log','.reentry') and not p.is_symlink():
    assert not re.search(rb'(?im)^\s*(?:panic at\b|backtrace:|uncaught exception\b|fatal error[: ]|terminate called\b|signal [0-9]+:)',p.read_bytes()),p.name
def pin():
 sums=D/'SHA256SUMS'
 actual={p.relative_to(D).as_posix()for p in D.rglob('*') if p.is_file() and
    p!=sums and not any(p.is_relative_to(d)for d in [W,CW,PW])}
 expected=set()
 for s in sums.read_text().splitlines():
  h,n=s.split('  ',1);p=D/n
  assert n not in expected and n in actual and p.resolve()==p and sha(p)==h,n
  expected.add(n)
 assert actual==expected,sorted(expected^actual)[:5]
 r=read(D/'reference/evidence.json')
 audit_book(r)
 assert RELEASE_INDEX==bundle_index(actual)
 assert r['full'] and len(r['environment'])==26 and r['mutations']==156
 assert r['controls']['positive']==['Truth.mean','Truth.million','Truth.norm','Truth.third']
 assert len(r['controls']['negative'])==13
 names={k for m in r['environment'].values()for k in m['checks']}
 for n in ('EdenReviewOne.first','EdenReviewTwo.second','EdenReviewThree.third',
           'EdenSuite.mean_convergence','EdenSuite.all_results','EdenWalk.lattice_results',
           'Witness5064.slack','Witness5064.physical','EdenWalk.precise_mean','EdenWalk.via_five','EdenWalk.closed_crossing'):
  assert n in names,n
 assert all(set(x)<={'propext','Classical.choice','Quot.sound'} for u in r['environment'].values()for x in u['checks'].values())
 for label in ('first','third','margin','second','all'):
  t=read(D/'reference'/(label+'.json'))
  assert t['coverage']==label and t['main']['nodes']>0
  assert t['main']['nodes']<=t['whole']['nodes']and len(t['witnesses'])>0
 workdirs=(W,CW,PW)
 assert all(not d.is_symlink()for d in workdirs)
 print('PASS source manifest, named declarations and supplied reports',len(expected),'files',flush=True)
 return r
def root(n):
 k=Path(os.environ[n])
 assert k.is_absolute()and k.is_dir()
 return k.resolve()
def inputs():
 kit=root('EDEN_KIT');old=root('EDEN_V2');finite=root('EDEN_FINITE')
 root('EDEN_PROJECT');root('EDEN_LEAN_BIN')
 xs=[kit,old,finite,D]
 assert not any(x.is_relative_to(y) for i,x in enumerate(xs)for j,y in enumerate(xs) if i!=j)
 base=read(D/'reference/packages.json')
 for key,folder in [('v1',kit),('v2',old),('finite',finite)]:
  assert sha(folder/'SHA256SUMS')==base[key],key
 assert sha(finite/'reference/plan.json')=='7fb0d97d5be5b937d371e84833e4be5ef7c42d3aa6972df9e97e94ef7de32b9d'
 assert (finite/'work/result.json').is_file(),'Run the separate finite certificate fully first.'
 # Imports and all local object bytes are rechecked below, independently of timing fields.
 rec=read(finite/'work/result.json');ref=read(finite/'reference/result.json')
 for key in ('inputs','modules','numeral_modules','checks','anchors','files','graph','prices','lean'):
  assert rec[key]==ref[key],key
 assert rec['modules']==1792 and rec['checks']==1943
 assert rec['graph']['complete'] and rec['graph']['rows']==107586808
 return finite
def binding(f):
 j=read(f/'reference/plan.json')
 base=f/'work'
 result=read(base/'result.json')
 files=result['files']
 maps={n:d['object']for n,d in j['prior'].items()}
 tables={x['name']:x for x in j['tables']}
 assert len(maps)==2128 and len(tables)==26 and len(files)==1792 and files.keys()==j['modules'].keys()
 assert not(set(tables)&set(files))and not set(maps)&(set(tables)|set(files))
 maps.update({n:m['object']for n,m in tables.items()});maps.update(files)
 assert len(maps)==3946
 aux=read(f/'reference/aux.json')
 assert len(aux)==16
 rel=lambda n:Path(*n.split('.')).with_suffix('.olean').as_posix()
 inventory(base/'objects',[rel(n)for n in [*tables,*files]])
 inventory(base/'imports',[rel(n)for n in j['prior']]+list(aux))
 inventory(base/'receipts',[n+'.json'for n in [*tables,*files]])
 st=read(base/'session.json')
 ver=sp.check_output([root('EDEN_LEAN_BIN')/'lean','--version'],text=True).strip()
 assert ver==st['lean']==result['lean'] and 'version 4.33.1,' in ver
 assert st['flags']==FLAGS and st['compiler']==sha(root('EDEN_LEAN_BIN')/'lean')
 assert st['plan']==sha(f/'reference/plan.json') and st['prices']==result['prices']==sha(base/'inputs/prices.bin')
 k=root('EDEN_KIT')
 assert st['base']==sha(k/'SHA256SUMS') and st['pins']==sha(k/'eden-lower-kernel/source/lake-manifest.json')
 prior=k/'work/wide/proof';lo=k/'eden-lower-kernel/work/build'
 dirs=[prior/'math',prior/'checked',prior/'common',k/'work/wide/core/sectors',lo]
 for n,h in [(n,maps[n])for n in j['prior']]:
  p=base/'imports'/rel(n)
  hit=[d/rel(n)for d in dirs if (d/rel(n)).is_file()]
  assert len(hit)==1 or (n=='WideOps' and len(hit)==2 and sha(hit[1])==h)
  assert p.is_symlink()and p.resolve()==hit[0] and sha(p)==h,n
 for n,h in aux.items():
  p=base/'imports'/n
  assert p.is_symlink()and p.resolve()==lo/n and sha(p)==h,n
 for n,s in tables.items():
  p=base/'objects'/rel(n)
  assert p.resolve()==p and sha(p)==s['object']
  row=read(base/'receipts'/(n+'.json'))
  assert row['spec']==s and len(row['log'])==2,n
  for a,b in zip(('write','check'),row['log']):
   assert re.fullmatch(a+' '+n+' pages '+str(s['pages'])+' bytes [0-9]+ ms [0-9]+',b),n
 for n,s in j['modules'].items():typed_receipt(f,n,s,maps,ver)
 check_diagnostics(base/'reports')
 print('PASS finite object inventory, bindings, flags and axiom transcripts',len(maps),flush=True)
def command(folder,*args):
 print('Checking',folder.name,*args,flush=True)
 q=sp.run([sys.executable,'-IB','-u',*args],cwd=folder)
 if q.returncode:raise SystemExit(q.returncode)
def execute(mode):
 ref=pin()
 if mode=='audit':
  print('PASS archived records only. This command does not run Lean.');return
 if mode not in ('fresh','full'):raise SystemExit('Use audit, fresh or full.')
 finite=inputs()
 if mode=='fresh'and any(d.exists() and any(d.iterdir()) for d in (CW,PW,W)):
  raise SystemExit('fresh requires an unused extraction, use full only for a verified restart')
 W.mkdir(exist_ok=True)
 lock=W/'suite.lock';assert not lock.is_symlink()
 with lock.open('a')as guard:
  fcntl.flock(guard,fcntl.LOCK_EX|fcntl.LOCK_NB)
  if mode=='fresh'and (any(f!=lock for f in W.iterdir()) or CW.exists() or PW.exists()):
   raise SystemExit('fresh requires an unused extraction')
  started=time.monotonic()
  command(finite,'verify.py','audit')
  binding(finite)
  check_diagnostics(root('EDEN_KIT')/'work/wide/proof/traces',
     root('EDEN_KIT')/'eden-lower-kernel/work/audit',root('EDEN_V2')/'work')
  command(C,'prior.py','first','third')
  command(C,'common.py','first','third','second')
  command(C,'negative.py','one','three','repeat')
  command(C,'suite.py','full')
  command(P,'run.py','EdenWalk','WalkClaims','WalkSteps','WalkOne','WalkThree',
          'MeanSlack','MeanInterval','WalkHarris','joint/MeanSlack','joint/MeanInterval',
          'WalkMean','Witness5064','WalkTwo','WalkAll')
  command(P,'negative.py')
  command(P,'run.py','replay/EdenWalk','replay/WalkSteps','replay/WalkClaims','replay/WalkOne',
          'replay/WalkThree','replay/MeanSlack','replay/MeanInterval','replay/WalkHarris',
          'replay/joint/MeanSlack','replay/joint/MeanInterval','replay/WalkMean',
          'replay/Witness5064','replay/WalkTwo','replay/WalkAll')
  command(P,'edges.py','first','third','margin','second','all')
  command(P,'audit.py','final')
  check_diagnostics(CW,PW,finite/'work/reports')
  assert read(PW/'final.json')==ref
  for label in ('first','third','margin','second','all'):
   assert read(PW/'graph'/label/'checked.json')==read(D/'reference'/(label+'.json')),label
  assert pin()==ref
  write(W/'result.json',dict(mode=mode,elapsed_seconds=round(time.monotonic()-started,3),
      audit=sha(PW/'final.json'),source=sha(D/'SHA256SUMS')))
  print('PASS all three Eden statements, the common deterministic limit, mean and joint event.',flush=True)
if __name__=='__main__':
 if len(sys.argv)!=2:raise SystemExit('Use audit, fresh or full.')
 execute(sys.argv[1])
