"""Generate only the supplementary inequalities, with one imported zone per file."""
from build import *
C=W/'core/sectors'
def comb(names):
    if len(names)==1:return names[0]
    half=len(names)//2
    return '(Tight.merge '+comb(names[:half])+' '+comb(names[half:])+')'
def zone(i):
    assert i in range(821)
    z=f'Zone{i:04d}';b=f'Bundle{i:04d}'
    meta=C/(b+'.json'); r=json.loads(meta.read_text())
    assert sha(meta)==json.loads((A/'receipts'/(z+'.json')).read_text())['key']['incoming']['data']
    assert sha(C/(b+'.olean'))==r['output']
    p=json.loads((A/'receipts'/(z+'.json')).read_text())
    assert p['object']==sha(A/'checked'/(z+'.olean'))
    assert p['key']['source']==sha(A/'checked'/(z+'.lean'))
    assert p['key']['incoming']['baseline']==sha(A/'base.json')
    assert p['reports']==[f'Zone{i}.ready']
    assert [page['id'] for page in r['pages']]==list(range(i*8,min(6567,i*8+8)))
    text=f'''import Recover
import {z}
open Tight
set_option Elab.async false
set_option maxHeartbeats 60000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024
namespace Margin{i}
'''
    claims=[]
    for j,page in enumerate(r['pages']):
        k=page['id'];v=f'{b}.v{j}'
        text+=f'''
private theorem prior{j} : Prior {k} {v} := prior% Zone{i}.valid{j} {v}
private theorem extra{j} : test {k} {v} = true := by decide +kernel
theorem done{j} : Verified {k} := ⟨{v}, prior{j}, extra{j}⟩
'''
        claims.append(f'(Tight.single done{j})')
    text+=f'''
theorem ready : Complete {i*8} {min(i*8+8,6567)} := {comb(claims)}
end Margin{i}
#print axioms Margin{i}.ready
'''
    name=f'Margin{i:04d}'
    src=D/(name+'.lean')
    if not src.exists():src.write_text(text)
    assert src.read_text()==text
    return name
if __name__=='__main__':
    for i in map(int,sys.argv[1:]):
        if not compile(zone(i)):sys.exit(1)
