"""Check body-and-type dependencies of the graph formulation in four environments."""
from pathlib import Path
from collections import Counter
import sys,subprocess as sp,hashlib,re,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from run import c,paths,checks,finite,old,D,O
assert __debug__
kit=finite.parent
inspector=kit/'checks/Inspect.lean'
assert c.sha(inspector)=='003a2dd0135b73b78695137adf3cd1f27ea2862277f6b0a19e71349a66a83df9'
plan=c.load(kit/'reference/plan.json')
sections={
 'first':['WalkOne'],
 'third':['WalkThree'],
 'margin':['MeanInterval'],
 'second':['WalkTwo','Witness5064'],
 'all':['WalkAll','WalkMean','WalkSteps']}
models=['EdenWalk','WalkClaims']
seeds={
 'first':['EdenWalk.first'],
 'third':['EdenWalk.third','EdenWalk.million'],
 'margin':['EdenSlack.walk_mean'],
 'second':['EdenWalk.second','EdenWalk.five','EdenWalk.joint','EdenWalk.stronger','EdenWalk.via_five',
   'Witness5064.slack','Witness5064.physical'],
 'all':['EdenWalk.lattice_results','EdenWalk.precise_mean','EdenWalk.minima','EdenWalk.line_minima',
   'EdenWalk.closed_crossing',
   'EdenWalk.measurable_intervals','EdenWalk.adjacent','EdenWalk.probability',
   'EdenWalk.line_integrable','EdenWalk.point_integrable']}
sharp=['EdenReviewThree.third','EdenRevision.strong','EdenRevision.sharp_lower',
       'Tight.upper','Tight.AllMargins','Quinn7463.checked']
convergence=['EdenShared.L1','EdenShared.mean_times','EdenShared.overlap','EdenWalk.converge_iff',
  'EdenWalk.limit_iff','EdenWalk.absolute','EdenWalk.law_map','EdenWalk.coordinates']
finite_core=['EdenReviewTwo.second','EdenFiniteDistance.theorem2','EdenFiniteDistance.checked',
 'EdenTails.late_harris','EdenTails.early326','EdenMoment.all_checked','EdenWalk.pair',
 'EdenWalk.intervals_iff','EdenWalk.mean','EdenT2.side_mean','EdenT2.point_mean_upper']
required={
 'first':convergence+['EdenReviewOne.first','EdenPaper.eden_fpp_time_constant_z2','EdenPaper.lower',
              'EdenPaper.upper','EdenPaper.lower_data','EdenBatch.AllBlocks'],
 'third':convergence+sharp,
 'margin':['EdenSlack.finite_mean','EdenSlack.price','EdenSlack.log_lower','EdenSlack.exp_upper',
     'EdenT2.mean_of_lower','EdenT2.side_mean','EdenT2.clipped_neg','EdenT2.point_lower',
     'EdenBatch.AllBlocks','EdenWalk.mean'],
 'second':finite_core+['EdenPaper.lower_data'],
 'all':convergence+sharp+finite_core+['EdenWalk.all','EdenSuite.all_results',
       'EdenSuite.mean_convergence','EdenCommon.inclusion','EdenReviewThree.mean',
       'EdenReviewTwo.five','EdenWalk.tails_iff','EdenFiniteDistance.tails',
       'EdenTails.laplace_peak']}
def allowed(group):
 one=set(c.load(c.K/'results/imports.json'))
 three=set(c.load(c.root('EDEN_V2')/'results/join.json')['objects'])
 two=set(plan['modules'])|set(plan['prior'])|{a['name']for a in plan['tables']}
 shared={'EdenCommon','InMean',*models}
 return shared | set(sections[group]) | {
 'first':one|{'ReviewOne'},'third':three|{'ReviewThree'},'margin':two|{'MeanSlack'},
 'second':two|{'ReviewTwo','WalkHarris'},'all':three|two|{'EdenSuite','ReviewTwo','ReviewThree','MeanSlack','MeanInterval'}}[group]
def generate(group,out):
 envkey='second'if group=='margin'else group
 dirs=paths[envkey]
 c.anchor(dirs)
 roots=sections[group]
 for k in roots:
  r=c.load(O/checks[k][0]/(k+'.json'))
  assert r['lean']==c.ver and r['object']==c.sha(c.get(k,dirs))
  assert r['source']==c.sha(D/(k+'.lean'))and r['log']==c.sha(O/checks[k][0]/(k+'.log'))
 names=out/'modules.txt'
 names.write_text('\n'.join(sorted(allowed(group)))+'\n')
 s=inspector.read_text().replace('import Lean\n','import Lean\n'+''.join('import '+m+'\n' for m in roots),1)
 s+='\n#inspectEden "modules.txt" "edges.tsv" '+' '.join(seeds[group])+'\n'
 s+=''.join('#print axioms '+x+'\n' for x in seeds[group])
 file=out/'Bind.lean'
 file.write_text(s)
 env=c.where(dirs)
 deps=sp.check_output([c.B/'lean','--deps',file.name],env=env,cwd=out,text=True)
 actual={Path(p).resolve()for p in deps.splitlines()if not Path(p).resolve().is_relative_to(c.B.parent/'lib/lean')}
 assert actual=={c.get(m,dirs)for m in roots}
 log=out/'Bind.log'
 with log.open('wb') as f:
  q=sp.run([c.B/'lean',*c.flags,file.name],cwd=out,env=env,stdout=f,stderr=sp.STDOUT)
 raw=log.read_text()
 assert not q.returncode and 'Checked local closure of 'in raw,raw[-900:]
 assert not any(x in raw.lower() for x in ('panic at','backtrace:','uncaught exception','fatal error',
         'error:','error(','sorryax','ofreducebool')),raw[-900:]
 reports=[z for z in raw.splitlines() if z.startswith("'")and 'axiom'in z]
 assert reports==["'%s' depends on axioms: [propext, Classical.choice, Quot.sound]"%x for x in seeds[group]],reports
def check(group,out,verify_only=False):
 path=out/'edges.tsv'
 modules=allowed(group);body={};owner={};kind={}
 assert (out/'modules.txt').read_text().splitlines()==sorted(modules)
 with path.open()as f:
  for line in f:
   m,k,n,*ds=line.rstrip('\n').split('\t')
   assert m in modules and n and n not in body and len(ds)==len(set(ds))
   assert k in ('nat','def','thm','ctor','rec','inductive','opaque')
   body[n]=tuple(map(sys.intern,ds));owner[n]=sys.intern(m);kind[n]=sys.intern(k)
 def reach(nodes):
  stack=list(nodes);seen=set()
  while stack:
   n=stack.pop()
   if n not in seen:
    seen.add(n);stack.extend(body[n])
  return seen
 def summarize(bag):
  canonical=hashlib.sha256()
  for n in sorted(bag):
   canonical.update(('\t'.join([owner[n],kind[n],n,*sorted(body[n])])+'\n').encode())
  return dict(nodes=len(bag),edges=sum(len(body[x])for x in bag),modules=len({owner[x]for x in bag}),
         canonical_sha256=canonical.hexdigest(),kinds=dict(Counter(kind[x] for x in bag)))
 def require(names,nodes):
  diff=set(names)-nodes
  assert not diff,sorted(diff)[:10]
 whole=reach(seeds[group])
 assert whole==body.keys()
 lines=(out/'Bind.log').read_text().splitlines()
 assert lines==['Checked local closure of '+str(len(whole))+' declarations']+[
   "'%s' depends on axioms: [propext, Classical.choice, Quot.sound]"%x for x in seeds[group]],group
 main=reach([seeds[group][0]])
 require(required[group],main)
 require(['EdenWalk.time_eq','OAI.PlanarFPP.companion_passageTime_eq',
          'OAI.CompanionFPP.passageTime','OAI.PlanarFPP.ExponentialEnvironment.companionLaw',
          'OAI.PlanarFPP.companion_walk_steps','OAI.PlanarFPP.steps_companion_walk'],main)
 if group=='first':assert 'EdenRevision.strong'not in whole
 if group=='third':require(['EdenRevision.million_mean'],reach(['EdenWalk.million']))
 if group=='all':
  require(['OAI.CompanionFPP.bounded_cost_path_lengths','OAI.CompanionFPP.geodesics_exist',
           'OAI.CompanionFPP.trail_mem_starting'],reach(['EdenWalk.line_minima']))
  assert 'EdenPaper.lower_data'not in whole
  require(['EdenWalk.step_line_minimum','EdenWalk.line_minima','OAI.PlanarFPP.companion_walk_steps'],
          reach(['EdenWalk.closed_crossing']))
  bounded=reach(['EdenWalk.precise_mean'])
  require(['EdenRevision.million_mean','EdenReviewThree.mean','EdenRevision.decimal_lower',
           'EdenPeak.lower','Quinn7463.checked','Quinn7463.same',
           'EdenSlack.walk_mean',*required['margin']],bounded)
  assert 'EdenMoment.all_checked'not in bounded
 if group=='second':
  require(['Witness5064.packed_entry','Witness5064.numerical_price','Witness5064.digits',
           'EdenMoment.total_ok','EdenMoment.prices','Bundle0633.v0'],reach(['Witness5064.slack']))
  require(['TiltSeg1266.ok5064','EdenMoment.on_row'],reach(['Witness5064.physical']))
  direct=reach(['EdenWalk.via_five'])
  require(['EdenWalk.joint_bound','EdenWalk.harris','EdenWalk.point_covers_line',
          'EdenTails.late_harris','EdenFiniteDistance.tails','EdenMoment.all_checked'],direct)
  assert 'EdenFiniteDistance.joint' not in direct
 if group in ('all','second'):
  cost=reach(['EdenFiniteDistance.checked'])
  require(['EdenMoment.set%02d'%k for k in range(52)],cost)
  require(['TiltSeg%04d.ready'%k for k in range(1642)],cost)
  require(['TiltSeg%04d.ok%d'%(k//4,k)for k in range(6567)],cost)
  for name in ['TPrice%02d.v%d'%(k//256,k%256) for k in range(6567)]:
   assert name in cost and kind[name]=='nat'
  assert cost<=main
 else:assert 'EdenMoment.all_checked'not in whole
 summary=dict(coverage=group,root=seeds[group][0],witnesses=required[group],targets=seeds[group],
              main=summarize(main),whole=summarize(whole))
 if verify_only:
  assert c.load(out/'checked.json')==summary,group
 else:c.save(out/'checked.json',summary)
 print('PASS',group,'primary',len(main),'total',len(whole),flush=True)
if __name__=='__main__':
 for key in sys.argv[1:]:
  group=key.split('/')[-1]
  assert group in sections and key in (group,'verify/'+group)
  out=O/'graph'/group
  out.mkdir(exist_ok=True,parents=True)
  assert out.resolve()==out
  if key==group:generate(group,out)
  check(group,out,key!=group)
