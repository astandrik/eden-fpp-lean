"""Build the standalone bilingual v5 viewer from a local Lean expression graph.
Run with python3.12 -IB. No compilation, browser, remote service, or third-party packages.
"""
import argparse
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit('use python3.12 -IB')
HERE = Path(__file__).resolve().parent
POLICY_SHA = '24dd94903c4bd7efb73843c8bd04089e264d80e6f428ab47da01637a15c43ffe'
ROUTE_SHA = 'ea4963a630a59d75de48f6912b053bee73520e1a23301d65f15d477d4009efbc'


def require(test, why):
    if not test:
        raise ValueError(why)


def sha(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()


require(sha(HERE / 'source_policy.json') == POLICY_SHA, 'changed exclusion policy')
require(sha(HERE / 'reach_v5.py') == ROUTE_SHA, 'changed route checker')
sys.path.insert(0, str(HERE))
import reach_v5 as reach

LINKS = [
 ('Общая теорема', 'Joint statement', 'EdenFive.common'),
 ('Две строгие границы', 'Strict interval', 'EdenFive.bounds'),
 ('Предел для №11505 и №12926', 'Limit for #11505 and #12926', 'EdenFive.requested_limit'),
 ('Усиленный предел и скорость', 'Sharper limit and speed', 'EdenFive.sharper_limit'),
 ('Нижняя граница v5', 'Lower bound in v5', 'EdenFive.lower'),
 ('Следствие №11505', 'Corollary #11505', 'EdenFive.lower11505'),
 ('Точная верхняя дробь', 'Exact upper fraction', 'EdenFive.upper'),
 ('Округление №12926', 'Rounding #12926', 'EdenFive.upper12926'),
 ('Миллион шагов', 'One million steps', 'EdenFive.million'),
 ('Четыре хвоста', 'Four tails', 'EdenFive.separate_tails'),
 ('Отдельные вероятности', 'Marginal probabilities', 'EdenFive.separate_windows'),
 ('Точность прямоугольников', 'Rectangle accuracy', 'EdenFive.effective'),
 ('Сходимость прямоугольников', 'Rectangle convergence', 'EdenFive.converges'),
 ('Все нижние таблицы', 'Lower tables', 'EdenForty.Packed.verified01'),
 ('Точность строк', 'Exact rows', 'EdenForty.Packed.allExact01'),
 ('Оценки по планам', 'Plan estimates', 'EdenForty.Packed.allPriced01'),
 ('Перенос №12926', 'Upper bridge', 'Eden897.upper'),
 ('Два вида сходимости', 'Two modes of convergence', 'IndependentAxis.limits'),
 ('Единая константа', 'Same constant', 'IndependentAxis.identify'),
 ('Среднее', 'Mean', 'IndependentAxis.raw_mean'),
 ('Общая мера', 'Shared law', 'IndependentAxis.pair'),
 ('Рекурсия', 'Recursion', 'EdenRect.correct'),
 ('Явная ошибка', 'Explicit error', 'EdenRect.effective'),
 ('Исчерпание', 'Exhaustion', 'EdenRect.converges'),
]
require([x[2] for x in LINKS] == reach.ROOTS and len(reach.PUBLIC) == 13, 'root set drift')
SMALL_BYTES = 16384
MAX_WIDTH = 880
SHARED = 'EdenForty.Packed.Band.'
NO_EMBED = json.loads((HERE / 'source_policy.json').read_bytes())
EXCLUDED = set(NO_EMBED['omitted'])
PORTS = set(NO_EMBED['ports'])
BLOCKED = set(NO_EMBED['forbidden_digests'])
require(len(EXCLUDED) == 100 and len(PORTS) == 5, 'source policy')


def modules(src):
    require(src.is_dir() and not src.is_symlink(), 'the Lean source directory must exist')
    files = {}
    for p in sorted(src.rglob('*.lean')):
        token = p.relative_to(src).with_suffix('').parts
        require(p.is_file() and not p.is_symlink() and p.resolve().is_relative_to(src.resolve())
                and all(re.fullmatch(r'[a-zA-Z_][a-zA-Z_0-9]*', k) for k in token), 'unexpected module path')
        name = '.'.join(token)
        require(name not in files, 'module name collision')
        files[name] = p
    require(EXCLUDED | PORTS <= {p.relative_to(src).as_posix() for p in files.values()},
            'use the complete reconstructed work/src tree')
    return files


def read_sources(files, names):
    hashes, kinds, bodies = [], [], {}
    for i, n in enumerate(names):
        p = files[n]
        file = n.replace('.', '/') + '.lean'
        digest = sha(p)
        hashes.append(digest)
        if file in EXCLUDED:
            kind = 'rebuilt'
        elif file in PORTS or digest in BLOCKED:
            kind = 'licensed'
        elif p.stat().st_size > SMALL_BYTES:
            kind = 'large'
        else:
            data = p.read_bytes()
            require(hashlib.sha256(data).hexdigest() == digest, 'input file changed')
            text = data.decode('utf-8')
            if max(map(len, text.splitlines()), default=0) > MAX_WIDTH:
                kind = 'wide'
            elif re.search(r'Copyright \(c\)|SPDX-License-Identifier|Released under Apache', text):
                kind = 'licensed'
            else:
                kind = 'short'
                bodies[i] = text
        kinds.append(kind)
    require('ArticleV5' in names and names.index('ArticleV5') in bodies, 'ArticleV5 source unavailable')
    return hashes, kinds, bodies


def numerical(files):
    def source(n):
        return files[n].read_text()
    src = source('ArticleV5')
    headers = re.findall(r'(?ms)^theorem (\w+)(.*?)\s*:=',src)
    signatures = {k:hashlib.sha256(''.join(t.split()).encode()).hexdigest() for k,t in headers}
    require(len(headers) == 13 and signatures == NO_EMBED['signatures'], 'v5 theorem signature mismatch')
    require(set(re.findall(r'(?m)^#print axioms (\S+)$', src)) == set(reach.PUBLIC), 'public declaration drift')
    targets = ['400234241705', '400234239066', '24395186016480318590202839368', '409916939894',
               '41491965/100', '99998854/100000000', '1 - 145/10^57', '16*(r+1)*4^r',
               '395000', '418000', '389600', '425250', '8000000 * ((8/7)/2^50)',
               '(1501/1000)/2^17', '8000000 * ((10/7)/2^208)', '(10/7)/2^183']
    require(all(t in src for t in targets), 'ArticleV5 numerical targets changed')
    required_budget = ['(L := 98000000000)', '(s := 1/26760)', '(B := 576902)', '(1/1000799917193443)']
    require(all(z in source('V5Budget') for z in required_budget), 'G01 budget')
    require('2^72 * matrixZ01' in source('Planes01') and 'Finset.range 399' in source('PriceEvaluation'),
            'G01 scale or width')
    dims = re.findall(r'(?m)^  r(\d+) : ∀ i < (\d+), ', source('Joined01'))
    require([(int(g), int(w)) for g, w in dims] == [(d, 399+3*d) for d in range(17)], 'G01 slices')
    slices, plans, upper = [], [], []
    for d in range(17):
        band = d >= 4
        owner = 'BandShared' if band else f'AllRows{d:02}'
        node = (SHARED if band else 'EdenForty.Packed.') + f'exactRows{d:02}'
        width = 399 + 3*d
        require(f'theorem exactRows{d:02} : ∀ i < {width},' in source(owner), owner)
        slices.append(dict(node=node, label=str(d), owner=owner, rows=width, band=band))
    require(sum(g['rows']*399 for g in slices) == 2869209, 'G01 cell total')
    for j in ('0','1','2','3','Spread'):
        module = 'SpreadPlan01' if j == 'Spread' else 'PricePlan' + j
        txt = source(module)
        expected = re.findall(r'(?m)^theorem \w+_count : \w+\.length = (\d+) := by decide \+kernel$', txt)
        slots = re.findall(r'\((\d+),(\d+),(\d+),(0x[0-9a-f]+)\)', txt)
        require(expected == [str(len(slots))] and len(set(slots)) == len(slots), module)
        masks = [int(a[-1], 16) for a in slots]
        require(all(m == (1 << 156)-1 for m in masks), 'plan mask')
        jobs = int(expected[0])
        claims = certs = 0
        for name in sorted(files):
            if name.startswith('PriceArithmetic' + j + 'G'):
                doc = source(name)
                claims += len(re.findall(r'(?m)^private theorem \w+_ok\s*:', doc))
                certs += len(re.findall(r'(?m)^private theorem packetCert_\w+\s*:', doc))
        owner = 'PriceNumbers' + j
        require('theorem numbers' + j + ' :' in source(owner), owner)
        plans.append(dict(node='EdenPrice.numbers' + j, label='4–16' if j == 'Spread' else j,
                          owner=owner, jobs=jobs, cells=sum(x.bit_count() for x in masks),
                          claims=claims, packets=certs))
    require([g['jobs'] for g in plans] == [741,1100,1255,1538,1777], 'price jobs')
    require([g['claims'] for g in plans] == [186,275,314,385,445], 'price groups')
    require([g['packets'] for g in plans] == [0,0,0,0,112], 'price packets')
    require(sum(g['cells'] for g in plans) == 1000116, 'mask positions')
    for d in range(21):
        owner = 'MoreGap' + str(d)
        batches = re.findall(r'(?m)^theorem batch(\d+)_(\d+) : batch (\d+) (\d+) = true', source(owner))
        require([tuple(map(int,g)) for g in batches] == [(d,u,d,u) for u in range(8)], owner)
        upper.append(dict(node='Arithmetic897.batch'+str(d), label=str(d), owner=owner, count=8,
                          masks=64, cells=141*(141+3*d)*64))
    require(sum(g['cells'] for g in upper) == 32405184, 'upper cell total')
    return [slices, plans, upper]


def selector_paths(nodes, groups):
    lower = reach.bfs(nodes, 'EdenFive.lower')
    upper = reach.bfs(nodes, 'EdenFive.upper')
    exact = reach.bfs(nodes, 'EdenForty.Packed.allExact01')
    estimated = reach.bfs(nodes, 'EdenForty.Packed.allPriced01')
    for family, selectors in enumerate(groups):
        for j, group in enumerate(selectors):
            n = group['node']
            require(n in (upper if family == 2 else lower) and nodes[n][0:2] == (group['owner'],'thm'),
                    'selector has no proof-body route: ' + n)
            seen = reach.bfs(nodes, n)
            if family == 0:
                require(n in exact, 'row theorem missing')
                if j < 4:
                    actual = {t for t in seen if nodes[t][0].startswith(f'CheckGap{j:02}At')
                              and t.endswith('_ok') and nodes[t][1] == 'thm'}
                    require(len(actual) == [69,69,69,72][j], 'direct row checks: ' + n)
                else:
                    require(SHARED+'fromFans' in seen, 'shared-band path: ' + n)
            elif family == 1:
                require(n in estimated, 'price theorem missing')
                auth = [t for t in seen if nodes[t][0].startswith('PriceArithmetic') and nodes[t][1] == 'thm']
                require(sum(t.endswith('_ok') for t in auth) == group['claims'], 'price path: ' + n)
                require(sum(bool(re.search(r'\.packetCert_\w+$', t)) for t in auth) == group['packets'], 'packet path: ' + n)
            else:
                require(all(n+'_'+str(u) in seen for u in range(8)), 'mask path: ' + n)
    return 43


def inspected(src, graph, files, groups):
    require(graph.is_file() and not graph.is_symlink(), 'provide a regular proof.tsv')
    before = sha(graph)
    nodes = reach.parse(graph, set(files))
    require(not any(name.startswith('Preview.') for name in nodes), 'sample nodes in proof.tsv')
    data = reach.inventory(nodes, src, set(files))
    stats = reach.validate(nodes, data)
    cuts = reach.control(nodes, data)
    require(reach.validate(nodes, data) == stats and len(cuts) == 8, 'route control')
    require(selector_paths(nodes, groups) == 43 and sha(graph) == before, 'changed graph')
    return nodes, before, stats[0]


def make_index(files, nodes, groups, graph_hash, counts, preview=False):
    names = sorted(nodes)
    mods = sorted({v[0] for v in nodes.values()})
    indexes = {n:i for i,n in enumerate(names)}
    mid = {n:i for i,n in enumerate(mods)}
    require(len(indexes) == len(nodes) and (preview == (graph_hash is None)), 'incomplete graph header')
    hashes, kinds, short = read_sources(files, mods)
    links = [[r,e,indexes[k]] for r,e,k in LINKS]
    anchors = [q[2] for q in links]
    rows = [[n,mid[nodes[n][0]],nodes[n][1],[[indexes[k], tag] for k,tag in sorted(nodes[n][2].items())]]
            for n in names]
    count = Counter(k for _,_,d in nodes.values() for k in d.values())
    stats = dict(modules=len(mods), edges=sum(count.values()), nodes=len(nodes), kinds=dict(sorted(count.items())),
                 sha256=graph_hash, embedded=len(short), counts=[counts[k] for k in reach.ROOTS])
    return dict(rows=rows,modules=mods,quick=links,stats=stats,src=short,hashes=hashes,
                kinds=kinds,anchors=anchors,groups=groups,preview=preview)


def render(db):
    page = (HERE/'reader.html.in').read_text()
    token = '%%PAYLOAD%%'
    require(page.count(token) == 1, 'invalid template')
    body = json.dumps(db, separators=(',',':'), ensure_ascii=False)
    for c in '<>&\u2028\u2029':
        body = body.replace(c, '\\u%04x' % ord(c))
    page = page.replace(token,body)
    require(page.count('<script>') == page.count('</script>') == 1, 'script boundary')
    require(not re.search(r'/Users/|/Volumes/|/private/tmp/|\.codex/|github_pat_|ghp_', page),
            'local path or credential found in embedded content')
    return page.encode('utf-8')


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    for flag in ('src','graph','out'):
        ap.add_argument('--' + flag, type=Path, required=True)
    args = ap.parse_args()
    files = modules(args.src)
    groups = numerical(files)
    nodes, graph_hash, counts = inspected(args.src, args.graph, files, groups)
    page = render(make_index(files, nodes, groups, graph_hash, counts))
    require(not args.out.is_symlink() and args.out.suffix.lower()=='.html', 'expected an HTML output')
    if args.out.exists():
        require(args.out.read_bytes() == page, 'existing output differs, choose a fresh output path')
    else:
        with args.out.open('xb') as f:
            f.write(page)
    print('Mapped', len(nodes), 'declarations and', sum(len(v[2]) for v in nodes.values()), 'edges.')
    print('SHA-256', hashlib.sha256(page).hexdigest())


if __name__=='__main__':
    try:
        main()
    except (AssertionError, ValueError, KeyError, IndexError, OSError) as exc:
        raise SystemExit('proof map rejected its inputs: '+str(exc))
