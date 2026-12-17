"""Recompute the exact upper witness of Left to Solve #12926. Python 3.12 -IB."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.version_info[:2] == (3, 12)):
    raise SystemExit('Use python3.12 -IB without -O.')

HERE = Path(__file__).resolve().parent
REF = HERE / 'reference'
PIN = '080b1a4ed69f8b1188de5890f33208090f38f597'
CHECKS = {
    'upper_inputs.py': '2559ec36a0fc4e4c2bf410745a90831eeae40b55e56071154578a1f3bea6264d',
    'upper_direct.py': '31b40cc5d0bfcf42d60d83621496cccc4629385f79683791e6a187476d18843d',
}
ORIGINAL = {
    'inputs': '911e997faefec784cdd7b9b9070c820cbf42b028cc8a8458737a6584514de933',
    'operators': 'fa242985e646be76511b2dd412e7427a31f6f6b778a67a1f25211bf5dd97140b',
}
DIRECT_BODY = '7017ecfbc37a9c1aed4f95b4a18a8e48820486a1138343c7ef36a2ba8e490bcc'
REFERENCE = 'd14226037be86ca2e224502455076befdb9ccf19c1fbc3b4201e4c3493af1411'
EXPECTED = '8b811d9d1f81d74c9f8d83cc26af3f47626281e26b5da92d0d2681f43a3b5d0e'
WITNESS = 'b3a92e82a843c914e7b76db73bc2f6a40da58ac081230ba3867e53305143959b'
SAMPLES = [(0,0,0), (0,0,7), (3,0,0), (9,4,4), (16,7,7)]


def require(test, reason):
    if not test:
        raise ValueError(reason)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load_inputs(folder, witness):
    for key, expected in CHECKS.items():
        f = HERE / key
        require(f.is_file() and not f.is_symlink(), 'missing checker module ' + key)
        raw = f.read_bytes()
        require(sha(raw) == expected, 'changed checker module ' + key)
        if key == 'upper_direct.py':
            require(sha(raw[raw.index(b'def add_to'):]) == DIRECT_BODY, 'direct arithmetic drift')
    sys.path.insert(0, str(HERE))
    import upper_inputs as a
    require(Path(a.__file__).resolve() == HERE / 'upper_inputs.py', 'unexpected input loader')
    a.load(folder)
    if witness:
        data = json.loads(a.checked_file(witness, 73062, WITNESS))
        require(data == {'coefficients':a.c, 'transfers':a.R}, 'shift or transfer mismatch')
    import upper_direct as v
    require(Path(v.__file__).resolve() == HERE / 'upper_direct.py', 'unexpected operators')
    return a, v


def without_timing(record):
    return {k:t for k,t in record.items() if k not in ('seconds','cpu')}


def summarize(gaps, unit):
    require([row['gap'] for row in gaps] == list(range(20)), 'incomplete gap set')
    result = {k:sum(r[k] for r in gaps) for k in ('cases','zero','count')}
    result.update(max_positive=max(r['max_positive'] for r in gaps),
                  absface=max(r['absface'] for r in gaps),
                  min_positive=min(r['min_positive'] for r in gaps),
                  min_at=min((r['min_positive'],r['min_at']) for r in gaps)[1],
                  unit=unit,
                  digests_sha256=sha(b''.join(bytes.fromhex(r['sha256']) for r in gaps)),
                  per_gap_sha256={str(r['gap']):r['sha256'] for r in gaps})
    require(result['digests_sha256'] == EXPECTED, 'combined contact digest mismatch')
    require((result['cases'], result['count'], result['zero']) == (1196,49772736,24696936),
            'unexpected contact inventory')
    return result


def references(a):
    entries = ['full.json', 'receipts/inputs.json', *(f'receipts/gap{d:02}.json' for d in range(20))]
    fingerprint = hashlib.sha256()
    complete = {}
    require(not REF.is_symlink() and not (REF/'receipts').is_symlink(), 'symlinked reference directory')
    for key in sorted(entries):
        p = REF/key
        require(p.is_file() and not p.is_symlink() and p.stat().st_size < 65536, 'missing or invalid ' + key)
        raw = p.read_bytes()
        fingerprint.update(key.encode() + b'\0' + hashlib.sha256(raw).digest())
        complete[key] = json.loads(raw)
    require(fingerprint.hexdigest() == REFERENCE, 'reference receipt drift')
    bind = complete['receipts/inputs.json']
    require(all(bind[k] == n for k,n in ORIGINAL.items()) and bind['source'] == a.source_sha,
            'reference input identity')
    gaps = [without_timing(complete[f'receipts/gap{d:02}.json']) for d in range(20)]
    for d,r in enumerate(gaps):
        pairs = [[u,w] for u in range(8) for w in range(8)
                 if (d == 0 and u <= w) or 1 <= d <= 18 or (d == 19 and u == 0)]
        blocks = r['blocks']
        require([b['masks'] for b in blocks] == pairs and r['cases'] == len(pairs), 'coverage')
        require(all(b['count'] == 204**2 and 0 <= b['zero'] <= b['count'] for b in blocks), 'block size')
        require(all(r[k] == sum(b[k] for b in blocks) for k in ('count','zero')), 'gap size')
    summary = without_timing(complete['full.json'])
    require(summarize(gaps,a.unit) == summary, 'inconsistent historical summary')
    return gaps, summary


def group(v, d, expected):
    # Reference data are used only after this gap has been computed from scratch.
    seen = without_timing(v.run_gap(d))
    require(seen == expected, f'gap {d} differs from its original receipt')
    print('gap',d,'blocks',seen['cases'],'contacts',seen['count'],'zeros',seen['zero'],
          'sha256',seen['sha256'],flush=True)
    return seen


def calculate(v, mode, refs, expected):
    if mode == 'inputs':
        return dict(recomputed_blocks=0, recomputed_contacts=0)
    require(v.warm() == 8*204, 'incomplete exterior images')
    if mode == 'mini':
        samples = []
        for d,u,w in SAMPLES:
            h = hashlib.sha256()
            block = v.scan(d,u,w,h)
            check, = [b for b in refs[d]['blocks'] if b['masks'] == [u,w]]
            require(block == check, f'mini block mismatch at {(d,u,w)}')
            samples.append(dict(gap=d,masks=[u,w],sha256=h.hexdigest()))
        last = group(v, 19, refs[19])
        count = last['cases'] + len(samples)
        require(count == 13, 'pilot coverage')
        return dict(recomputed_blocks=count, recomputed_contacts=count*204**2,
                    sample_digests=samples, gap19_sha256=last['sha256'])
    require(mode == 'full', 'unknown mode')
    gaps = [group(v,d,refs[d]) for d in range(20)]
    result = summarize(gaps, v.unit)
    require(result == expected, 'full numerical summary mismatch')
    return dict(recomputed_blocks=result['cases'],recomputed_contacts=result['count'],
                recomputed_zeros=result['zero'],recomputed_positive=result['count']-result['zero'],
                recomputed_negative=0,summary=result)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('mode', choices=['inputs','mini','full'])
    cli.add_argument('--source', type=Path, required=True, help='directory with README.md, claim.json and run.py')
    cli.add_argument('--witness', type=Path, help='optional Eden v5 rebuild/witness.json')
    cli.add_argument('--out', type=Path, help='new output JSON; an existing file is never overwritten')
    args = cli.parse_args()
    if args.out:
        require(not args.out.exists() and not args.out.is_symlink() and args.out.parent.is_dir(),
                'choose a new output in an existing directory')
    a,v = load_inputs(args.source, args.witness)
    refs, expected = references(a)
    conditions = v.conditions()
    print('Pinned input hashes and labels agree. Optional v5 witness comparison:',
          '8 shifts and 2215 transfers matched' if args.witness else 'omitted',flush=True)
    result = calculate(v,args.mode,refs,expected)
    output = dict(candidate=12926,commit=PIN,mode=args.mode,source_sha256=a.source_sha,
                  reference_sha256=REFERENCE,checker_sha256=CHECKS,main_sha256=sha(Path(__file__).read_bytes()),
                  witness_sha256=WITNESS if args.witness else None,
                  speed_numerator=a.VNUM,speed_denominator=a.C,decimal_upper=a.claim,
                  static_checks=conditions,**result)
    if args.out:
        with args.out.open('x',encoding='utf-8') as stream:
            json.dump(output,stream,sort_keys=True,indent=1)
            stream.write('\n')
    print('Completed',args.mode,'with',result['recomputed_blocks'],'blocks and',result['recomputed_contacts'],
          'newly computed contacts.',flush=True)
    if args.mode == 'full':
        print('FULL MATCH',result['summary']['digests_sha256'])
        print('Reciprocal',conditions['upper'],'<',a.claim)
    else:
        print('Partial check only. Use full to verify all contact signs.')


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, KeyError, AssertionError, SyntaxError) as error:
        raise SystemExit('upper check failed: ' + (str(error) or type(error).__name__))
