"""Rebuild the 171 auxiliary lower matrices from the fresh zero-bond projections."""
import sys
from array import array
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import root,load,sha,spare
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
base=root/'data/classes'
cfg=load((base/'plan.json').read_bytes())
target=root/'tmp/class'
target.mkdir(exist_ok=True)
def get(k):
    stem='%02d-%02d-%02d'%tuple(k)
    b=(root/'tmp/grid'/(stem+('.no'if k[0]<=2 else'.bin'))).read_bytes()
    assert sha(b)==load((root/'data/survey'/(stem+'.json')).read_bytes())['adjusted']
    return array('q',b)
count=0
for key in cfg['cover']:
    info=load((base/(key+'.json')).read_bytes())
    e=info['d'];sets=set(info['recipe']['cols'])
    limit=159+3*e
    out=array('q',[0])*(limit*159)
    assert max(k[0] for k in info['zone'])==e
    for serial,k in enumerate(info['zone']):
        C=get(k);delta=3*(e-k[0])
        assert len(C)==(limit-delta)*159
        for i in range(limit):
            a=max(0,i-delta)*159
            for j in sets:
                if serial==0 or C[a+j]<out[i*159+j]:out[i*159+j]=C[a+j]
    assert sha(out.tobytes())==info['matrix']
    spare(target/(key+'.bin'),out.tobytes())
    count+=1
assert count==171
print('PASS',count,'shared lower matrices reconstructed.')
