"""Audit the local dependency graph of the new upper theorem, including
the exact numerical witness for every price and membership check."""
from anchor import *
from join import receipt,prior,aggregate
from analytic import exclusive
from collections import Counter

def declarations(path,partial=False):
    own={};kind={};edges={}
    with path.open()as f:
        for line in f:
            m,k,x,*ds=line.rstrip('\n').split('\t')
            assert m and x and x not in edges and k in ('thm','def','inductive','ctor','rec','opaque','nat')
            own[x]=m;kind[x]=k;edges[x]=set(ds)
            assert len(edges[x])==len(ds)
    assert set().union(*edges.values())<=edges.keys()
    def must(nodes,needed):
        missing=set(needed)-nodes
        assert not missing,sorted(missing)[:10]
    def typed(m,k,x):
        assert x in connected and kind[x]==k and own[x]==m,(x,m,k)
    def summary(s):
        return dict(count=len(s),modules=len({own[x]for x in s}),edges=sum(len(edges[x])for x in s),
                    kinds=dict(Counter(kind[x]for x in s)))
    if partial:
        n=32
        connected=closure(edges,['Tight.strengthened','Tight.Slab00'])
    else:
        n=821
        connected=closure(edges,['Tight.upper'])
        typed('Improved','thm','Tight.upper')
        typed('AllMargins','thm','Tight.AllMargins')
        must(edges['Tight.upper'],['Tight.AllMargins','Tight.strengthened'])
        for j in range(26):
            name=f'Tight.Slab{j:02d}'
            typed(f'Slab{j:02d}','thm',name)
            must(edges['Tight.AllMargins'],[name])
        for r in ('Tight.upper_540','Tight.strict'):
            typed_nodes=closure(edges,[r]);must(typed_nodes,connected)
        assert closure(edges,['Tight.upper','Tight.upper_540','Tight.strict'])==edges.keys()
    must(connected,['Tight.strengthened','Tight.rowOK','Tight.extra_ok','Tight.advances_ok',
        'Tight.price_of_nat','Tight.upper_of_words','Tight.upper_of_groups','Tight.active_price',
        'Tight.Plan.falls','Tight.Plan.Buffer.upper','Tight.Plan.Buffer.block',
        'EdenCap.unique_of_columns','EdenCap.accept_iff','EdenCap.block_item','EdenCap.accept',
        'EdenPay.total_ok','Wide.leAll_sound','WideGeo.slots','WideRoute.members',
        'EdenAxis.mu_le_mean','OAI.PlanarFPP.actualSourceTimeConstant','OAI.PlanarFPP.pathCost',
        'OAI.PlanarFPP.Step.edge','EdenWorld.word','EdenWorld.block'])
    assert not {'EdenPaper.upper','EdenBatch.upper','EdenBatch.AllBlocks','EdenPaper.lower',
                'EdenPay.paid_ok','Tight.Regeneration.conditional','Tight.table_optimum'}&connected
    assert not any(own[x]in ('PaperLower','PaperBounds','AllBlocks','Regeneration','Affine')for x in connected)
    blocks=[];rawNames=set()
    for i in range(n):
        m=f'Margin{i:04d}';b=f'Bundle{i:04d}';z=f'Zone{i:04d}'
        ready=f'Margin{i}.ready'
        typed(m,'thm',ready)
        must(edges[f'Tight.Slab{i//32:02d}'],[ready])
        for j in range(7 if i==820 else 8):
            blocks.append(i*8+j)
            val=f'{b}.v{j}'
            typed(b,'nat',val)
            rawNames.add(val)
            done=f'Margin{i}.done{j}'
            pr=f'_private.{m}.0.Margin{i}.prior{j}'
            add=f'_private.{m}.0.Margin{i}.extra{j}'
            route=f'_private.{z}.0.Zone{i}.route{j}'
            old=f'_private.{z}.0.Zone{i}.prices{j}'
            for x in (done,pr,add):typed(m,'thm',x)
            for x in (route,old):typed(z,'thm',x)
            must(edges[ready],[done])
            must(edges[done],[val,pr,add])
            must(edges[pr],[val,route,old,'WideRoute.members','EdenCap.accept'])
            must(edges[add],[val,'Tight.test'])
            must(edges[route],[val,'WideRoute.checked'])
            must(edges[old],[val,'EdenCap.accept'])
            for x in (done,pr,add,route,old):
                assert {y for y in edges[x]if own[y].startswith('Bundle')}=={val},x
    assert rawNames=={x for x in connected if own[x].startswith('Bundle')}
    assert blocks==list(range(256 if partial else 6567))
    words=sum(1183 if b==6566 else 2048 for b in blocks)
    assert partial or words==13448351
    return dict(blocks=len(blocks),packets=n,words=words,rows=words*8,
                upper=summary(connected),walked=summary(edges.keys()),path_sha256=file_hash(path))

def direct_imports(m,g):
    f=here(m,'.lean')
    assert set(imports(f.read_text()))==set(g[m]),m
    found={Path(v).resolve()for v in sp.check_output([bin/'lean','--deps',f.name],cwd=f.parent,env=env,text=True).splitlines()}
    required={here(n)for n in g[m]}
    assert required=={x for x in found if any(x.is_relative_to(t)for t in local)},m
    assert all(any(x.is_relative_to(t)for t in [*local,*libs,bin.parent/'lib/lean'])for x in found),m

def verify():
    idx=load(D/'prior-upper.json')['objects']
    assert len(idx)==1803
    g={m:r['imports']for m,r in idx.items()}
    new=['SlackOps','Recover','Scaled','ScaledLink','SlackSound','SharpUpper',
        *[prior(i)for i in range(821)],*[f'Slab{k:02d}'for k in range(26)],'AllMargins','Improved','ImprovedAudit']
    assert not set(new)&set(g)
    post={}
    for m in new:
        src=here(m,'.lean')
        assert src.parent==D and here(m).parent==D
        g[m]=imports(src.read_text())
        record=receipt(m)
        post[m]=dict(record=record,object=sha(here(m)),source=sha(src),imports=g[m])
        direct_imports(m,g)
    assert closure(g,['ImprovedAudit'])==g.keys()
    assert len(g)==2659,len(g)
    for m in ('Negative','Affine','Regeneration'):
        receipt(m)
    text=(D/'ImprovedAudit.log').read_text()
    for t in ('Tight.AllMargins : Tight.Complete 0 6567',
         'Tight.upper : actualSourceTimeConstant (latticeEmbed (1, 0)) ≤ 1739813255 / 4000000043',
         'Tight.upper_540 : actualSourceTimeConstant (latticeEmbed (1, 0)) < 983429442953 / 2261000000000',
         'Tight.strict : actualSourceTimeConstant (latticeEmbed (1, 0)) < 87 / 200'):
        assert t in text,t
    ax=load(D/'ImprovedAudit.json')['axioms']
    assert len(ax)==5 and all(set(l.split(', '))=={'propext','Quot.sound','Classical.choice'}for l in ax.values())
    (D/'upper-modules.txt').write_text('\n'.join(sorted(g))+'\n')
    dump(D/'supplement.json',dict(prior=sha(D/'prior-upper.json'),object_count=len(g),objects=post))
    exclusive(['CheckClosure'])
    entry=declarations(D/'upper.tsv')
    entry.update(supplement=sha(D/'supplement.json'),closure=receipt('CheckClosure'),axioms=ax)
    dump(D/'checked.json',entry)
    print('PASS literal upper type, all witness connections and full local closure',entry,flush=True)
if __name__=='__main__':
    if sys.argv[1:]==['subset']:print(declarations(D/'subset.tsv',True))
    else:verify()
