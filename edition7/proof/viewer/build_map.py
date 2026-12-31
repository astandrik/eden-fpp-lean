"""Generate one offline bilingual reader from an actual local proof trace.
It uses the direct Lean references rather than a source-name heuristic."""
from pathlib import Path as P
from collections import Counter
import os,re,sys,json,hashlib,base64,gzip
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=P(__file__).resolve().parent;root=here.parent
sys.path[:0]=[str(root),str(root/'checks')]
import check as ev, targets, tempfile, readback
assert P(ev.__file__)==root/'check.py'
assert P(targets.__file__)==root/'checks/targets.py'
panel=[
('EdenArticle7.joint_rim','Four theorems together','Четыре теоремы вместе','18.2'),
('EdenArticle7.bounds','Exact interval','Точный интервал','18.2'),
('EdenArticle7.strict','Outward rounding','Округление наружу','18.2'),
('EdenArticle7.input_bounds','Strict gains over both inputs','Усиление обеих заявок','2'),
('EdenArticle7.lower','Lower bound','Нижняя граница','5–8'),
('EdenArticle7.input_21554','Original lower endpoint','Нижний порог №21554','8'),
('EdenArticle7.upper','Refined upper bound','Усиленная верхняя граница','9–14, 18.2'),
('EdenArticle7.input_1329','Original upper endpoint','Верхний порог #1329','14'),
('EdenArticle7.million','One million','Миллион шагов','15–16'),
('EdenArticle7.marginals','Two marginal events','Два отдельных события','16'),
('EdenArticle7.earlier_windows','Earlier windows','Прежние окна','16'),
('EdenArticle7.effective','Stopping rule','Критерий остановки','17'),
('EdenArticle7.converges','Rational approximation','Рациональное приближение','17'),
('EdenDistance.uniform_theorem','Every positive distance','Все расстояния','17.1'),
('EdenArticle7.observations','Conditional windows','Условия для окон','15–16'),
('EdenArticle7.packet','Combined result before the rates','Общий вывод до подстановки','18'),
('EdenArticle7.lower_of_tables','Conditional lower calculation','Условия нижней оценки','8'),
('EdenArticle7.upper_of_signs','Conditional upper calculation','Условия верхней оценки','14'),
('EdenQuad.Propagate.paid','Signed correction','Знаковая поправка','7.1'),
('EdenQuad.Tri.sizes','Matrix dimensions','Размеры матриц','7.9'),
('EdenQuad.Tri.checked','New comparisons','Новые сравнения','7.10'),
('Marked1329.WestGate.Controls.physical_control','Reachable scalar example','Достижимый скалярный пример','13.1'),
('EdenUpper1329.all_signs','All upper signs','Знаки всех контактов','13.4'),
('IndependentAxis.pair','Same edge field','Общее поле весов','18'),
('EdenArticle7.passes_threshold','Strict threshold 0.40864850','Строгий порог 0,40864850','18.2'),
('Arithmetic1329.speed','Full speed numerator','Числитель скорости','18.2'),
('Rim7.scalar_mass','Scalar mixture','Скалярная смесь','13.1'),
('Rim7.cut_allowed','Test at gap 6','Проверка при разности 6','18.3'),
('Rim7.exposed','Exposed entry','Проверка коэффициента','18.2'),
('IndependentAxis.identify','Uniqueness','Единственность','18')]
choices=set('AxisIndependent AxisBridge AxisBounds AxisLimit DistanceBounds DistanceMean DistanceUniform DistanceLimit DistanceLine DistanceCentered DistanceExact DistanceTheorem Conclude7 ArticleRim7 RimBundle7 RimMix7 RimExposed7 RimCut7 RimContact7 LowerV7 UpperRim7 UpperRoute7 FromTables Q7TriAll Q7TriInputs Q7TriLink Q7TriPatch Q7SlopeCredit Q7TiltSigns Q7TiltBudget Q7TiltConclusion Q7SepAll Q7LagFinal Q7Wallet Q7Machine U7Controls U7Engine U7Start U7Window U7Sign W7GridRoot W7GridChecks X7Signs X7Allowed X7Route'.split())
kinds=['thm','def','nat','inductive','ctor','rec','opaque']
def typed(log,ids):
    code=log.read_text()
    refs=targets.asserted(code,ev.read(root/'checks/pins.json'))
    shows={}
    a=code.splitlines()
    i=0
    for term in refs:
        start=i
        while not a[i].startswith("'"):i+=1
        m=re.fullmatch(r"'(.*)' depends on axioms: \[([^\]]+)\]",a[i])
        assert m and m[1]==term
        shows[ids[term]]=['\n'.join(a[start:i]).rstrip(),m[2].split(', ')]
        i+=2
    assert len(a)==i
    return shows
def select_upper(plan):
    p=root/'src/X7SheetIndex.lean'
    assert ev.digest(p)==plan['modules'][p.stem]['sha']
    data=p.read_text()
    def table(name):
        value,=re.findall('(?m)^def '+name+r' : ℕ := (0x[0-9a-f]+)$',data)
        return int(value,16)
    keys,levels=table('keyTable'),table('limitTable')
    rows=[]
    for d in range(21):
        for u in range(11):
            for v in range(u if not d else 0,11):
                k=(keys>>(12*(121*d+11*u+v)))%4096
                level=(levels>>(5*k))%32 if k<503 else d
                assert 0<=k<503 and d<=level<=20,(d,u,v,k,level)
                rows.append([d,u,v,k,level])
    assert len(rows)==2486 and set(row[3]for row in rows)==set(range(503))
    assert next(r for r in rows if r[:3]==[6,0,5])[3]==245
    assert next(r for r in rows if r[:3]==[0,0,10])[3]==331
    assert sum((159+3*row[-1])*159 for row in rows)==76753116
    return rows
def encode(data):
    v=json.dumps(data,ensure_ascii=False,separators=(',',':'))
    for x in '<>&\u2028\u2029':v=v.replace(x,'\\u%04x'%ord(x))
    return v
def coordinates(plan,ids,summary):
    low=[];upper=[]
    for row in summary['windows']:
        tag=row['id'];d,u,v,g=int(tag[:2]),*map(int,tag[2:]);name=tag[:-1]
        terms=['EdenQuad.Tri.done'+name,'EdenQuad.Raw.fitted'+name,
          'EdenSeven.R'+tag+'.rightSeal','EdenQuad.Tri.full'+tag,'EdenSeven.Reprice.Bill'+tag+'.checked']
        low.append([d,u,v,g,[ids[n]for n in terms],row['pairs'],row['right'],row['packed_right'],row['fixes']])
    for d,u,v,k,e in select_upper(plan):
        stem=f'Serial1329.Grid.key{d:02}_{u:02}_{v:02}'
        group=f'Signed1329.Shared.D{k}.verified'
        assert group in ids,group
        upper.append([d,u,v,ids[stem],k,e,ids.get(group)])
    assert(len(low),len(upper))==(257,2486)
    return low,upper
def build(trace,roster,summary,out):
    assert out.resolve()==out and not out.exists()
    template=(here/'reader.html').read_text()
    assert template.count('@BLOCKS@')==template.count('@PAYLOAD@')==1
    first,end=template.split('@BLOCKS@')
    ranks={};labels=set();tally=Counter();checksum=ev.digest(trace)
    plan=ev.read(root/'inputs.json');desc=plan['modules']
    with trace.open(encoding='utf-8')as f:
        for line in f:
            m,t,n,*edges=line.rstrip('\n').split('\t')
            assert m in desc and n not in ranks and t in kinds
            ranks[n]=len(ranks);labels.add(m)
            tally.update(t[0] for t in edges)
    owners={name:i for i,name in enumerate(sorted(labels))}
    hidden=set(ev.read(root/'rebuild/changes.json'));details=[];sources={}
    for k,i in owners.items():
        row=desc[k];name=ev.loc(k,'.lean')
        blocked=name in hidden or k.startswith('AhlbergHoffman.')
        details.append([k,row['sha'],row['bytes'],int(blocked),len(row['checks'])])
        if not blocked and (k in choices or k.startswith('Band'))and row['bytes']<=49152:
            src=root/'src'/name;assert ev.digest(src)==row['sha']
            sources[i]=src.read_text()
    lower,upper=coordinates(plan,ranks,summary)
    items=[[ranks[k],en,ru,section]for k,en,ru,section in panel if k in ranks]
    assert len(items)==len(panel)and all(t in ranks for t in targets.targets())
    values=dict(version=7,partial=False,root=plan['root'],plan=ev.INPUT,digest=checksum,
        labels=kinds,labelsUsed=dict(tally),owners=details,sources=sources,count=len(ranks),edges=sum(tally.values()),
        totalModules=len(desc),anchors=[ranks[t]for t in roster],choices=items,lower=lower,upper=upper,
        printed=typed(root/'reference/Assert7.log',ranks))
    print('trace',len(ranks),values['edges'],'sites',len(lower),len(upper),flush=True)
    with out.open('x')as output:
        output.write(first+'[');block=[];prior=False;idx=0
        def flush():
            nonlocal prior
            if prior:output.write(',')
            raw=json.dumps(block,ensure_ascii=False,separators=(',',':')).encode()
            y=gzip.compress(raw,compresslevel=5,mtime=0)
            assert gzip.decompress(y)==raw
            output.write('"'+base64.b64encode(y).decode()+'"')
            block.clear();prior=True
        with trace.open(encoding='utf-8')as f:
            for line in f:
                m,k,n,*edges=line.rstrip('\n').split('\t')
                assert ranks[n]==idx
                block.append([n,owners[m],kinds.index(k),sorted(4*ranks[x[1:]]+'BVTS'.index(x[0])for x in edges)])
                idx+=1
                if len(block)==4096:flush()
        if block:flush()
        assert idx==len(ranks)
        output.write(']'+end.replace('@PAYLOAD@',encode(values)))
    assert ev.digest(trace)==checksum
    print('HTML',out.name,out.stat().st_size,ev.digest(out),flush=True)
if __name__=='__main__':
    if len(sys.argv)!=2:raise SystemExit("build_map.py NEW-FILE.html")
    plan=ev.load(root)
    roots=ev.read(root/'checks/anchors.json')
    counts=ev.read(root/'reference/inventory.json')
    assert ev.read(root/'reference/graph.json')['inventory']==ev.digest(root/'reference/inventory.json')
    assert len(counts['windows'])==257 and len(roots)==len(set(roots))==76
    with tempfile.TemporaryDirectory(prefix='eden-reader-')as temp:
        trace=readback.unpack(ev,root,P(temp).resolve())
        build(trace,roots,counts,P(sys.argv[1]).absolute())
