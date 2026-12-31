"""Rebuild the eighteen exact tests and their simultaneous application."""
from pathlib import Path as P
import sys,json,hashlib,re
assert sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode and __debug__
here=P(__file__).resolve().parent
sys.path.insert(0,str(here))
from check import data_check
def create(q):
    data=data_check(q)
    assert (len(data),q['unused'])==(18,23)
    s="""import MarkRead7

noncomputable section
namespace Scheduled7
open IndependentAxis MeasureTheory V7Front
open V7Anytime (lowerRate upperRate over)
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000

"""
    for i,v in enumerate(data):
        assert all(re.fullmatch('[0-9]+(/[0-9]+)?',str(n))for n in v.values())
        s+=f"""theorem test{i} : validRow {v['n']} ({v['a']}) ({v['b']}) := by
  apply verify (k:={v['k']}) (p:={v['p']})
    (t:={v['t']}) (r:={v['r']})
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

"""
    marks=q['marks']
    s+='def schedule : Finset ℕ := {\\n  '.replace('\\n','\n')+',\n  '.join(
        ', '.join(map(str,marks[i:i+6]))for i in range(0,len(marks),6))+'}\n\n'
    s+='''theorem frequency : schedule.card = 18 := by decide +kernel
theorem positive : ∀ n ∈ schedule, 0<n := by decide +kernel

def table (w : IndependentAxis.Field) : Prop :=
  '''
    terms=[];claims=[]
    for i,v in enumerate(q['distances']):
        terms.append(f"onTime {v['n']} {v['a']} {v['b']} w")
        claims.append(f"observed h (sub (by decide +kernel)) test{i}")
    for i,r in enumerate(q['fronts']):
        t,a,b=r['time'],r['minimum'],r['maximum']
        terms.append(f"atTime {t} {a} {b} w")
        claims.append(f"""located (p:={a}) (q:={b}) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test{6+2*i} test{7+2*i}
     (by norm_num) (by norm_num) (by norm_num)""")
    s+=' ∧\n  '.join(terms)
    s+='''

theorem table_ok {s : Finset ℕ} {w : IndependentAxis.Field} (sub : schedule ⊆ s)
    (h : w ∈ marks lowerRate upperRate s) (grid : Grid w) : table w :=
  ⟨'''+',\n   '.join(claims)+'⟩\n\n'
    s+=''.join(f'#print axioms test{i}\n'for i in range(18))
    s+='#print axioms frequency\n#print axioms positive\n#print axioms table_ok\nend Scheduled7\n'
    return s
if __name__=='__main__':
    raw=(here/'witnesses.json').read_bytes()
    assert hashlib.sha256(raw).hexdigest()=='b22c44474543dd3528cac619a00a152d39679439b3f85eb3235380ecfbe95a89'
    print(create(json.loads(raw)),end='')

