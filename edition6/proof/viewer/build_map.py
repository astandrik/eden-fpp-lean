#!/usr/bin/env python3
"""Produce the self-contained v6 proof reader from the archived Lean trace."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB -S viewer/build_map.py")
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path[:0] = [str(ROOT/'checks'),str(ROOT)]
import kernel_build as core
import audit
import consume
import targets
PANEL = [
    ("EdenSix.common","All three theorems","Три теоремы вместе","18"),
    ("EdenSix.axial","Time and speed","Время и скорость","1"),
    ("EdenSix.bounds","The exact interval","Точный интервал","1"),
    ("EdenSix.strict","Decimal corollary","Строгие границы","1"),
    ("EdenSix.original_request","Original targets","Исходные цели","1"),
    ("EdenSix.lower","Lower bound","Нижняя граница","5–8"),
    ("EdenSix.upper","Upper bound","Верхняя граница","9–14"),
    ("EdenSix.million","One million steps","Миллион шагов","15–16"),
    ("EdenSix.marginals","Line and point separately","Прямая и точка отдельно","16"),
    ("EdenSix.previous_windows","Earlier windows","Прежние окна","16"),
    ("EdenSix.previous_marginals","Earlier marginals","Прежние вероятности","16"),
    ("EdenSix.tails","Eight tail estimates","Восемь хвостов","16"),
    ("EdenSix.effective","Stopping rule","Критерий остановки","17"),
    ("EdenSix.converges","Convergence","Сходимость","17"),
    ("IndependentAxis.limits","Two limits","Два предела","18"),
    ("IndependentAxis.identify","Uniqueness","Единственность","18"),
    ("IndependentAxis.pair","Shared field","Общее поле","18"),
    ("EdenTri.GridFee.all_checked","All wall comparisons","Все сравнения для стены","7.8"),
    ("EdenTri.LazyHeat.fixed_start","Initial price","Начальная цена","8"),
    ("EdenUpper1184.all_signs","All upper signs","Все верхние знаки","13.3"),
    ("Marked1184.upper_of_base","Drift to distance","От дрейфа к расстоянию","14"),
    ("EdenBands.Local.unit_price","Cost on seven edges","Цена на семи рёбрах","15"),
    ("EdenBands.price","Interval estimate","Оценка по интервалам","15.1"),
    ("EdenRect.correct","Exact recursion","Точная рекурсия","17"),
]
SPECIAL = {'AxisIndependent','AxisBounds','ArticleV6','V6Lower','V6Axial','V6Controls',
           'X6Upper','X6Route','X6Scan','X6Frame','X6Lift','X6Controls','TriLazyLower',
           'TriLazyTime','TriLazyPhysical','TriLazyCenter','TriTelescope','TriMachine',
           'TrCashLaw','SepLower','SepFinish','SepRight','SepLedger','SepMax','SepFitted',
           'SepMask','SepReach','SepScale','SepWindow','S6Checks','S6Tag','S6Tree',
           'W6GridChecks','W6RimReal','W6RimExample','W6MaskExample','W6Negative'}
TYPES = ["thm","def","nat","inductive","ctor","rec","opaque"]
def order():
    return core.load(ROOT)
def technical(owners, nodes, names, plan):
    blocked = set(core.read(ROOT/'rebuild/changes.json'))
    rows, sources = [], {}
    lookup = {x:i for i,x in enumerate(owners)}
    for i,m in enumerate(owners):
        rec=plan['modules'][m]
        f=core.loc(m,'.lean')
        hidden=f in blocked
        if not hidden:
            src=ROOT/'src'/f
            if m.startswith("AhlbergHoffman.Strict.Improvement.Obligations.EntropyTensorization"):
                banner=b"-- Eden FPP. Modified compatibility port for Lean 4.33.1. See rebuild/ATTRIBUTION.md.\n"
                payload=src.read_bytes()
                assert payload.startswith(banner) and hashlib.sha256(payload[len(banner):]).hexdigest()==rec['sha']
                hidden=True
            else:
                assert core.digest(src)==rec['sha']
            if (m in SPECIAL or m.startswith('Band'))and rec['bytes']<=32768:
                sources[i]=src.read_text()
        rows.append([m,rec['sha'],rec['bytes'],int(hidden),len(rec['checks'])])
    terms={n:i for i,n in enumerate(names)}
    items=[[n, lookup[nodes[n][0]], TYPES.index(nodes[n][1]), []]for n in names]
    return rows,sources,terms,items

def selection():
    text=(ROOT/'src/X6SheetIndex.lean').read_text()
    def table(k):
        item,=re.findall('^def '+k+r' : ℕ := (0x[0-9a-f]+)$',text,re.M)
        return int(item,16)
    keys,heights=table('keyTable'),table('limitTable')
    results=[]
    for gap in range(21):
        for u in range(11):
            for v in range(11):
                if not gap and u>v:continue
                group=(keys>>(8*(gap*121+11*u+v)))%256
                e=(heights>>(5*group))%32 if group<171 else gap
                assert gap<=e<=20 and group<=171
                results.append([gap,u,v,group,e])
    assert len(results)==2486 and {row[3]for row in results}==set(range(172))
    assert sum(row[3]==171 for row in results)==455
    assert sum((13+828*(78+d))*(13+828*78)for d,_,_,_,_ in results)==11732599498334
    return results

def numerical(terms,partial):
    lower=ROOT/'controls/signcheck/report.json'
    assert core.digest(lower)=='e79181527dafe17c55419086dbc5cc19f1ae9b8adb183c68a0883328a2e86208'
    calc=core.read(lower)['by_rectangle']
    rects=[]
    for code,row in sorted(calc.items()):
        assert re.fullmatch(r'k[0-9]{5}',code)
        d,m,n,g=int(code[1:3]),int(code[3]),int(code[4]),int(code[5])
        keys=["EdenTri.GridFee.done"+code[1:5],"EdenTri.Raw.fitted"+code[1:5],
              "EdenSix.R"+code+".complete"]
        if partial and any(key not in terms for key in keys):continue
        r=row['geometry']
        detail=[r['rays'],r['pieces'],r['right_blocks'],r['column_pairs']*2,
                r['left_canonical'],r['right_canonical'],r['left_extra'],r['right_extra']]
        rects.append([d,m,n,g,*[terms[x]for x in keys],*detail])
    grids=[]
    for d,u,v,group,e in selection():
        name=f'Serial1184.Grid.key{d:02}_{u:02}_{v:02}'
        proof=f'Signed1184.Shared.R{group}.verified' if group!=171 else 'Signed1184.Frame.empty_proof'
        if partial and (name not in terms or proof not in terms):continue
        grids.append([d,u,v,terms[name],group,e,terms[proof]])
    if not partial:
        assert len(rects)==147 and len(grids)==2486
        assert [sum(r[i] for r in rects)for i in range(7,11)]==[11741,31797,3511,45084]
    return rects,grids

def displays(directory,ids):
    expected=targets.specs()
    checklog=(directory/'AssertV6.log').read_text()
    reference=core.read(ROOT/'checks/pins.json')['roots']
    assert consume.positives(checklog,expected,reference,targets.norm)==reference
    names=[]
    for i,term in enumerate(expected):
        names.extend([term,f'V6Audit.exact{i}'])
    logs=core.reports(checklog,names)
    pairs=checklog.splitlines()
    results={}
    begin=0
    for i,term in enumerate(expected):
        end=begin
        while end<len(pairs) and not consume.QUAL.fullmatch(pairs[end]):
            end+=1
        show='\n'.join(pairs[begin:end])
        assert show.startswith(term+' ') and logs[2*i][0]==term
        results[ids[term]]=[show,logs[2*i][1]]
        begin=end+2
    assert len(results)==16 and len(pairs)==begin
    return results

def data(path, roots, plan, partial=False):
    before=core.digest(path)
    info=plan['modules']
    parsed=audit.records(path,set(info))
    anchors=roots[:]
    assert all(x in parsed for x in anchors)
    assert audit.walk(parsed,roots)==parsed.keys()
    order=sorted(parsed)
    owners=sorted({v[0] for v in parsed.values()})
    modules,sources,ids,rows=technical(owners,parsed,order,plan)
    del parsed
    tags=Counter()
    with path.open() as inp:
        for s in inp:
            m,k,n,*edges=s.rstrip('\n').split('\t')
            outgoing=rows[ids[n]][3]
            assert not outgoing
            for q in edges:
                tags[q[0]]+=1
                outgoing.append(4*ids[q[1:]]+'BVTS'.index(q[0]))
            outgoing.sort()
    assert core.digest(path)==before
    panel=[[ids[n],en,ru,section]for n,en,ru,section in PANEL if n in ids]
    lower,upper=numerical(ids,partial)
    if not partial:
        assert len(panel)==len(PANEL)
        assert all(n in ids for n in targets.specs())
        assert panel[0][0]==ids["EdenSix.common"]
    return dict(version=6,partial=partial,root=core.ROOT,plan=core.INPUT,labels=TYPES,
                digest=before,labelsUsed=dict(sorted(tags.items())),edges=sum(tags.values()),
                totalModules=len(info),owners=modules,terms=rows,sources=sources,
                anchors=[ids[n] for n in anchors],choices=panel,lower=lower,upper=upper,
                printed={} if partial else displays(path.parent,ids))

def write(page,db):
    template=(HERE/'reader.html').read_text()
    assert template.count("@PAYLOAD@")==1
    raw=json.dumps(db,separators=(',',':'),ensure_ascii=False)
    for s in '<>&\u2028\u2029':
        raw=raw.replace(s,'\\u%04x'%ord(s))
    assembled=template.replace('@PAYLOAD@',raw)
    assert assembled.count('<script>')==1 and assembled.count('</script>')==2
    assert assembled.count('<script type="application/json" id="graph">')==1
    assert not re.search(r'/Users/|/Volumes/|/private/tmp/|\.codex/|github_pat_|ghp_',assembled)
    with page.open("xb")as f:f.write(assembled.encode("utf-8"))
    print(len(db['terms']),"declarations",db['edges'],"references",len(db['owners']),"module owners")
    print(core.digest(page))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('out',type=Path,help="New HTML path outside the package")
    opts=parser.parse_args()
    page=opts.out.absolute()
    assert page.resolve()==page and not page.is_relative_to(ROOT)
    plan=order()
    graph=ROOT/'reference/audit/proof.tsv'
    report=core.read(graph.parent/'audit.json')
    assert report['graph']['input']==core.digest(graph)
    seeds=re.findall(r'(?m)^#print axioms (\S+)',(ROOT/'checks/TraceV6.lean').read_text())
    result=audit.check_graph(graph,set(plan['modules']),seeds)
    assert result=={k:v for k,v in report['graph'].items() if k!='bindings'}
    write(page,data(graph,seeds,plan))
if __name__=="__main__":
    main()
