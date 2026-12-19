#!/usr/bin/env python3
"""Recompute all separated signs from the Lean sources with exact scalar arithmetic."""
import argparse
from array import array
from collections import Counter
import json
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import time

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3 -IB -S check.py SOURCE_DIR")
here = Path(__file__).resolve().parent
sys.path.insert(0, str(here))
from lean_inputs import K, KEYS, N, Source, groups, name, raw_matrix, sha
from receipt import Panel, count_pairs, inventory

SECTIONS = ['left', 'right', 'zero', 'first', 'second']
SAMPLES = [(0,0,0), (0,1,2), (16,0,2)]


def stream(p, include_inactive):
    assert array('q').itemsize == 8 and array('H').itemsize == 2
    b = p.src
    header = struct.pack('<8q', 6116024, 1, *p.key, p.group, len(p.cuts), int(include_inactive))
    body = [header]
    body.extend(array('q', row).tobytes() for row in b.basis)
    body.extend(x.tobytes() for x in [b.head, b.height, *p.supply])
    body.extend(p.masks)
    body.append(p.labels.tobytes())
    body.extend(w.tobytes() for w in p.raw)
    body.extend(w.tobytes() for w in p.cuts)
    return b''.join(body)


def invoke(binary, p, include_inactive):
    return subprocess.run([str(binary)], input=stream(p,include_inactive),
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=False)


def value(p, section, pos, i):
    """Independently recompute an extremizing entry with unbounded scalar integers."""
    z, t = divmod(pos, 312)
    label = p.labels[pos]
    if section == 'left':
        assert 0 <= i < len(p.cuts)
    elif section in ('right', 'zero'):
        assert 0 <= i < len(p.raw) and bool(label) == (section == 'right')
    else:
        assert i == label-1
    def bill(side):
        summand = sum(w*p.supply[side][(z+14+dy)*4+c] for dy,c,w in p.src.active[t])
        return (p.src.head[pos] + summand//K)//2048
    def moment(row, gap):
        total = 0
        for dy, c, weight in p.src.active[t]:
            y = z - 54 + dy
            if y <= 39:
                total += weight * row[4*max(0, y+29+gap)+c]
        return total
    if section == 'left':
        cut = p.cuts[i]
        return cut[-2]*p.src.height[pos]+cut[-1]*bill(0)-moment(cut,p.key[0])
    line = p.cuts[label-1] if label else None
    if section == 'first':
        return bill(1) - (line[-2] if label else 0)
    if section == 'second':
        return p.src.height[pos] - (line[-1] if label else 0)
    return K*(1024+(line[i] if label else 0)) - moment(p.raw[i],0)


def audit(binary, p, inactive):
    run = invoke(binary,p,inactive)
    if run.returncode not in (0,2):
        raise RuntimeError(f'{p.tag} scanner returned {run.returncode}, {run.stderr.decode()}')
    data = json.loads(run.stdout)
    assert tuple(data.pop(j) for j in 'dmng') == (*p.key,p.group)
    assert set(data) == {k+str(v) for k in SECTIONS for v in range(3)}
    counts = Counter((k, bool(q)) for k,q in zip(p.masks[1],p.labels))
    for key, stat in data.items():
        section, kind = key[:-1], int(key[-1])
        count, negative, smallest, pos, i = stat
        if kind == 0 and not inactive:
            expected = 0
        elif section == 'left':
            expected = p.masks[0].count(kind) * len(p.cuts)
        elif section in ('right', 'zero'):
            expected = counts[kind,section == 'right'] * p.width
        else:
            expected = p.masks[1].count(kind)
        assert count == expected and 0 <= negative <= count, (p.tag, key, count, expected)
        if count:
            assert 0 <= pos < N and p.masks[int(section != 'left')][pos] == kind
            assert value(p,section,pos,i) == smallest and (negative > 0) == (smallest < 0)
        else:
            assert stat == [0,0,0,-1,-1]
        if kind and negative:
            raise ArithmeticError(f'{p.tag} {key} at position {pos}, index {i} has slack {smallest}')
    assert run.returncode == 0 and not run.stderr
    return data


def controls(binary, p):
    """Perturb in-memory inputs only. Every test requires the appropriate rejection."""
    failures = []
    row = p.raw[0]
    try:
        p.raw[0] = array('q', [2*K-1]) * 276
        ans = invoke(binary,p,False)
        assert ans.returncode == 2
        stats = json.loads(ans.stdout)
        assert stats['right1'][1] + stats['zero1'][1] > 0
        failures.append('inflated contact row')
    finally:
        p.raw[0] = row
    cut = p.cuts[0]
    try:
        p.cuts[0] = array('q', [(1<<63)-1])*p.width + cut[-2:]
        ans = invoke(binary,p,False)
        assert ans.returncode == 2 and json.loads(ans.stdout)['left1'][1] > 0
        failures.append('excessive left coefficient')
        p.cuts[0] = array('q',cut)
        p.cuts[0][-2] = 2*K-1
        ans = invoke(binary,p,False)
        assert ans.returncode == 2 and json.loads(ans.stdout)['first1'][1] > 0
        failures.append('excessive selected payment')
    finally:
        p.cuts[0] = cut
    off = p.masks[1].index(0)
    old = p.masks[1]
    try:
        p.masks[1] = old[:off]+b'\1'+old[off+1:]
        ans = invoke(binary,p,False)
        assert ans.returncode == 3 and b'mask disagreement' in ans.stderr
        failures.append('activated forbidden position')
    finally:
        p.masks[1] = old
    assert p.labels[off] == 0
    try:
        p.labels[off] = 1
        ans = invoke(binary,p,False)
        assert ans.returncode == 3 and b'inactive selection' in ans.stderr
        failures.append('ray at an inactive position')
    finally:
        p.labels[off] = 0
    return failures


def summarize(results):
    counts = Counter()
    stats = {}
    for key in sorted(results):
        block = results[key]
        counts.update(block['geometry'])
        for field, (num, neg, val, position, col) in block['signs'].items():
            stat = stats.setdefault(field, dict(count=0, negatives=0, minimum=None))
            stat['count'] += num
            stat['negatives'] += neg
            if num and (stat['minimum'] is None or stat['minimum']['value'] > val):
                z,t = divmod(position,312)
                stat['minimum'] = dict(value=val, case=key, profile=t, height=z-54, index=col)
    return dict(counts), stats


def check(opts):
    start = time.monotonic()
    src = Source(opts.source)
    inventory(src)
    requested = SAMPLES if opts.sample else KEYS
    results = {}
    pairs = Counter()
    tested = []
    with tempfile.TemporaryDirectory(prefix='eden-check-') as temporary:
        binary = Path(temporary)/'signs'
        flags = ['-std=c++17','-O3','-Wall','-Wextra','-Werror']
        if opts.sanitize:
            flags.extend(['-fsanitize=undefined','-fno-sanitize-recover=all'])
        subprocess.run([opts.cxx,*flags,str(here/'signs.cpp'),'-o',str(binary)],check=True)
        for index, key in enumerate(requested, 1):
            raw = raw_matrix(src.read('S6Raw'+name(key)),key)
            cases = [Panel(src,key,g,raw) for g in groups(key)]
            pairs.update(count_pairs(cases))
            for p in cases:
                assert p.tag not in results
                if opts.controls and p.tag == 'k00000':
                    tested = controls(binary,p)
                stat = audit(binary,p,opts.include_inactive)
                results[p.tag] = dict(geometry=p.parts, signs=stat)
            if opts.verbose and (index==1 or index%8==0 or index==len(requested)):
                print(f'{index}/{len(requested)} centres, {len(results)} rectangles, '
                      f'{time.monotonic()-start:.2f} s',file=sys.stderr,flush=True)
    root = src.root()
    if opts.expected_sources and root != opts.expected_sources:
        raise ValueError(f'Unexpected source digest {root}')
    counts,stats = summarize(results)
    assert len(results) == (4 if opts.sample else 147)
    assert not opts.controls or len(tested) == 5
    assert pairs['tested_distinct']+pairs['inactive_distinct'] == len(requested)*N*N
    assert pairs['canonical_distinct']+pairs['extra_distinct'] == pairs['tested_distinct']
    active = sum(v['count'] for k,v in stats.items() if k[-1] != '0')
    off = sum(v['count'] for k,v in stats.items() if k[-1] == '0')
    summary = dict(mode='sample' if opts.sample else 'complete', fee=1024, source_root=root,
                   sources=len(src.hashes), centres=len(requested), rectangles=len(results),
                   controls=tested, active_signs=active, diagnostic_signs=off, counts=counts,
                   pairs=dict(pairs), statistics=stats)
    report = dict(summary=summary, source_files=src.hashes, by_rectangle=results,
                  verifier={f:sha((here/f).read_bytes()) for f in
                            ['check.py','lean_inputs.py','receipt.py','signs.cpp']})
    if opts.output:
        data = (json.dumps(report, sort_keys=True, indent=1)+'\n').encode()
        dest = Path(opts.output)
        if not dest.exists():
            with dest.open('xb') as f:
                f.write(data)
        if dest.read_bytes()!=data:
            raise ValueError('Output exists with different content')
        print('report_sha256',sha(data),file=sys.stderr)
    print(json.dumps(summary,sort_keys=True,indent=1))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',help='directory containing the flat Lean sources')
    parser.add_argument('--sample',action='store_true',help='four trial rectangles only')
    parser.add_argument('--controls',action='store_true',help='exercise five rejection tests')
    parser.add_argument('--include-inactive',action='store_true',
                        help='count inactive signs for diagnosis without enforcing them')
    parser.add_argument('--expected-sources',help='require this SHA-256 source root')
    parser.add_argument('--output',help='write or compare the deterministic detailed JSON')
    parser.add_argument('--verbose',action='store_true',help='report progress to stderr')
    parser.add_argument('--sanitize',action='store_true',help='enable undefined behavior checks')
    parser.add_argument('--cxx',default='c++',help='command for a C++17 compiler with 128-bit integers')
    check(parser.parse_args())
