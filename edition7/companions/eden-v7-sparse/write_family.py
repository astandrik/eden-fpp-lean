"""Convert independently checked dual solutions into a finite Lean proof.
Only the rows needed for the cover appear in the theorem."""
from pathlib import Path as Path
import json,sys,math,itertools
from fractions import Fraction as Q
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
data=json.loads((here/'cover.json').read_bytes())
rows=data['rows'];select=data['selected'];wanted=53384759182
scalar=json.loads((here/'scalar.json').read_bytes())
assert scalar['variables']==list(range(1,9)) and not scalar['bound_active']
cols=range(1,13)
cost=[1,2,3,4,5,6,7,8,1,2,3,4]
picked=sorted({int(i)for s in select for i in s['dual']})
assert len(picked)==16 and len(rows)==55 and len(select)==67
assert all(any(set(key)<=set(s['variables'])for s in select)for key in itertools.combinations(cols,4))
def nums(prefix):return ' '.join(prefix+str(i)for i in cols)
def put(*a):print(*a)
def record(fields):return '⟨'+', '.join(fields)+'⟩'
put('''import Std

/-! A barrier for any four of twelve coordinates, not just a chosen basis.
The finite linear forms are literal. The contact reconstruction lives outside Lean. -/
namespace CurrentFamily
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
set_option synthInstance.maxSize 8192
set_option synthInstance.maxHeartbeats 2000000
set_option exponentiation.threshold 160000

structure Row where
  base : Int''')
for i in cols:put(f'  a{i} : Int')
put('structure Change where')
for i in cols:put(f'  x{i} : Int')
put('\ndef evaluate (r : Row) (x : Change) : Int :=\n  r.base +\n  '+' + '.join(f'r.a{i}*x.x{i}'for i in cols))
fields=['base',*(f'a{i}'for i in cols)]
put('def plus (r s : Row) : Row :=\n  '+record([f'r.{q} + s.{q}' for q in fields]))
put('def mul (n : Int) (r : Row) : Row :=\n  '+record([f'n*r.{q}'for q in fields]))
put('def price : Row := '+record(['0',*map(str,cost)]))
put('def gain (x : Change) : Int := evaluate price x')
put('def cancel (r : Row) (d : Int) := plus r (mul d price)')
put('''
theorem distribute (r s : Row) (x : Change) :
    evaluate (plus r s) x = evaluate r x + evaluate s x := by
  simp only [evaluate,plus,Int.add_mul]
  omega

theorem distribute_mul (n : Int) (r : Row) (x : Change) :
    evaluate (mul n r) x = n * evaluate r x := by
  simp only [evaluate,mul,Int.mul_add,Int.mul_assoc]

theorem add_ok {r s : Row} {x : Change} (a : 0 ≤ evaluate r x)
    (b : 0 ≤ evaluate s x) : 0 ≤ evaluate (plus r s) x := by
  rw [distribute]
  exact Int.add_nonneg a b

theorem mul_ok (n : Int) {r : Row} {x : Change} (a : 0 ≤ n)
    (b : 0 ≤ evaluate r x) : 0 ≤ evaluate (mul n r) x := by
  rw [distribute_mul]
  exact Int.mul_nonneg a b

theorem vanishes {a b : Int} (h : a = 0 ∨ b = 0) : a*b=0 := by
  rcases h with h|h
  · rw [h,Int.zero_mul]
  · rw [h,Int.mul_zero]

theorem barrier (r : Row) (d n : Int) (x : Change)
    (a : 0 ≤ evaluate r x) (hd : 0 ≤ d)
    (cut : (cancel r d).base < d*n)''')
for i in cols:put(f'    (h{i} : (cancel r d).a{i} = 0 ∨ x.x{i} = 0)')
put('''    : gain x < n := by
  have eq : evaluate (cancel r d) x = (cancel r d).base := by
    unfold evaluate
    rw ['''+', '.join('vanishes h'+str(i)for i in cols)+''']
    omega
  have step : evaluate (cancel r d) x = evaluate r x + d*gain x := by
    rw [cancel,distribute,distribute_mul]
    rfl
  apply Classical.byContradiction
  intro bad
  have ht := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt bad) hd
  omega

def occupied (x : Int) : Bool := decide (x ≠ 0)
def flag (b : Bool) : Nat := if b then 1 else 0
theorem zero {x : Int} (h : occupied x = false) : x = 0 := by
  simp [occupied] at h
  exact h
''')
if '--small'in sys.argv:select=select[:1]
else:select=select+[scalar]
for i in picked:
    r=rows[i];put('-- Contact',i,tuple(r['addr']))
    put(f'def r{i} : Row :=\n  '+record(['\n  ('+str(z)+')'for z in [r['a'],*r['r']]]))
put('def tests (x : Change) : Prop :=\n  '+' ∧\n  '.join(f'0 ≤ evaluate r{i} x'for i in picked))
pieces=[]
for k,s in enumerate(select):
    selected=s['variables'];skip=[i for i in cols if i not in selected]
    weights={int(i):Q(q)for i,q in s['dual'].items()}
    d=math.lcm(*(q.denominator for q in weights.values()))
    w={i:int(d*y)for i,y in weights.items()}
    assert min(w.values())>0 and all(sum(t*rows[i]['r'][m-1]for i,t in w.items())==-d*cost[m-1]for m in selected)
    n=sum(t*rows[i]['a']for i,t in w.items())
    assert Q(n,d)==Q(s['value'])and n//d==s['floor']<wanted
    upper=s['floor']+1
    put(f'\nnamespace Family{k}\ndef den : Int := {d}')
    es=[];ps=[]
    for j,(i,c)in enumerate(w.items()):
        put(f'def c{j} : Int := {c}')
        proj='h'+'.2'*picked.index(i)+('.1'if i!=picked[-1]else'')
        es.append(f'(mul c{j} r{i})')
        ps.append(f'(mul_ok c{j} (by decide +kernel) {proj})')
    def tree(op,q):
        if len(q)==1:return q[0]
        return f'({op} '+tree(op,q[:len(q)//2])+'\n    '+tree(op,q[len(q)//2:])+')'
    put('def total : Row := '+tree('plus',es))
    put('theorem cap (x : Change) (h : tests x)\n    '+' '.join(f'(z{i} : x.x{i} = 0)'for i in skip)+f' :\n    gain x < {upper} := by')
    put('  have nonneg : 0 ≤ evaluate total x :=\n    '+tree('add_ok',ps))
    put(f'  exact barrier total den {upper} x nonneg (by decide +kernel) (by decide +kernel)')
    for i in cols:put('    '+(f'(Or.inr z{i})'if i in skip else '(Or.inl (by decide +kernel))'))
    put(f'end Family{k}')
    pieces.append((k,skip,upper))
    if selected==list(range(1,9)):eight=k,skip,upper
if '--small'in sys.argv:
    put('end CurrentFamily\n#print axioms CurrentFamily.Family0.cap');sys.exit()
put('\ndef count ('+nums('b')+' : Bool) : Nat :=\n  '+' + '.join(f'flag b{i}'for i in cols))
put('def used (x : Change) : Nat := count\n  '+' '.join(f'(occupied x.x{i})'for i in cols))
put('theorem cover : ∀ '+nums('b')+' : Bool, count '+nums('b')+' ≤ 4 →')
put('    '+' ∨\n    '.join('('+' ∧ '.join(f'b{i} = false'for i in skip)+')'for k,skip,upper in pieces)+' := by\n  decide +kernel')
k,skip,upper=eight
put(f'\ntheorem scalar (x : Change) (h : tests x)\n    '+' '.join(f'(z{i} : x.x{i} = 0)'for i in skip)+f' :\n    gain x < {upper} :=\n  Family{k}.cap x h '+' '.join('z'+str(i)for i in skip))
top=max(z for _,_,z in pieces)
put(f'\ntheorem sparse (x : Change) (h : tests x) (hs : used x ≤ 4) : gain x < {top} := by')
put('  have ok := cover '+' '.join(f'(occupied x.x{i})'for i in cols)+' hs')
put('  rcases ok with\n    '+' |\n    '.join('⟨'+','.join('z'+str(i)for i in skip)+'⟩'for k,skip,upper in pieces))
for k,skip,upper in pieces:
    args=' '.join(f'(zero z{i})'for i in skip)
    put(f'  · exact Int.lt_of_lt_of_le (Family{k}.cap x h {args}) (by decide +kernel)')
put('''
theorem obstruction (x : Change) (h : tests x) (hs : used x ≤ 4) :
    4086485 * (244709030338783178 + gain x) < 10^7 * 10^17 := by
  have v := sparse x h hs
  omega

end CurrentFamily
#check CurrentFamily.scalar
#check CurrentFamily.sparse
#check CurrentFamily.obstruction
#print axioms CurrentFamily.cover
#print axioms CurrentFamily.scalar
#print axioms CurrentFamily.sparse
#print axioms CurrentFamily.obstruction''')
