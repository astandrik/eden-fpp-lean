"""Close the supplemental leaves. Reuse an aggregate only if the underlying
leaves still match the exact sources, receipts and object hashes on disk."""
from proof import *
from series import stamp
from analytic import exclusive

def load(path): return json.loads(path.read_text())
def receipt(m):
    p=D/f'{m}.json'
    data=load(p)
    assert data['module']==m and data['flags']==cmd[1:]
    for name,key in [('lean','sha256'),('olean','object'),('log','log')]:
        assert data[key]==sha(D/f'{m}.{name}'),(m,key)
    return sha(p)

def prior(i):
    m=f'Margin{i:04d}'
    assert load(D/'bindings'/f'{m}.json')==dict(receipt=receipt(m),inputs=stamp(i)),m
    return m

def source(n,lo,hi,modules,steps):
    assert modules and len(modules)==len(steps)
    lines=['import SlackOps',*['import '+k for k in modules],
       '', 'namespace Tight','set_option maxHeartbeats 5000000','set_option maxRecDepth 8192',
       f'theorem {n} : Complete {lo} {hi} :=','  '+comb(steps),
       'end Tight',f'#print axioms Tight.{n}','']
    return '\n'.join(lines)

def combine(n,lo,hi,imports,steps):
    code=source(n,lo,hi,imports,steps)
    path=D/(n+'.lean')
    if not path.exists():path.write_text(code)
    assert path.read_text()==code,n
    binding=D/'bindings'/f'{n}.json'
    inputs={k:receipt(k)for k in ['SlackOps',*imports]}
    if not binding.exists():
        exclusive([n])
        binding.write_text(json.dumps(dict(inputs=inputs,receipt=receipt(n)),indent=2,sort_keys=True)+'\n')
    assert load(binding)==dict(inputs=inputs,receipt=receipt(n))
    return n

def slab(j):
    assert j in range(26)
    batch=range(j*32,min(821,32*j+32))
    return combine(f'Slab{j:02d}',8*batch.start,min(6567,8*batch.stop),[prior(i)for i in batch],
                   [f'Margin{i}.ready'for i in batch])

def aggregate():
    layers=[slab(j)for j in range(26)]
    return combine('AllMargins',0,6567,layers,['Tight.'+k for k in layers])
if __name__=='__main__':
    for s in sys.argv[1:]:
        if s=='all':aggregate()
        elif s=='finish':
            aggregate()
            exclusive(['Improved','ImprovedAudit'])
        else:slab(int(s))
