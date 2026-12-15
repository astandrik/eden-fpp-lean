"""Read the actual transitive closure exported from the Lean environment."""
import collections,hashlib,sys,re
from pathlib import Path
assert __debug__
F='EdenFiniteDistance.'
SEEDS=[F+n for n in ('theorem2','tails','previous','joint','early','expectation','stronger','comparison','earlier_level')]
PILOT=[F+n for n in ('close','early','expectation','exact_of_prices')]
def require(nodes,names):
    missing=set(names)-nodes
    assert not missing,sorted(missing)[:20]
def verify(path,plan,*,full):
    kind={};module={};body={}
    with open(path)as f:
        for line in f:
            m,k,x,*deps=line.rstrip('\n').split('\t')
            assert m and x and x not in body and k in ('def','thm','inductive','ctor','rec','opaque','nat')
            module[x]=sys.intern(m)
            kind[x]=sys.intern(k)
            body[x]=set(map(sys.intern,deps))
            assert len(body[x])==len(deps),x
    local=set(plan['prior'])|set(plan['modules'])|{r['name']for r in plan['tables']}
    assert set(module.values())<=local
    assert all(n in body for xs in body.values()for n in xs)
    def reach(roots):
        todo=list(roots);seen=set()
        while todo:
            x=todo.pop()
            if x not in seen:seen.add(x);todo.extend(body[x])
        return seen
    def report(s):
        return dict(declarations=len(s),refs=sum(len(body[x])for x in s),
          modules=len({module[x]for x in s}),kinds=dict(collections.Counter(kind[n]for n in s)))
    def needs(root,items):
        nodes=reach([root]);require(nodes,items);return nodes
    def canonical():
        digest=hashlib.sha256()
        for x in sorted(body):
            digest.update(('\t'.join([module[x],kind[x],x,*sorted(body[x])])+'\n').encode())
        return digest.hexdigest()
    whole=reach(SEEDS if full else PILOT)
    assert whole==body.keys()
    theorem=needs(F+('theorem2'if full else 'close'),[
      F+'of_prices','EdenTails.theorem2_raw','EdenTails.theorem2','EdenTails.late_harris',
      'EdenTails.early326','EdenTails.Harris.finite_product','EdenT2.late_point',
      'EdenT2.late102','EdenT2.late165','EdenT2.late712','EdenT2.late810',
      'EdenT2.point_mean_upper','EdenT2.mg_local','EdenT2.line_average','EdenT2.line_moment',
      'EdenT2.controlled','EdenT2.price_contra','EdenT2.local_exp','EdenT2.exp_pays',
      'EdenT2.Bridge.positive','EdenT2.Bridge.negative','EdenT2.Bridge.continuation',
      'EdenT2.kernel_mean','EdenT2.kernel_ratio','EdenT2.quad_lower',
      'EdenMirror.indep_LB','EdenMirror.indep_RC','EdenMirror.indep_LR','EdenMirror.min_U_eq',
      'EdenMirror.first_hit','EdenMirror.point_le_LB','EdenMirror.B_le_CR',
      'EdenStrip.expected','EdenStrip.passes','EdenTensor.capped_moment',
      'EdenGammaPaths.log_moment','EdenGammaPaths.finite_clip_moment',
      'EdenPaper.lower_data','EdenBatch.AllBlocks','EdenBatch.accepted',
      'EdenMoment.rows_of_complete','EdenMoment.range_of_complete','EdenMoment.of_groups',
      'EdenMoment.price_gain','EdenMoment.drift_ok','EdenMoment.leader','EdenMoment.flat',
      'EdenMoment.side_budget','EdenMoment.line_budget',
      'OAI.PlanarFPP.passageTime','OAI.PlanarFPP.pathCost','OAI.PlanarFPP.Step.edge'])
    early=needs(F+'early',['EdenTails.laplace','EdenTails.early326','EdenPaper.lower_data'])
    mean=needs(F+'expectation',['EdenT2.point_mean_upper','EdenT2.side_mean',
        'EdenT2.clipped_neg','EdenT2.Bridge.negative','EdenPaper.lower_data','EdenBatch.AllBlocks'])
    assert 'EdenMoment.all_checked'not in (early|mean)
    assert not {x for x in theorem if x.startswith('EdenRevision.')or x.startswith('Quinn7463.')}
    data=dict(theorem=report(theorem),early=report(early),mean=report(mean),
        graph=report(whole),canonical_sha256=canonical(),complete=full)
    if not full:return data

    tails=needs(F+'tails',[F+'early','EdenT2.late712','EdenT2.late102','EdenT2.late810','EdenT2.late165'])
    paid=needs(F+'checked',['EdenMoment.all_checked','EdenMoment.rows_of_complete',
      'EdenMoment.pair_route','EdenMoment.pair_join','EdenMoment.Twin.cut','EdenMoment.packet',
      'EdenMoment.prices','EdenMoment.test','EdenMoment.drift_ok','EdenMoment.range_ok',
      'EdenMoment.price_gain','EdenMoment.on_row','EdenMoment.plus_at','WideGeo.slots',
      'EdenPay.weighted_ok','WideRoute.route_source','EdenWorld.word','Wide.leAll_sound'])
    stronger=needs(F+'stronger',[F+'stronger_of_prices','EdenT2.Reserve.point_bound','EdenT2.Reserve.line_bound'])
    assert paid<=theorem and paid<=tails and paid<=stronger
    require(body['EdenMoment.all_checked'],[f'EdenMoment.set{j:02d}'for j in range(52)])
    assert not paid & {'EdenPaper.upper','EdenBatch.AllBlocks','EdenPaper.lower'}
    number=0
    for b in range(1642):
        mod=f'TiltSeg{b:04d}';ready=mod+'.ready'
        assert module[ready]==mod and ready in paid and ready in body[f'EdenMoment.set{b//32:02d}']
        for k in range(4*b,min(4*b+4,6567)):
            idx=k//8;j=k%8;z=f'Zone{idx:04d}';p=f'_private.{z}.0.Zone{idx}'
            v=f'Bundle{idx:04d}.v{j}';tag=f'_private.{mod}.0.{mod}'
            price=f'{p}.prices{j}';route=f'{p}.route{j}';test=f'{tag}.check{k}'
            ok=f'{mod}.ok{k}';packet=f'{tag}.pk{k}'
            require(paid,[packet,test,route,price,ok,v])
            assert kind[v]=='nat'and kind[packet]=='def'
            assert all(kind[x]=='thm'for x in [ok,test,route,price])
            require(body[ready],[ok])
            require(body[ok],[v,packet,test,'EdenMoment.prices'])
            require(body[test],[v,packet,'EdenMoment.test','EdenMoment.prices'])
            require(body[packet],[v,route,price,'EdenMoment.packet','EdenMoment.prices','EdenMoment.Twin.cut'])
            require(body[route],[v,'WideRoute.checked'])
            require(body[price],[v,'EdenCap.accept'])
            for n in [packet,test,route,price,ok]:
                assert {x for x in body[n]if x.startswith('Bundle')}=={v},n
            assert k==number
            number+=1
    assert number==6567
    expected={f'TPrice{k//256:02d}.v{k%256}'for k in range(number)}
    literal={x for x in paid if module[x].startswith('TPrice')}
    assert literal==expected and all(kind[v]=='nat'for v in literal)
    leads=reach(['EdenMoment.leader'])
    for j in range(206):
        m=f'TiltLeads{j//16:02d}';n=f'_private.{m}.0.{m}.p{j}'
        require(leads,[n]);require(body[n],['EdenMoment.leaders','EdenWorld.page'])
    words=2048*(number-1)+1183
    assert words==13448351
    data.update(stronger=report(stronger),tails=report(tails),certified_prices=report(paid),blocks=number,
        segments=1642,leader_pages=206,price_pages=len(literal),words=words,rows=8*words)
    return data

