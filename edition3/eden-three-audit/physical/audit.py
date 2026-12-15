"""Additional literal/axiom gate. The import runner checks the selected roots separately."""
from pathlib import Path
import hashlib,sys,re,json,collections
sys.path.insert(0,str(Path(__file__).resolve().parent))
from run import c,D,O,old,paths,checks,finite
assert __debug__
all_three=['propext','Classical.choice','Quot.sound']
core={
 'EdenCommon':'EdenCommon.only_limit EdenCommon.speeds EdenCommon.inclusion EdenCommon.one_law EdenCommon.opposite',
 'InMean':'EdenShared.rep EdenShared.mean_times EdenShared.L1',
 'ReviewOne':'EdenReviewOne.first EdenReviewOne.original_bounds EdenReviewOne.target EdenPaper.lower_data EdenBatch.AllBlocks EdenPaper.unique_limit EdenPaper.eden_fpp_time_constant_z2',
 'ReviewThree':'EdenReviewThree.third EdenReviewThree.exact_bounds EdenReviewThree.mean EdenRevision.sharp_lower Tight.upper Tight.AllMargins Quinn7463.checked Quinn7463.same EdenRevision.strong',
 'ReviewTwo':'EdenReviewTwo.second EdenReviewTwo.five EdenFiniteDistance.stronger EdenFiniteDistance.joint EdenFiniteDistance.previous EdenT2Review.minimum EdenTails.late_harris EdenT2.actual_bridge',
 'EdenSuite':'EdenSuite.all_results EdenSuite.mean_convergence',
 'RepeatedTilt':'RepeatedTilt.wrong_duplication RepeatedTilt.impossible_estimate'}
finals={'Witness5064','WalkTwo','WalkAll','ReviewTwo','EdenSuite'}
anchors={
 'TheoremTwo':'EdenFiniteDistance.checked EdenFiniteDistance.tails EdenFiniteDistance.theorem2 EdenFiniteDistance.joint EdenFiniteDistance.previous',
 'TheoremTwoAudit':'EdenFiniteDistance.early EdenT2.mean EdenFiniteDistance.checked EdenFiniteDistance.tails EdenFiniteDistance.theorem2 EdenFiniteDistance.joint EdenFiniteDistance.previous EdenT2Literal.same_intervals EdenT2Literal.same_five EdenT2Review.original_environment EdenT2Review.minimum EdenFiniteDistance.events EdenFiniteDistance.point_integrable EdenFiniteDistance.line_integrable',
 'TheoremTwoMargins':'EdenFiniteDistance.stronger EdenFiniteDistance.comparison EdenFiniteDistance.earlier_level',
 'TiltAudit':'EdenMoment.all_checked EdenMoment.rows EdenMoment.rangeU EdenMoment.leader EdenMoment.flat EdenMoment.seedMean EdenMoment.seedMeanLe'}
def expected(n):
 if n in core:return core[n].split()
 if n in anchors:return anchors[n].split()
 _,ns,names=checks[n]
 return [ns+'.'+v for v in names.split()]
def attest(n,s,log):
 targets=expected(n)
 assert len(targets)==len(set(targets))>0
 queries=re.findall(r'^#print axioms (\S+)\s*$',s,re.M)
 assert sorted(queries)==sorted(targets),(n,queries,targets)
 assert not re.search(r'\b(sorry|sorryAx|admit|native_decide|ofReduceBool|run_tac)\b|^\s*(axiom|unsafe|partial)\b',s,re.M)
 assert not any(z in log for z in ('PANIC at','backtrace:','uncaught exception','fatal error','error:','error(','sorryAx','ofReduceBool','declaration uses'))
 answers={}
 for line in log.splitlines():
  if 'axiom' not in line or not line.startswith("'"):continue
  m=re.fullmatch(r"'([^']+)' depends on axioms: \[([^\]]+)\]",line)
  assert m and m[1]not in answers,(n,line)
  name=m[1];xs=m[2].split(', ')
  light={'Witness5064.numerical_price','EdenCommon.opposite','EdenMoment.seedMean','EdenMoment.seedMeanLe'}
  assert xs==(['propext']if name in light else all_three),(n,name,xs)
  answers[name]=xs
 assert sorted(answers)==sorted(targets),(n,answers,targets)
 return answers
def reject(n,s,l):
 try:attest(n,s,l)
 except AssertionError:return
 raise ValueError('Bad input accepted for '+n)
def anti(n,s,l):
 a=expected(n)[0]
 query='#print axioms '+a
 clean='\n'.join(k for k in l.splitlines()if not k.startswith("'"+a+"' "))
 reject(n,s.replace(query,''),clean)
 reject(n,s,clean)
 reject(n,s,l+'\n'+"'"+a+"' depends on axioms: [propext]")
 reject(n,s,l.replace('propext','Auxiliary.privateHyp'))
 reject(n,s,'PANIC at Lean.Compiler\n'+l)
 reject(n,s.replace(query,query+'Extra'),l.replace("'"+a+"'","'"+a+"Extra'"))
 return 6
def check(full):
 result={};errors=0
 def record(n,g,inp,src,folder,reentry):
  nonlocal errors
  assert src.resolve()==src and folder.resolve()==folder
  p=folder/(n+'.olean');log=folder/(n+'.log')
  data=c.load(folder/(n+'.json'))
  assert (data['source'],data['object'],data['log'])==(c.sha(src),c.sha(p),c.sha(log)),n
  assert data['lean']==c.ver and data['module']==n
  s=src.read_text();l=log.read_text()
  actual=attest(n,s,l)
  assert actual==data['reports']
  errors+=anti(n,s,l)
  names=[k for k in re.findall(r'^import (\S+)',s,re.M)if k.split('.')[0]not in ('Lean','Std','Init')]
  assert len(names)==len(set(names))
  deps={k:c.sha(c.get(k,inp+c.lib)) for k in names}
  assert deps==data['imports'],(n,deps,data['imports'])
  assert c.sha(c.get(n,inp))==c.sha(p)
  if reentry:
   r=reentry/(n+'.reentry')
   assert r.read_text().splitlines()==['replaying '+n],r
  result[g+'/'+n]=dict(module=n,object=data['object'],source=data['source'],log=data['log'],
     checks=actual,imports=deps,replay=c.sha(r)if reentry else None)
 for n,(g,_,_)in checks.items():
  if n in finals and not full:continue
  record(n,'physical/'+g,paths[g],D/(n+'.lean'),O/g,O/g)
 for g,n,scope in [('shared','EdenCommon','first'),('shared','InMean','first'),('first','ReviewOne','first'),
       ('third','ReviewThree','third'),('extra','RepeatedTilt','extra'),('second','ReviewTwo','second'),
       ('suite','ReviewTwo','all'),('suite','EdenSuite','all')]:
  if n in finals and not full:continue
  inp=paths[scope] if scope!='extra' else [old/'extra',*c.G,finite/'objects',*c.V1]
  rr=old/'first' if g=='shared'else old/g
  record(n,'common/'+g,inp,c.D/(n+'.lean'),old/g,rr if g!='extra'else None)
 if full:
  for n in anchors:
   src=finite.parent/'source'/(n+'.lean')
   log=finite/'reports'/(n+'.log')
   r=c.load(finite/'receipts'/(n+'.json'))
   assert r['key']['source']==c.sha(src)and r['object']==c.sha(finite/'objects'/(n+'.olean'))
   assert r['log']==c.sha(log)
   reports=attest(n,src.read_text(),log.read_text())
   assert reports==r['reports']
   errors+=anti(n,src.read_text(),log.read_text())
   result['v3/'+n]=dict(module=n,checks=reports,source=c.sha(src),object=r['object'],log=r['log'])
 for n in ('MeanSlack','MeanInterval'):
  record(n,'physical/all',paths['all'],D/(n+'.lean'),O/'all',O/'all')
  fst=result['physical/second/'+n];alt=result['physical/all/'+n]
  assert (fst['source'],fst['checks'],fst['log'])==(alt['source'],alt['checks'],alt['log'])
  if n=='MeanSlack':assert fst['imports']==alt['imports']and fst['object']==alt['object']
  else:assert fst['imports']['MeanClosed']!=alt['imports']['MeanClosed']
 assert len(result)==(26 if full else 16),len(result)
 sys.path.insert(0,str(D))
 import edges
 sections=['first','third','margin']+(['second','all']if full else [])
 for x in sections:
  if not (O/'graph'/x/'checked.json').is_file():raise SystemExit('Missing verified graph: '+x)
 for x in sections:edges.check(x,O/'graph'/x,True)
 from negative import make,validate
 code,good,bad=make()
 src=O/'counter/BadNorm.lean'
 assert code==src.read_text()
 ctr=c.load(O/'counter/controls.json')
 assert ctr['source']==c.sha(src)and ctr['log']==c.sha(src.with_suffix('.log'))
 assert ctr['upstream']==result['physical/third/WalkThree']['object']
 validate(src.with_suffix('.log').read_text(),good,bad,1)
 assert len(bad)==13 and len(good)==4 and ctr['mutated_transcripts']==3
 info=dict(full=full,lean=c.ver,environment=result,mutations=errors,controls=ctr,
   reports=sum(len(r['checks'])for r in result.values()))
 c.save(O/('final.json' if full else 'initial.json'),info)
 print('PASS physical audit',len(result),'records',info['reports'],'answers',errors,'altered answers rejected')
if __name__=='__main__':
 assert sys.argv[1:]in (['initial'],['final'])
 check(sys.argv[1]=='final')
