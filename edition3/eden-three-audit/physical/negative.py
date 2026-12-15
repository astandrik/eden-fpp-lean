"""Bind the L¹ claim and test semantic near misses on the same imports."""
import sys,re,subprocess as sp,json,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from run import c,O,D,paths
assert __debug__
out=O/'counter'
sources=['import WalkThree','open MeasureTheory ProbabilityTheory Filter EdenCommon',
         'open scoped Topology','set_option autoImplicit false',
         'set_option maxHeartbeats 5000000','set_option maxRecDepth 8192']
l1='Tendsto (fun n : ℕ ↦ ∫ w, |T n w / n - EdenAxis.mu| ∂P) atTop (𝓝 0)'
tend='Tendsto (fun n : ℕ ↦ T n w / (n : ℝ)) atTop (𝓝 μ)'
lim='∃! μ : ℝ, Third μ ∧ ∀ᵐ w ∂P, '+tend
million='384334085775197/1000000000 < ∫ w, T 1000000 w ∂P'
conv='Tendsto (fun n : ℕ ↦ ∫ w, T n w / n ∂P) atTop (𝓝 EdenAxis.mu)'
set1='Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 2)'
pos={'norm':(l1,'EdenShared.L1'),'mean':(conv,'EdenShared.mean_times'),
     'third':(lim,'EdenReviewThree.third'),'million':(million,'EdenReviewThree.mean')}
neg=[
 ('outside','norm','Tendsto (fun n : ℕ ↦ |(∫ w, T n w / n ∂P) - EdenAxis.mu|) atTop (𝓝 0)'),
 ('line','norm',l1.replace('T n w','L n w')),
 ('clamped','norm',l1.replace('T n w','EdenAxis.point n w')),
 ('bounded','norm',l1.replace('T n w','min (T n w) 437509')),
 ('wrong rate','norm',l1.replace('∂P','∂('+set1+')')),
 ('vertical','norm',l1.replace('T n w','reach w (0,(n : ℤ))')),
 ('normalization','norm',l1.replace('/ n -','/ (n+1 : ℝ) -')),
 ('inequality','mean','∀ᶠ n : ℕ in atTop, EdenAxis.mu ≤ ∫ w, T n w / n ∂P'),
 ('random limit','third','∀ᵐ w ∂P, ∃ μ : ℝ, Third μ ∧ '+tend),
 ('weak endpoint','million',million.replace('<','≤')),
 ('wrong precision','million',million.replace('/1000000000','/100000000')),
 ('other distance','million',million.replace('T 1000000','T 999999')),
 ('different event','million',million.replace('T 1000000','L 1000000'))]
def make():
 st=sources[:];wanted=set()
 for key,(prop,decl)in pos.items():
  n='Truth.'+key;wanted.add(n)
  st+=[f'theorem {n} : {prop} := {decl}',f'#print axioms {n}']
 bad={}
 for name,key,prop in neg:
  initial,decl=pos[key]
  assert prop!=initial and '\n' not in prop
  bad[len(st)+1]=name
  st.append(f'example : {prop} := {decl}')
 return '\n'.join(st)+'\n',wanted,bad
def validate(raw,wanted,bad,rc):
 assert rc==1
 assert not re.search(r'PANIC at|backtrace:|uncaught exception|fatal error',raw,re.I)
 got={}
 for s in raw.splitlines():
  if s.startswith("'")and'axiom'in s:
   hit=re.fullmatch(r"'(Truth\.\w+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]",s)
   assert hit and hit[1]not in got,s
   got[hit[1]]=1
 assert got.keys()==wanted,(got,wanted)
 records=re.findall(r'^BadNorm\.lean:(\d+):[0-9]+: error(?:\([^)]*\))?: (.*)$',raw,re.M)
 assert [int(x)for x,_ in records]==list(bad),records
 assert all('type mismatch'in s.lower()for _,s in records),records
 assert raw.count('error:')+raw.count('error(')==len(bad)
 assert not any(s in raw for s in ['sorryAx','ofReduceBool','unknown identifier','unknown module','invalid header'])
def run():
 path=paths['third'];c.anchor(path)
 text,wanted,bad=make()
 f=out/'BadNorm.lean';log=out/'BadNorm.log'
 f.write_text(text)
 env=c.where(path)
 lean=c.B/'lean'
 deps=sp.check_output([lean,'--deps',f.name],cwd=out,env=env,text=True)
 inputs={Path(p).resolve() for p in deps.splitlines() if not Path(p).resolve().is_relative_to(c.B.parent/'lib/lean')}
 assert inputs=={c.get('WalkThree',path)},inputs
 dep=c.load(O/'third/WalkThree.json')
 assert c.sha(c.get('WalkThree',path))==dep['object'] and c.sha(D/'WalkThree.lean')==dep['source']
 r=sp.run([lean,*c.flags,f.name],cwd=out,env=env,text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
 log.write_text(r.stdout)
 validate(r.stdout,wanted,bad,r.returncode)
 for broken in [r.stdout.replace('Type mismatch','Unknown constant',1),
                r.stdout.replace('Truth.norm','Truth.mean'),r.stdout.replace('propext','forbidden',1)]:
  assert broken!=r.stdout
  try:validate(broken,wanted,bad,r.returncode)
  except AssertionError:continue
  raise RuntimeError('Faulty transcript was accepted')
 c.save(out/'controls.json',dict(positive=sorted(wanted),negative=bad,mutated_transcripts=3,
        lean=c.ver,source=c.sha(f),log=c.sha(log),upstream=dep['object']))
 print('PASS L1 and mean controls',len(wanted),'exact matches',len(bad),'mismatches; 3 altered logs rejected')
if __name__=='__main__':run()
