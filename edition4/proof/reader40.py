"""Build the offline bilingual proof map, starting at the checked theorem names."""
from pathlib import Path as P
import sys,hashlib,json,zipfile,re
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
D=P(__file__).resolve().parent
def sha(x):return hashlib.sha256(x).hexdigest()
links=[
 ('Все результаты','All results','EdenForty.common'),
 ('Предел','Limit','EdenForty.two_fifths_limit'),
 ('Точные дроби','Exact endpoints','EdenForty.sharper_limit'),
 ('Пространство весов','Product law','IndependentAxis.law'),
 ('Время до точки','Passage time','IndependentAxis.passage'),
 ('Рост второго момента','Second moment','EdenForty.flat_sq_sharp01'),
 ('Потенциал','Potential','EdenForty.Mixture.drift'),
 ('Концы','Ends','EdenForty.ends40'),
 ('17 срезов','17 planes','EdenForty.Packed.verified01'),
 ('Округление','Rounding','EdenForty.Packed.accepted01_sound'),
 ('Пять планов','Five plans','EdenForty.Packed.allPriced01'),
 ('Совмещение 13 срезов','Aligning 13 planes','EdenPrice.certified_of_spread_numbers'),
 ('Прямая и точка','Line and point','EdenV4.window'),
 ('При n = 10⁶','At n = 10⁶','EdenForty.million'),
 ('Односторонние оценки','One-sided tails','EdenForty.separate_tails'),
 ('Отдельные интервалы','Individual windows','EdenForty.separate_windows'),
 ('Почти верный предел','Almost sure limit','IndependentAxis.limits'),
 ('Верхняя граница','Upper bound','Eden897.upper')]
def make(g,base,tab,orders,paths,anchors,template,complete):
    assert sha(base.read_bytes())=='28ea851f2f1513828c91ecd7d7d5ade94677ee8fd07535c75444a97e1cc178e6'
    with zipfile.ZipFile(base)as z:
        old=z.read('eden-fpp-v4/eden-v4-map.html').decode()
    prior=json.loads(old.split('const DB=',1)[1].split(';\nconst {rows,',1)[0])
    assert prior['verified'] and len(prior['high'])==21
    source={};hashes={}
    for i,name in enumerate(prior['modules']):
        source[name]=prior['src'].get(str(i))
        hashes[name]=prior['hashes'][str(i)]
        if source[name]:assert sha(source[name].encode())==hashes[name]
    for n,p in paths.items():
        s=p.read_bytes()
        h=sha(s)
        assert n not in hashes and h==orders[n]['sha']
        hashes[n]=h
        if len(s)<96000 and max(map(len,s.splitlines()))<2100:
            source[n]=s.decode()
    data=g.parse(tab,set(hashes))
    names=sorted(data)
    ids={s:i for i,s in enumerate(names)}
    modules=sorted({v[0]for v in data.values()})
    mi={s:i for i,s in enumerate(modules)}
    rows=[[k,mi[data[k][0]],data[k][1],[[ids[n],t]for n,t in sorted(data[k][2].items())]]for k in names]
    points=[[r,e,ids[q]]for r,e,q in links if q in ids]
    groups=[[dict(node=f'EdenForty.Packed.exactRows{i:02}',label=str(i),rows=3*(133+i))for i in range(17)],
            [dict(node='EdenPrice.numbers'+k,label=l,masks=m,lanes=u)for k,l,m,u in
                [('0','0',1381,28104),('1','1',2231,29439),('2','2',2565,30339),
                 ('3','3',2825,31006),('Spread','4–16',3529,34432)]],
            [dict(node=f'Arithmetic897.batch{i}',label=str(i),count=a['count'],zero=a['zero'])for i,a in enumerate(prior['high'])]]
    if complete:
        assert len(points)==len(links),[q for _,_,q in links if q not in ids]
        assert all(v['node']in ids for w in groups for v in w)
        assert sum(v['count']for v in groups[2])==32405184
    blob=dict(rows=rows,modules=modules,quick=points,groups=groups,stats=g.digest(data,data),
        anchors=[ids[n]for n in anchors],src={i:source[n]for i,n in enumerate(modules)if source.get(n)},
        hashes={i:hashes[n] for i,n in enumerate(modules)},verified=complete)
    assert all(set(g.walk(data,n))<=ids.keys()for n in anchors)
    assert set(ids)==set().union(*(set(g.walk(data,n))for n in anchors))
    body=json.dumps(blob,separators=(',',':'),ensure_ascii=False)
    for c in '<>&\u2028\u2029':body=body.replace(c,'\\u%04x'%ord(c))
    page=template.read_text()
    assert page.count('%%PAYLOAD%%')==1
    page=page.replace('%%PAYLOAD%%',body)
    assert not re.search(r'/Users/|/Volumes/|/private/tmp/|\.codex/|github_pat_|ghp_',page)
    return page,blob['stats']
def create():
    sys.path.insert(0,str(D))
    import inspect_record as readback,topology40 as z
    readback.validate()
    import graph as g
    spec=json.loads((D/'catalog.json').read_bytes())['modules']
    data,tally=make(g,D/'base/foundation.zip',D/'reference/audit/proof.tsv',
        spec,{k:D/'src'/(k+'.lean')for k in spec},z.roots,D/'reader40.html.in',True)
    assert tally==json.loads((D/'reference/audit/dependencies.json').read_bytes())['total']
    return data
if __name__=='__main__':
    f=P(sys.argv[1]);s=create()
    if f.exists():assert f.read_text()==s
    else:
        with f.open('x')as h:h.write(s)
    print('PASS',sha(f.read_bytes()))
