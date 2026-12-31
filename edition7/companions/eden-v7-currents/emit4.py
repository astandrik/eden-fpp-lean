"""Emit the exact worst-case ceiling over nine four-coordinate choices.
The finite tests are specified literally. Python links them to contacts."""
from pathlib import Path
from fractions import Fraction as Q
import sys,json,math
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
root=Path(__file__).resolve().parent
r=json.loads((root/'extended.json').read_bytes());best=json.loads((root/'best4.json').read_bytes())
entries=r['cases'];allmax=best['ceiling'];assert len(entries)==23
opt={next(j for j in q['variables']if j not in (1,2,4)):q for q in r['lp'][2:11]}
choose=[3,5,6,7,8,9,10,11,12]
assert sorted(opt)==choose and max(v['floor']for v in opt.values())==allmax
wts=[1,2,3,4,5,6,7,8,1,2,3,4]
print('''import Std

/-! Restricted extremum for the 23 displayed integer inequalities only.
Choose any one additional coordinate beyond 1, 2 and 4. The first
eight indices are scalar current shifts and the last four are rim shifts.
This is a relaxation. Passing all these tests need not suffice for a
physical growth comparison. Reconstruction from the input is in Python. -/
namespace TrialFour
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 150000

def allowed (j : Nat) : Prop :=
  '''+' ∨ '.join(f'j = {j}'for j in choose))
def cases(a):
    return 'match j with\n'+''.join(f'    | {j} => ({a[j-1]})\n'for j in choose)+'    | _ => 0'
print('def bonus (j : Nat) : Int := '+cases(wts))
print("def gain (j : Nat) (x y z t : Int) : Int := x + 2*y + 4*z + bonus j*t")
for i,p in enumerate(entries):
    a=p['a'];b=p['r']
    print(f'\n-- gap, masks, left slide and code, right slide and code: {p["addr"]}')
    print(f'def row{i} (j : Nat) (x y z t : Int) : Int :=\n  {a} +\n  ({b[0]})*x +\n  ({b[1]})*y +\n  ({b[3]})*z +\n  ({cases(b)} : Int)*t')
print('\ndef feasible (j : Nat) (x y z t : Int) : Prop :=\n  '+' ∧\n  '.join(f'0 ≤ row{i} j x y z t'for i in range(len(entries))))
for j in choose:
    v=opt[j];q=v['dual']
    keys=[int(i)for i in q];assert len(keys)==4
    dual=[Q(t) for t in q.values()]
    den=math.lcm(*(w.denominator for w in dual))
    w=[int(den*z)for z in dual];assert min(w)>0
    qrows=[entries[i]for i in keys]
    for i in (1,2,4,j):assert sum(-a*r['r'][i-1]for a,r in zip(w,qrows,strict=True))==wts[i-1]*den
    num=sum(a*r['a'] for a,r in zip(w,qrows,strict=True))
    n=v['floor'];assert num//den==n
    print(f'\nnamespace Cut{j}')
    print(f'def D : Int := {den}\ndef N : Int := {num}')
    for a,val in enumerate(w):print(f'def c{a} : Int := {val}')
    comb=' + '.join(f'c{a}*row{i} {j} x y z t'for a,i in enumerate(keys))
    print('''theorem identity (x y z t : Int) :''')
    print(f'    {comb} + D*gain {j} x y z t = N := by')
    print('  simp only [c0,c1,c2,c3,N,D,gain,bonus,'+','.join('row'+str(i)for i in keys)+']')
    print('  simp only [Int.mul_add, ← Int.mul_assoc]\n  omega')
    print(f'theorem bound (x y z t : Int) (h : feasible {j} x y z t) :\n    gain {j} x y z t ≤ {n} := by')
    for a,i in enumerate(keys):
        proj='h'+'.2'*i+('.1'if i<len(entries)-1 else '')
        print(f'  have z{a} := Int.mul_nonneg (by decide +kernel : 0 ≤ c{a}) {proj}')
    print(f'''  have hp : D*gain {j} x y z t ≤ N := by
    rw [← identity x y z t]
    exact Int.le_add_of_nonneg_left
      (Int.add_nonneg (Int.add_nonneg (Int.add_nonneg z0 z1) z2) z3)
  have cut : N < D*{n+1} := by decide +kernel
  apply Classical.byContradiction
  intro bad
  have ht : ({n+1}:Int) ≤ gain {j} x y z t := by omega
  exact (Int.not_le_of_gt cut)
    (Int.le_trans (Int.mul_le_mul_of_nonneg_left ht (by decide +kernel : 0 ≤ D)) hp)
end Cut{j}''')
print(f'''theorem limit (j : Nat) (x y z t : Int) (a : allowed j) (h : feasible j x y z t) :
    gain j x y z t ≤ {allmax} := by
  rcases a with '''+' | '.join(['rfl']*len(choose)))
for j in choose:
    print(f'  · exact Int.le_trans (Cut{j}.bound _ _ _ _ h) (by decide +kernel)')
p=' '.join('('+str(a)+')'for a in best['point'])
print(f'''
theorem maximum :
    (∃ j x y z t, allowed j ∧ feasible j x y z t ∧ gain j x y z t = {allmax}) ∧
    (∀ j x y z t, allowed j → feasible j x y z t → gain j x y z t ≤ {allmax}) := by
  refine ⟨⟨8,{','.join('('+str(z)+')'for z in best['point'])},?_⟩,limit⟩
  unfold allowed feasible
  decide +kernel

theorem barrier (j : Nat) (x y z t : Int) (a : allowed j) (h : feasible j x y z t) :
    4086485*(244709030338783178 + gain j x y z t) < 10^7 * 10^17 := by
  have b := limit j x y z t a h
  omega

end TrialFour
#check TrialFour.maximum
#check TrialFour.barrier
#print axioms TrialFour.limit
#print axioms TrialFour.maximum
#print axioms TrialFour.barrier''')
