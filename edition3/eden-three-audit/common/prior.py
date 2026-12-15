"""Cross-check stored source and clean-build ledgers in both released packages."""
from pathlib import Path
import os,sys,re,hashlib,json,collections
sys.path.insert(0,str(Path(__file__).parent.resolve()))
from common import K,P,W,L,G,O,root,sha,load,rel,v2,get,save
assert __debug__
J=root('EDEN_V2')
def bundle(root,name,h,count):
    f=root/'SHA256SUMS';assert sha(f)==h,name
    paths=set()
    for s in f.read_text().splitlines():
        hx,n=s.split('  ',1);p=root/n
        assert p.is_relative_to(root)and p.resolve()==p and sha(p)==hx and n not in paths,n
        paths.add(n)
    assert len(paths)==count
    print('PASS',name,len(paths),'file contents',flush=True)
def first():
    bundle(K,'v1','0612c72dff3c96c6536e502b46746eecb1c75ffb67e17734573f113c11377a59',4779)
    h={}
    def match(n,p,a,b,key='object'):
        assert p.is_file()and sha(p)==a[key]==b[key],(n,p.name)
        assert n not in h,n
        h[n]=a[key]
    lo=K/'eden-lower-kernel'
    a=load(lo/'audit/index.json');b=load(L/'audit/index.json')
    assert len(a['modules'])==len(b['modules'])==357 and a['roots']==b['roots']==['LowerAudit']
    assert a['modules'].keys()==b['modules'].keys()and a['lean']==b['lean']
    numeric=0
    for n in a['modules']:
        r=lo/'audit'/(n+'.json');t=L/'audit'/r.name
        assert sha(r)==a['modules'][n]and sha(t)==b['modules'][n]
        x=load(r);y=load(t)
        assert x['key']['inputs']==y['key']['inputs']and x['reports']==y['reports']
        for record,path in ((x,r),(y,t)):assert record['log']==sha(path.with_suffix('.log'))
        if 'number'in y['key']['inputs']:numeric+=1
        else:assert x['log']==y['log']
        match('lower/'+n,L/'build'/rel(n),x,y)
    assert numeric==34
    R=K/'results'
    for ref in sorted((R/'receipts').glob('*.json')):
        n=ref.stem
        a=load(ref);b=load(P/'receipts'/ref.name)
        paths=[p/rel(n)for p in (P/'math',P/'common',P/'checked')if (p/rel(n)).is_file()]
        assert len(paths)==1,n
        match('upper/'+n,paths[0],a,b)
        if 'literal'in a:
            def compare_stamp(row):
                literal=dict(row['literal'])
                if 'logs'in literal:
                    steps=literal['logs']
                    assert len(steps)==2 and n.startswith('UTileRaw')
                    for op,line in zip(('write','check'),steps):
                        assert re.fullmatch(op+' '+n+r' pages [0-9]+ bytes [0-9]+ ms [0-9]+',line)
                    literal['logs']=[l.rsplit(' ms ',1)[0]for l in steps]
                return literal
            assert compare_stamp(a)==compare_stamp(b),n
        else:
            assert a['key']['source']==b['key']['source']==sha(paths[0].with_suffix('.lean'))
            assert a['log']==sha(R/'traces'/(n+'.log'))
            assert b['log']==sha(P/'traces'/(n+'.log'))
            assert a['reports']==b['reports']and a['log']==b['log']
    pages=[]
    for i in range(821):
        n=f'Bundle{i:04d}'
        rp=R/'bundles'/(n+'.json');tp=W/'core/sectors'/rp.name
        a=load(rp);b=load(tp)
        assert a['raw_sha256']==b['raw_sha256']and a['pages']==b['pages']
        pages.extend(v['id']for v in b['pages'])
        match('upper/'+n,tp.with_suffix('.olean'),a,b,'output')
    assert len(h)==2132 and pages==list(range(6567))
    assert h['lower/WideOps']==h['upper/WideOps']
    for f in ('counts.json','paths.tsv'):
        assert sha(R/f)==sha(K/'work/reachability'/f),f
    assert load(R/'imports.json')==load(P/'imports.json')
    nums=load(R/'validation/numerals.json')
    reread=load(K/'work/validation/numerals.json')
    for ref in (nums,reread):assert 0<ref.pop('seconds')
    assert nums==reread
    assert nums['definitions']==13374 and nums['count']==885
    for m in ('ReviewCore','ReviewPaper','ReviewSharp','RepeatedArrow','ReviewAudit'):
        x=load(R/'validation'/(m+'.json'));y=load(K/'work/validation'/(m+'.json'))
        for ref in (x,y):assert 0<ref.pop('seconds')
        assert x==y and x['object']==sha(K/'work/validation'/(m+'.olean'))
        assert x['log']==y['log']==sha(K/'work/validation'/(m+'.log'))
    print('PASS 2132 v1 object records, including two copies of WideOps',flush=True)
    return dict(comparison=len(h),unique=2131,objects=hashlib.sha256(json.dumps(h,sort_keys=True).encode()).hexdigest(),
       pages=len(pages),numeric_modules=nums['count'],numeric_literals=nums['definitions'],graph=sha(R/'paths.tsv'))

def third():
    bundle(J,'v2','95b21a498c89106ae6487a6a7ce842ea8645a2095482eaf0b4f12dee98f93bb5',441)
    r=J/'results';paths=v2();j=J/'work/joint'
    x=load(r/'join.json');y=load(j/'join.json')
    assert x==y and len(x['objects'])==2995
    for n,z in x['objects'].items():
        p=get(n,paths)
        assert z['object']==sha(p),n
        if z['origin']=='joint':
            assert z['log']==sha(p.with_suffix('.log'))==sha(r/(n+'.log'))
            assert z['source']==sha(p.with_suffix('.lean'))==sha(J/'join/src'/(n+'.lean'))
    assert load(j/'walk.json')==load(r/'walk.json')
    assert sha(j/'joined.tsv')==sha(r/'joined.tsv')
    w=J/'work'
    assert sha(w/'lower/audit/QuinnAudit.log')==sha(r/'QuinnAudit.log')
    assert sha(w/'upper/ImprovedAudit.log')==sha(r/'ImprovedAudit.log')
    print('PASS all 2995 v2 object records',flush=True)
    return dict(comparison=len(x['objects']),objects=sha(r/'join.json'),graph=sha(j/'joined.tsv'),
                joint=load(r/'walk.json')['joint'],common=len(x['common']))
if __name__=='__main__':
    phases=sys.argv[1:] or ['first','third']
    for k in phases:
        rec={'first':first,'third':third}[k]()
        save(O/('old-'+k+'.json'),rec)
        print(rec,flush=True)

