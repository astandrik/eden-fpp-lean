"""Compile the undirected-graph formulation in the existing pinned check environment."""
import sys,os,collections
from pathlib import Path
D=Path(__file__).resolve().parent
sys.path.insert(0,str(D.parent/'common'))
import common as c
assert __debug__
O=D/'work';O.mkdir(exist_ok=True)
old=c.O
for s in ['model','first','second','third','all','counter']:
 sub=O/s
 sub.mkdir(exist_ok=True)
 assert sub.resolve()==sub
c.O=O
model=[O/'model',*c.G]
v1=c.V1
finite=c.root('EDEN_FINITE')/'work'
paths={
 'model':model+v1,
 'first':[O/'first',*model,old/'first',*v1],
 'second':[O/'second',*model,old/'second',finite/'objects',finite/'imports'],
 'third':[O/'third',*model,old/'third',*c.v2()],
 'all':[O/'all',*model,old/'suite',old/'copies',old/'third',*c.v2()]}
checks={
 'Witness5064':('second','Witness5064','numerical_price packed_entry digits slack paid physical'),
 'WalkSteps':('model','EdenWalk','step_line_minimum closed_crossing'),
 'WalkHarris':('second','EdenWalk','pair_on_graph harris point_covers_line joint_bound exact_from_tails'),
 'WalkMean':('all','EdenWalk','precise_mean precise_steps'),
 'MeanInterval':('second','EdenSlack','finite_mean walk_mean'),
 'MeanSlack':('second','EdenSlack','log_lower exp_upper price'),
 'WalkAll':('all','EdenWalk','all lattice_results'),
 'WalkTwo':('second','EdenWalk','second five joint stronger via_five'),
 'WalkOne':('first','EdenWalk','first'),
 'WalkThree':('third','EdenWalk','third million'),
 'WalkClaims':('model','EdenWalk','converge_iff unique intervals_iff tails_iff measurable_intervals'),
 'EdenWalk':('model','EdenWalk','adjacent coordinates law_map probability time_eq point_eq line_eq pair mean absolute limit_iff minima point_integrable line_measurable line_integrable line_minima'),
}
def run(arg):
 replay=arg.startswith('replay/')
 name=arg.split('/')[-1]
 group,ns,names=checks[name]
 if 'joint' in arg.split('/')[:-1]:
  assert name in ('MeanSlack','MeanInterval')
  group='all'
 assert arg==('/'.join((['replay'] if replay else [])+
        (['joint'] if group=='all' and name in ('MeanSlack','MeanInterval') else [])+[name]))
 where=paths[group]
 c.anchor(where)
 path=D/(name+'.lean')
 refs=set(ns+'.'+s for s in names.split())
 req=c.re.findall(r'^#print axioms (\S+)',path.read_text(),c.re.M)
 assert set(req)==refs and len(req)==len(refs)
 def verify(rec):
  assert rec['lean']==c.ver
  assert rec['source']==c.sha(path)
  assert rec['object']==c.sha(O/group/(name+'.olean'))
  assert rec['log']==c.sha(O/group/(name+'.log'))
  assert rec['imports']=={k:c.sha(c.get(k,where+c.lib)) for k in c.re.findall(r'^import (\S+)',path.read_text(),c.re.M)}
  assert set(rec['reports'])==refs
  text=(O/group/(name+'.log')).read_text()
  assert not c.re.search(r'(?i)PANIC at|backtrace:|uncaught exception|fatal error',text),name
  for xs in rec['reports'].values():
   assert len(xs)==len(set(xs)) and set(xs)<={'propext','Classical.choice','Quot.sound'}
 if replay:
  verify(c.load(O/group/(name+'.json')))
  c.replay([name],where,group)
 else:
  verify(c.check(name,where,group,source=D))
if __name__=='__main__':
 for n in sys.argv[1:]:run(n)
