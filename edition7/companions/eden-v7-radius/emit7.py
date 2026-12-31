"""Create checked integer literals for the seven-contact problem and a refutation tree.
All rational optimization and branching may be done by untrusted code."""
from pathlib import Path as P
import hashlib,math,json,sys
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
here=P(__file__).resolve().parent
def load(name):return json.loads((here/name).read_bytes())
def row(a,b):
    assert len(a)==12 and type(b)is int and all(type(x)is int for x in a)
    return '⟨'+', '.join(map(str,[b]+a))+'⟩'
def change(a):
    assert len(a)==12 and all(type(x)is int for x in a)
    return '⟨'+', '.join(map(str,a))+'⟩'
def rendered(D,a):
    assert type(D)is int and D>0 and all(type(x)is int and x>=0 for x in a)
    return '⟨'+str(D)+', '+str(a)+'⟩'
def L(items):return '[\n  '+',\n  '.join(items)+']'
def tree(t):
    high=t['hi'];low=t['lo']
    assert len(t['children'])==max(0,high-low+1)
    kids=L([tree(w)for w in t['children']]) if t['children']else '[]'
    value=row(t['q'],0)
    return '(.step '+value+' ('+str(low)+') ('+str(high)+')\n    '+rendered(10**18,t['ml'])+'\n    '+rendered(10**18,t['mh'])+'\n    '+kids+')'
def prepare():
    cfg=load('seven.json');guard=load('bracket.json')
    code=load('splita.json');dual=load('limit.json')
    found=load('found-3.json');good=load('int-box.json')
    assert cfg['base']==244709030338783178 and cfg['weights']==[1,2,3,4,5,6,7,8,1,2,3,4]
    assert guard['target']==53384759182 and code['factor']==10**18 and len(cfg['rows'])==7
    assert guard['R']==1008067821832 and found['radius']==guard['R']+1 and guard['width']==96
    assert good['gain']==53359999572 and good['radius']==10**12 and found['gain']==guard['target']
    assert len(dual['mul'])==12
    # The box list in Lean starts with the nonnegative row R+y_i, then R-y_i.
    shrink=guard['anchor']
    assert [x['v']for x in shrink]==[k for j in range(1,13)for k in (j,-j)]
    shrink=[rendered(shrink[i^1]['D'],shrink[i^1]['a'])for i in range(24)]
    rough=guard['coarse']
    coerced=[]
    for i,(v,_) in enumerate(guard['input']):
        m=[0]*13
        exact=max(map(abs,v))<=10
        m[i]=1 if exact else guard['unit']
        denom=1 if exact else max(map(abs,v))
        coerced.append(rendered(denom,m))
    coerced.append(rendered(dual['dualDen'],dual['mul']+[0]))
    header="""import Branch7

/-! Literal constraints. Only arithmetic on these rows is asserted here.
The separate contact reader connects each row to its two legal profiles. -/
namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000

"""
    raw=header
    for i,r in enumerate(cfg['rows']):
        raw+='-- d, central masks, and the two (slide, index) pairs: '+str(r['addr'])+'\n'
        raw+=f"def contact{i} : Row :=\n  "+row(r['r'],r['a'])+'\n'
    raw+="""
def seven : List Row := [contact0,contact1,contact2,contact3,contact4,contact5,contact6]
def price : Row := ⟨0,1,2,3,4,5,6,7,8,1,2,3,4⟩
def gain (x : Change) := evaluate price x
def direction3 : Row := ⟨0,0,0,1,0,0,0,0,0,0,0,0,0⟩
def direction9 : Row := ⟨0,0,0,0,0,0,0,0,0,1,0,0,0⟩
def direction10 : Row := ⟨0,0,0,0,0,0,0,0,0,0,1,0,0⟩
def direction11 : Row := ⟨0,0,0,0,0,0,0,0,0,0,0,1,0⟩
def direction12 : Row := ⟨0,0,0,0,0,0,0,0,0,0,0,0,1⟩
def outer (R : Int) := seven ++
  [geRow direction3 (-R), leRow direction9 R, leRow direction10 R,
   leRow direction11 R, leRow direction12 R]
def large : List Row := outer 1008067821832 ++ [geRow price 53384759182]

"""
    raw+='def dividing : Cert := '+rendered(dual['dualDen'],dual['mul'])+'\n'
    raw+='def center : Change := '+change(guard['center'])+'\n'
    raw+='def common : Change := '+change(good['x'])+'\n'
    raw+='def hit : Change := '+change(found['x'])+'\n'
    raw+='def narrow : List Cert := '+L(shrink)+'\n'
    raw+='def roundOut : List Cert := '+L(coerced)+'\n'
    raw+='def reduced : List Row := '+L([row([-t for t in v],b)for v,b in rough])+'\n'
    raw+="""
theorem dual_receipt :
    verifies 1000000000000 (outer 1000000000000) (leRow price 53359999572) dividing = true :=
  by decide +kernel
theorem center_receipt :
    layer (2*1008067821832) (translate large center) (boxRows 96) narrow = true :=
  by decide +kernel
theorem simplify_receipt :
    layer 96 (translate large center) reduced roundOut = true :=
  by decide +kernel

#print axioms dual_receipt
#print axioms center_receipt
#print axioms simplify_receipt
end Box7
"""
    body="""import Seven7

namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000

def proofTree : Tree :=
  """+tree(code['tree'])+"""

theorem branch_receipt : accept 96 15 reduced proofTree = true :=
  by decide +kernel
#print axioms branch_receipt
end Box7
"""
    return {'Seven7.lean':raw,'Partition7.lean':body}
if __name__=='__main__':
    for name,text in prepare().items():
        p=here/name
        if p.exists():assert text==p.read_text()
        else:
            with p.open('x')as out:out.write(text)
        print(name,p.stat().st_size,hashlib.sha256(p.read_bytes()).hexdigest())

