"""Inspect actual Lean environment constants, with proof/body edges separate
from type-only and structural edges. Audit the wiring of both certificates."""
from pathlib import Path as P
from collections import Counter,defaultdict
from array import array
import sys,re,json,hashlib,itertools
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
class Flow:
    def __init__(self,trace,owned,roots):
        self.ownerIndex={m:i for i,m in enumerate(owned)}
        self.owned=owned
        self.numbers={};self.names=[];self.owner=array('i')
        self.kind=Counter();self.edges=Counter()
        self.offset=array('I');self.end=array('I');self.dest=array('I')
        def uid(n):
            i=self.numbers.get(n)
            if i is None:
                i=len(self.names);self.numbers[n]=i;self.names.append(n)
                self.owner.append(-1);self.offset.append(0);self.end.append(0)
            return i
        with open(trace,'rt')as f:
            for raw in f:
                mod,k,n,*d=raw.rstrip('\n').split('\t')
                assert mod in self.ownerIndex and k in {'thm','def','nat','inductive','ctor','rec','opaque'} and n
                i=uid(n)
                assert self.owner[i]==-1,n
                self.owner[i]=self.ownerIndex[mod];self.kind[k]+=1
                self.offset[i]=len(self.dest)
                for word in d:
                    assert word[0]in 'BTVS' and len(word)>1
                    self.edges[word[0]]+=1
                    j=uid(word[1:])
                    assert j<2**31
                    self.dest.append(j if word[0] in 'BV'else j+2**31)
                self.end[i]=len(self.dest)
        assert min(self.owner)>=0 and all(x in self.numbers for x in roots)
        for i in range(len(self.names)):
            for t in range(self.offset[i],self.end[i]):
                assert self.owner[self.dest[t]&0x7fffffff]<=self.owner[i],self.names[i]
        assert len(self.walk(roots,False))==len(self.names),'trace contains an unrelated component'
        self.roots=roots
    def walk(self,roots,body=True,mods=None):
        seen=set();todo=[self.numbers[k]for k in roots]
        while todo:
            i=todo.pop()
            if i in seen:continue
            seen.add(i)
            if mods is not None and self.owned[self.owner[i]]not in mods:continue
            for off in range(self.offset[i],self.end[i]):
                k=self.dest[off]
                if k<2**31 or not body:todo.append(k&0x7fffffff)
        return seen
    def direct(self,n):
        i=self.numbers[n]
        return {self.names[j] for j in self.dest[self.offset[i]:self.end[i]]if j<2**31}
    def near(self,n,modset):
        return {self.names[t]for t in self.walk([n],mods=modset)}
    def head(self):
        return dict(declarations=len(self.names),modules=len(set(self.owner)),kinds=dict(self.kind),edge_tags=dict(self.edges),roots=len(self.roots))
    def paths(self,root):
        return {self.names[i]for i in self.walk([root])}
    def owners(self,points):
        return {self.owned[self.owner[self.numbers[k]]]for k in points}
def need(root,vals,*names):
    missing=[n for n in names if n not in vals]
    assert not missing,(root,len(missing),missing[:6])
def direct(g,r,*args):
    need(r,g.direct(r),*args)
def insist(g,r,*args):
    pool=g.walk([r])
    absent=[n for n in args if g.numbers.get(n)not in pool]
    assert not absent,(r,len(absent),absent[:8])
    return pool
def upper(g,plan,pilot=False):
    prefix='Serial1329.Grid.';s='Signed1329.';a='EdenArticle7.'
    direct(g,a+'upper_of_signs','Marked1329.WestGate.axis')
    if not pilot:
        direct(g,a+'upper',a+'upper_of_signs','EdenUpper1329.all_signs')
        direct(g,a+'input_1329',a+'upper')
        demand=(s+'Route.all_classes',prefix+'checked','Fast1329.gridChecks','Fast1329.packet_eq','Fast1329.center_eq')
        pool=insist(g,'EdenUpper1329.all_signs',*demand)
        insist(g,a+'upper','Marked1329.WestGate.axis','Marked1329.WestGate.system','FPP.U1329.Engine.bound',*demand)
    triples=0
    for d in ([0,5]if pilot else range(21)):
        gap=prefix+f'gap{d:02}'
        if not pilot:direct(g,prefix+'checked',gap)
        for i in range(11):
            row=prefix+f'row{d:02}_{i:02}';direct(g,gap,row)
            for j in range(i if d==0 else 0,11):
                key=prefix+f'key{d:02}_{i:02}_{j:02}'
                direct(g,row,key)
                if not pilot:assert g.numbers[key]in pool,key
                triples+=1
    ps=Counter();instances=0;cols=0
    for m in plan['order']:
        f=re.fullmatch(r'X7Numeric(\d+)R(\d+)',m)
        if not f:continue
        k,i=map(int,f.groups())
        if pilot and k>=10:continue
        sign=f'Raw1329.A{k}_{i}.sign'
        verified=s+f'Shared.D{k}.verified'
        if not pilot:
            direct(g,s+'Route.done'+str(k),verified)
            assert g.numbers[sign]in pool,sign
        direct(g,verified,sign,s+f'Shared.D{k}.cells')
        needs=plan['modules'][m]['checks']
        hist=g.near(sign,{m,f'X7Proof{k//10*10:03d}'})
        need(sign,hist,*needs)
        assert all(g.owned[g.owner[g.numbers[a]]]==m for a in needs)
        ps[k]+=1;instances+=1
        cols+=sum(1 for x in needs if '.part'in x)
    if not pilot:assert (len(ps),triples,instances)==(503, 2486, 515)
    return dict(classes=len(ps),triples=triples,products=instances,projections=cols)
def analysis(g,pilot=False):
    n='EdenArticle7.'
    direct(g,n+'packet',n+'effective',n+'converges',n+'bounds_for_million','EdenDistance.both_limits',
           'EdenDistance.centered_ae','EdenDistance.exact_band','IndependentAxis.identify')
    direct(g,n+'observations','IndependentAxis.raw_mean','EdenBands7.togetherNarrow','EdenBands7.togetherWide','EdenBands7.mean')
    seen=insist(g,'EdenDistance.uniform_theorem','EdenDistance.both_limits','EdenDistance.explicit_band','EdenDistance.centered_ae',
                'IndependentAxis.law','IndependentAxis.line','IndependentAxis.passage')
    assert all(not g.owned[g.owner[i]].startswith(('Q7','W7','U7','X7')) for i in seen)
    result=dict(standalone_dependencies=len(seen))
    if not pilot:
        direct(g,n+'joint_rim',n+'packet',n+'lower',n+'upper')
        direct(g,n+'bounds',n+'lower',n+'upper')
        direct(g,n+'million',n+'bounds_for_million',n+'lower',n+'upper')
        both=insist(g,n+'joint_rim','IndependentAxis.graph','IndependentAxis.law','IndependentAxis.cost','IndependentAxis.line','IndependentAxis.passage',
                'EdenDistance.exact_band','EdenDistance.both_limits','EdenRect.correct','EdenQuad.Tri.checked','EdenUpper1329.all_signs')
        used={g.owned[g.owner[i]]for i in both}
        neg={'U7Controls','Q7Controls','X7SignControls','Q7TriControls'}
        assert not (neg&used),neg&used
        result.update(body_deps=len(both),body_modules=len(used),controls_outside=sorted(neg))
    return result
import collections
def chain(g,F,plan0,src,mini=False):
    t='EdenQuad.Tri.';a='EdenArticle7.';b='EdenQuad.GridFee.';raw='EdenQuad.Raw.'
    joint=a+'joint_rim'
    if not mini:
        F.direct(g,a+'lower',a+'lower_of_tables',t+'checked',t+'sizes')
        F.direct(g,a+'input_21554',a+'lower')
        F.direct(g,t+'checked',t+'withSizes')
        F.direct(g,t+'sizes',t+'withSizes')
        F.direct(g,a+'lower_of_tables','EdenQuad.FinalTilt.conclusion','EdenQuad.Propagate.paid')
        for name in (a+'lower',joint):
            pool=F.insist(g,name,'EdenQuad.FinalTilt.conclusion',t+'sizes',t+'checked',t+'pass',
                'EdenQuad.Propagate.paid','EdenQuad.Tilt.budget_of','EdenQuad.Tilt.checked','EdenQuad.Tilt.protected_pair',
                'EdenQuad.Clip.normalized','EdenQuad.Clip.pairValue16','EdenQuad.Phys.crossing',
                'EdenSeven.region_full',b+'boxSize',b+'lit_column',t+'preserve',t+'direct')
            bad=[g.names[i] for i in pool if re.fullmatch(r'EdenSeven.R\d{5}.(complete|funds|okforest)',g.names[i])
                 or g.names[i] in ('EdenQuad.Concrete.lower',b+'all_checked','EdenSeven.tagFinish')]
            assert not bad,(name,bad[:10])
            if name==a+'lower':low=pool
    F.direct(g,t+'pass',b+'lit_column',t+'preserve',t+'direct')
    steps='EdenQuad.Propagate.Cert.'
    for i in range(1,56):
        F.direct(g,steps+f'step{i:02}',steps+f'check{i:02}',steps+f'a{i-1:02}',steps+f'a{i:02}')
        if not mini:assert g.numbers[steps+f'step{i:02}']in low
    leaves=collections.Counter()
    panels=json.loads((P(__file__).resolve().with_name('panels.json')).read_bytes())['entries']
    for d in ([0]if mini else range(17)):
        leaves['sectors']+=1
        F.direct(g,t+'withSizes',t+f'sector{d:02}')
        for m in range(1 if d==16 else 4):
            for n in range(m if d==0 else 0,4):
                if mini and (m,n)!=(1,1):continue
                label=f'{d:02}{m}{n}'
                leaves['matrices']+=1
                width=4*(69+d)
                leaves['entries']+=width*276
                fit=raw+'fitted'+label
                tab='EdenSeven.c'+label
                F.direct(g,t+f'sector{d:02}',t+'done'+label)
                F.direct(g,t+'done'+label,b+'boxSize',fit)
                F.direct(g,fit,tab,raw+'exact_all',raw+'fitted_of',*[raw+'actual'+label+'at'+str(i) for i in range(0,width,10)])
                for side in range(2 if d==0 and m in (1,2) and n in (1,2) else 1):
                    code=label+str(side)
                    r='EdenSeven.R'+code+'.'
                    bill='EdenSeven.Reprice.Bill'+code+'.'
                    full=t+'full'+code
                    F.direct(g,t+'done'+label,full)
                    F.direct(g,full,t+'pass',t+'Face'+label+'.readyL',t+'Face'+label+'.readyR',fit,tab,
                             r+'rightSeal',bill+'checked','EdenQuad.Tilt.data_ok')
                    F.direct(g,r+'rightSeal',r+'clean',r+'colsCount',r+'side0to'+str(width),r+'flagR',
                             r+'forest','EdenSeven.region_full','EdenSeven.book',tab)
                    F.direct(g,bill+'checked',bill+'linkedforest',bill+'paid',bill+'safe',bill+'repaired',
                             bill+'fixes',bill+'newforest',r+'forest',r+'flagL',r+'flagR',tab)
                    leaves['rectangles']+=1
                    leaves['columns']+=width
                    mod=panels[code]['stamp']
                    carry=mod if code in ('00000','00010','00020','00120','00121','16010')else f'Q7TriSector{d:02}'
                    assert g.owned[g.owner[g.numbers[r+'rightSeal']]]==carry
                    assert g.owned[g.owner[g.numbers[r+'side0to'+str(width)]]]==mod
                    assert g.owned[g.owner[g.numbers[r+'clean']]]=='Q7SForest'+code
                    if not mini:
                        assert g.numbers[full] in low and g.numbers[r+'rightSeal'] in low
                        file=src/(mod+'.lean')
                        assert hashlib.sha256(file.read_bytes()).hexdigest()==plan0['modules'][mod]['sha']
                        source=file.read_text()
                        for line in source.splitlines():
                            if not line.startswith('theorem side'):continue
                            tag=line.split()[1]
                            assert g.numbers[r+tag] in low
                            if line.endswith('⟨by decide +kernel⟩'):
                                leaves['regions']+=1
                            else:
                                left,right=line.split(' := tagJoin ')[1].split()
                                F.direct(g,r+tag,'EdenSeven.tagJoin',r+left,r+right)
    if not mini:
        assert leaves==dict(sectors=17,matrices=254,entries=21539040,rectangles=257,columns=78868,regions=22986)
    return dict(leaves,lag=55)
def corrupt(g,F,plan0,src):
    probes=[
      ('EdenQuad.Propagate.Cert.step55','EdenQuad.Propagate.Cert.check55','L'),
      ('EdenQuad.Propagate.Cert.step01','EdenQuad.Propagate.Cert.a00','L'),
      ('EdenQuad.Tri.done0011','EdenQuad.Tri.full00111','L'),
      ('EdenQuad.Tri.done0011','EdenQuad.GridFee.boxSize','L'),
      ('EdenQuad.Raw.fitted0011','EdenQuad.Raw.actual0011at270','L'),
      ('EdenSeven.R00111.rightSeal','EdenSeven.R00111.clean','L'),
      ('EdenSeven.R00111.rightSeal','EdenSeven.R00111.colsCount','L'),
      ('EdenSeven.R00111.rightSeal','EdenSeven.R00111.side0to276','L'),
      ('EdenSeven.Reprice.Bill00111.checked','EdenSeven.Reprice.Bill00111.repaired','L'),
      ('EdenQuad.Tri.full00111','EdenQuad.Tri.Face0011.readyR','L'),
      ('EdenQuad.Tri.full00111','EdenSeven.R00111.rightSeal','L'),
      ('Serial1329.Grid.row00_00','Serial1329.Grid.key00_00_00','U'),
      ('Serial1329.Grid.row05_10','Serial1329.Grid.key05_10_10','U'),
      ('Signed1329.Shared.D0.verified','Raw1329.A0_0.sign','U'),
      ('Raw1329.A0_0.sign','Raw1329.A0_0.r0_288','U'),
      ('EdenArticle7.packet','EdenDistance.exact_band','A'),
      ('EdenArticle7.observations','EdenBands7.togetherWide','A')]
    for root,dep,branch in probes:
        i=g.numbers[root];j=g.numbers[dep]
        pos,=[n for n in range(g.offset[i],g.end[i]) if g.dest[n]==j]
        assert dep in g.direct(root)
        g.dest[pos]=j|2**31
        try:
            if branch=='L':chain(g,F,plan0,src,True)
            elif branch=='U':F.upper(g,plan0,True)
            else:F.analysis(g,True)
        except AssertionError as e:assert dep in str(e),(root,dep,str(e))
        else:raise ValueError(('ignored proof mutation',root,dep))
        finally:g.dest[pos]=j
    return len(probes)

def inspect(trace,plan,roots,src):
    assert len(plan["order"])==5707 and plan["root"]=="ArticleRim7"
    assert len(roots)==len(set(roots))==76
    g=Flow(trace,plan["order"],roots)
    api=sys.modules[__name__]
    summary=g.head()
    summary.update(lower=chain(g,api,plan,src),upper=upper(g,plan),analysis=analysis(g),
                   type_only_rejected=corrupt(g,api,plan,src))
    return g,summary
