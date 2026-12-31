"""Emit a Lean proof of the exact integer LP for the three reconstructed rows."""
import sys,json
from pathlib import Path as P
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
sys.path.insert(0,str(P(__file__).resolve().parent))
import derive as D
d=D.dual([D.make_row(v)for v in D.rows])
assert json.loads(json.dumps(d))==json.loads((D.root/'derived.json').read_bytes())
print('''import Std

/-! Three fixed integer tests only. The lift from the original physical matrix
to these tests is a separate exact Python computation. No claim of optimality
for other directions or a lower bound on a passage time is made. -/
namespace TrialThree
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 24000
set_option exponentiation.threshold 100000
''')
for i,p in enumerate(d['rows']):
    a,b,c,e=p['terms']
    print(f'-- {p["addresses"]}')
    print(f'def r{i} (x y z : Int) : Int :=\n  {a} +\n  ({b})*x +\n  ({c})*y +\n  ({e})*z\n')
for i,v in enumerate(d['weights']):print(f'def w{i} : Int := {v}')
n=d['integer'];x,y,z=d['point']
print(f'''def D : Int := {d['denominator']}
def N : Int := {d['numerator']}

def feasible (x y z : Int) : Prop :=
  0 ≤ r0 x y z ∧ 0 ≤ r1 x y z ∧ 0 ≤ r2 x y z

theorem dual_identity (x y z : Int) :
    w0 * r0 x y z + w1 * r1 x y z + w2 * r2 x y z + D * (x + 2*y + 4*z) = N := by
  unfold w0 w1 w2 r0 r1 r2 N D
  simp only [Int.mul_add, ← Int.mul_assoc]
  omega

theorem upper (x y z : Int) (h : feasible x y z) :
    x + 2*y + 4*z ≤ {n} := by
  obtain ⟨h0,h1,h2⟩ := h
  have a := Int.mul_nonneg (by decide +kernel : 0 ≤ w0) h0
  have b := Int.mul_nonneg (by decide +kernel : 0 ≤ w1) h1
  have c := Int.mul_nonneg (by decide +kernel : 0 ≤ w2) h2
  have le : D*(x + 2*y + 4*z) ≤ N := by
    rw [← dual_identity x y z]
    exact Int.le_add_of_nonneg_left (Int.add_nonneg (Int.add_nonneg a b) c)
  have cut : N < D*{n+1} := by decide +kernel
  apply Classical.byContradiction
  intro contra
  have ht : ({n+1}:Int) ≤ x + 2*y + 4*z := by omega
  exact (Int.not_le_of_gt cut)
    (Int.le_trans (Int.mul_le_mul_of_nonneg_left ht (by decide +kernel : 0 ≤ D)) le)

theorem attains : feasible ({x}) {y} {z} ∧
    ({x}:Int) + 2*{y} + 4*{z} = {n} := by
  unfold feasible
  decide +kernel

theorem maximum :
    (∃ x y z : Int, feasible x y z ∧ x + 2*y + 4*z = {n}) ∧
    ∀ x y z : Int, feasible x y z → x + 2*y + 4*z ≤ {n} :=
  ⟨⟨({x}),{y},{z},attains⟩,upper⟩

theorem barrier (x y z : Int) (h : feasible x y z) :
    4086485*(244709030338783178 + (x + 2*y + 4*z)) < 10^7 * 10^17 := by
  have t := upper x y z h
  omega

end TrialThree
#check TrialThree.maximum
#check TrialThree.barrier
#print axioms TrialThree.dual_identity
#print axioms TrialThree.upper
#print axioms TrialThree.attains
#print axioms TrialThree.maximum
#print axioms TrialThree.barrier''')
