"""Recompute expression-body reachability for the exact v5 instance; no proof is inferred from source names."""
from pathlib import Path
from collections import Counter,deque
import hashlib,re,json
PUBLIC=['EdenFive.'+s for s in ('common','bounds','requested_limit','sharper_limit','lower','lower11505','upper','upper12926',
        'million','separate_tails','separate_windows','effective','converges')]
AUX=['EdenForty.Packed.verified01','EdenForty.Packed.allExact01','EdenForty.Packed.allPriced01',
     'Eden897.upper','IndependentAxis.limits','IndependentAxis.identify','IndependentAxis.raw_mean','IndependentAxis.pair',
     'EdenRect.correct','EdenRect.effective','EdenRect.converges']
ROOTS=PUBLIC+AUX
def parse(p,owned):
    nodes={}
    for line in p.read_text().splitlines():
        mod,k,n,*fields=line.split('\t')
        assert n not in nodes and mod in owned,(n,mod)
        assert k in ('nat','thm','def','opaque','ctor','rec','inductive')
        assert all(f[0] in 'BVST' and len(f)>1 for f in fields)
        adj={f[1:]:f[0]for f in fields}
        assert len(adj)==len(fields)
        nodes[n]=(mod,k,adj)
    assert all(dep in nodes for _,_,adj in nodes.values() for dep in adj)
    assert all(nodes[k][1]=='thm'for k in ROOTS)
    assert all(nodes[k][0]=='ArticleV5'for k in PUBLIC)
    return nodes
def bfs(nodes,root,body=True):
    back={root:None};q=deque([root])
    while q:
        n=q.popleft()
        for child,typ in nodes[n][2].items():
            if child in back or body and typ not in ('B','V'):continue
            back[child]=n;q.append(child)
    return back
def path(back,target):
    parts=[]
    while target is not None:parts.append(target);target=back[target]
    return parts[::-1]
def inventory(nodes,src,owned,archived=False):
    groups={};lo=set();up=set();packets=set();cache=set();cones=set()
    lower_rows=Counter()
    def hidden(k,n):
        matches=[v for v in modules[k]if re.fullmatch(r'_private\.'+re.escape(k)+r'\.\d+\.'+re.escape(n),v)]
        assert len(matches)==1,(k,n,len(matches))
        return matches[0]
    modules={k:[] for k in owned}
    for n,(m,t,adj)in nodes.items():
        if t=='thm':modules[m].append(n)
    for k in sorted(owned):
        if k.startswith(('BandFanAt','PriceArithmetic','CheckGap')):
            text=(src/(k+'.lean')).read_text()
            if k.startswith('BandFanAt'):
                label='band';ns='EdenForty.Packed.Band.'
                start=int(k[9:])
                chunks=[tuple(map(int,t))for t in re.findall(r'(?m)^private theorem fanTest(\d+)_ok : fansCheck (\d+) (\d+) = true := by decide \+kernel$',text)]
                assert chunks==[(i,i,1)for i in range(start,min(447,start+16))]
            elif k.startswith('CheckGap'):label='direct';ns='EdenForty.Packed.'
            else:label='price';ns='EdenPrice.'
            names=re.findall(r'(?m)^private theorem (\w+_ok)\s*:',text)
            assert names and len(names)==len(set(names))
            lower_rows[label]+=len(names)
            got={hidden(k,ns+n)for n in names};lo.update(got)
            cert=re.findall(r'(?m)^private theorem (packetCert_\w+)\s*:',text)
            packets.update(hidden(k,ns+n)for n in cert)
            if label=='price':
                assert (len(cert)>0)==k.startswith('PriceArithmeticSpread')
                assert text.count('decide +kernel')==(len(cert)if cert else len(names))
            else:assert text.count('decide +kernel')==len(names)
            groups[k]=dict(blocks=len(names),packets=len(cert),calculations=text.count('decide +kernel'))
        if k.startswith('MoreMemo'):
            if archived and k in ('MoreMemoInputPacket','MoreMemoLinear','MoreMemoParts'):
                assert not (src/(k+'.lean')).exists()
                continue
            t=(src/(k+'.lean')).read_text()
            names=re.findall(r'(?m)^private theorem ((?:checked\w+|[sp]kCert\w+))\s*:',t)
            if names:
                assert len(names)==t.count('decide +kernel')
                cache.update(hidden(k,'Memo897.'+n)for n in names)
    assert lower_rows==dict(direct=279,band=447,price=1605)
    assert len(lo)==2331 and len(packets)==112 and len(cache)==90
    assert len(groups)==134 and sum(t['calculations']for k,t in groups.items()if k.startswith('PriceArithmetic'))==1272
    assert sorted(k for k in groups if k.startswith('BandFanAt'))==[f'BandFanAt{i:03}' for i in range(0,447,16)]
    for a in range(21):
        mod='MoreGap'+str(a)
        if not archived:
            t=(src/(mod+'.lean')).read_text()
            assert t.count('decide +kernel')==8
        else:assert not (src/(mod+'.lean')).exists()
        for b in range(8):
            up.add(hidden(mod,f'Arithmetic897.checked{a}_{b}'))
            n=f'Arithmetic897.batch{a}_{b}'
            assert n in modules[mod];up.add(n)
    assert len(up)==336
    for u in range(8):
        cones.add(hidden('MoreLayer','Arithmetic897.maskC'+str(u)))
        up.update([f'Tail897.checkedBank{u}',f'Memo897.NextW.checked_{u}',f'Memo897.NextW.direct_row{u}'])
    up.update(['Tail897.checkedShifts','Tail897.tryZ_eq','Memo897.NextW.direct_correct','Faces897.balanced_eq'])
    assert len(up)==364 and len(cones)==8
    upper_checks=up|cache|cones
    lower_checks=lo|packets
    logical_lower={'EdenForty.'+k for k in ('Packed.verified01','Packed.allExact01','Packed.allPriced01','Packed.joined01',
      'Packed.accepted01_sound','V5Moment.central','V5Moment.free','V5Moment.table','V5Moment.flat_sq','v5_initial',
      'local40','accounting01','grid40_of_passed01','V5Budget.discount','V5Budget.fee','V5Budget.open_bound','V5Budget.sharp')}
    logical_lower.update(['EdenRect.rectangle_bound','EdenWall.scaled_bound','EdenPrice.certified_of_small_numbers',
         'EdenPrice.certified_of_spread_numbers','EdenPrice.Lanes.slice_sound','EdenPrice.Lanes.spread_sound',
         'EdenPrice.Lanes.NextSparse.one_imp','EdenPrice.Lanes.NextSparse.spread_imp'])
    logical_lower.update('EdenForty.Packed.Band.'+k for k in ('round_iff','clipped_sound','test_sound','pad_sound','inside','contract',
      'fan_sound','fans_sound','allFans','fromFans','prepared','passed','pack_lo','pack_hi','digit_bounds',
      'twinFlux_eq','append_flux','tail_append','split_exact','reuse_correct','common_shift_eq'))
    logical_lower.update(f'EdenForty.Packed.secondTable{a:02}_eq'for a in range(17))
    logical_upper={'Eden897.upper','Both897.batchFull_eq','FPP.axial897_bound','Arithmetic897.speed','Arithmetic897.parameters',
       'Arithmetic897.cone','Packed897.nonnegative'}
    return dict(groups=groups,counts=dict(lower_rows),low=lower_checks,up=upper_checks,lower=logical_lower,upper=logical_upper,
                packets=packets,cache=cache,cones=cones)
def demand(back,items,root):
    missing=items-back.keys()
    assert not missing,(root,len(missing),sorted(missing)[:15])
def validate(nodes,data):
    lower=data['low']|data['lower'];upper=data['up']|data['upper']
    finite={'EdenForty.V5Windows.'+n for n in ['million','narrow','wide','early395','early389','late418','late425','mean','mean_high']}
    finite.update(['EdenV4.fast','EdenV4.slow','EdenV4.window','IndependentAxis.raw_mean','IndependentAxis.pair'])
    physical={'IndependentAxis.limits','IndependentAxis.identify'}
    summary={};allnodes=set()
    routes={}
    for r in ROOTS:
        a=bfs(nodes,r,False);v=bfs(nodes,r,True)
        allnodes.update(a);assert set(v)<=a.keys()
        summary[r]=[len(a),len(v)]
        if r not in PUBLIC:continue
        name=r.split('.')[-1]
        if name in ('lower','lower11505'):
            demand(v,lower,r);assert not (upper & v.keys()),r
        elif name in ('upper','upper12926'):
            demand(v,upper,r);assert not (lower & v.keys()),r
        elif name in ('effective','converges'):
            demand(v,{'EdenRect.correct','EdenRect.effective'},r)
            if name=='converges':demand(v,{'EdenRect.converges'},r)
            assert not ((data['up']|data['low'])&v.keys())
        else:demand(v,lower|upper,r)
        if name in ('common','requested_limit','sharper_limit'):demand(v,physical,r)
        if name in ('common','million'):demand(v,finite,r)
        if name=='common':
            demand(a,{'EdenRequestedV5','EdenSharpV5','EdenMillionV5','EdenMarginalV5','EdenTailsV5',
                 'IndependentAxis.law','IndependentAxis.passage','IndependentAxis.line'},r)
            routes={k:path(v,k) for k in sorted(data['lower']|data['upper']|physical|finite|
                   {f'Arithmetic897.batch{i}_{j}'for i in range(21)for j in range(8)})}
    assert nodes.keys()==allnodes
    return summary,routes
def control(nodes,data):
    cut=['Arithmetic897.batch19_7','EdenForty.Packed.Band.fromFans',min(data['cones']),min(data['packets']),
         'EdenForty.V5Moment.central','IndependentAxis.limits','EdenRect.correct','EdenForty.V5Windows.late425']
    for key in cut:
        edits=[]
        for _,_,adj in nodes.values():
            if adj.get(key)in ('V','B'):
                edits.append((adj,adj[key]));adj[key]='T'
        assert edits,key
        try:validate(nodes,data)
        except AssertionError:pass
        else:raise ValueError(('type-only path accepted',key))
        for adj,k in edits:adj[key]=k
    return cut
def verify(graph,owned,src,archived=False):
    nodes=parse(graph,owned);data=inventory(nodes,src,owned,archived)
    reach,routes=validate(nodes,data)
    tests=control(nodes,data)
    assert validate(nodes,data)==(reach,routes)
    counts=Counter(k for m,t,adj in nodes.values()for k in adj.values())
    return dict(nodes=len(nodes),edges=sum(counts.values()),kinds=dict(counts),modules=len({a[0]for a in nodes.values()}),
         table=hashlib.sha256(graph.read_bytes()).hexdigest(),reach=reach,paths=routes,groups=data['groups'],counts=data['counts'],
         packets=sorted(data['packets']),cache=sorted(data['cache']),cones=sorted(data['cones']),signed=168,
         audited_upper=sorted(data['up']),audited_lower=sorted(data['low']),negative=tests)
