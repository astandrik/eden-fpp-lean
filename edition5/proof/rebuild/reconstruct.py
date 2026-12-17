"""Offline source assembly for Eden v5. Requires the original axial-fpp-proof v1.0.0 ZIP.

Read only selected, pinned Lean texts from the separately supplied archive. Regenerate the
new arrays and direct evaluators from numerical data. No programs in the archive or the
payload run. No network access, Lean compiler or package manager is involved.
"""
import argparse
import hashlib
import io
import json
import os
import re
import shutil
import sys
import tempfile
import zipfile
from collections import defaultdict
from pathlib import Path

HOME = Path(__file__).resolve().parent
META_PIN = '5f2c929a305797b6a88f6f131f1470904568034d53915a19e359506ac4a12ed9'
MAT = '@@EDEN_V5_ARRAYS@@'
DIRECT = '@@EDEN_V5_DIRECT@@'
PORT_NOTICE = b'-- Eden FPP. Modified compatibility port for Lean 4.33.1. See rebuild/ATTRIBUTION.md.\n'


def check(test, reason):
    if not test:
        raise ValueError(reason)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def get_file(path, expected, max_size):
    check(path.is_file() and not path.is_symlink(), f'expected a regular file: {path}')
    check(path.stat().st_size <= max_size, f'input exceeds size limit: {path.name}')
    data = path.read_bytes()
    check(sha(data) == expected, f'wrong SHA-256: {path.name}')
    return data


def member_texts(path, plan):
    raw = get_file(path, plan['sha256'], plan['bytes'])
    result = {}
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        check(len(set(z.namelist())) == len(z.namelist()) == plan['members'], 'bad member list')
        for name, entry in plan['sources'].items():
            check(z.getinfo(name).file_size == entry['bytes'], f'bad size: {name}')
            data = z.read(name)
            check(sha(data) == entry['sha256'], f'wrong member SHA-256: {name}')
            result[name] = data.decode('utf-8')
    return result


def one(s, pat):
    hits = re.findall(pat, s, re.M)
    check(len(hits) == 1, 'unexpected declaration shape')
    return hits[0]


def vec(s, name):
    return json.loads(one(s, r'^def ' + name + r' : List Int := (\[.*\])$'))


def arrays(s, name):
    sections = s.split('def ' + name + ' : Nat → List (List Int)\n')
    check(len(sections) == 2, 'missing array')
    body = sections[1].split('  | _ => []', 1)[0]
    groups = re.findall(r'^  \| (\d+) => (\[\[.*?\]\])', body, re.S | re.M)
    check([int(k) for k, _ in groups] == list(range(8)), 'array order')
    return [json.loads(t) for _, t in groups]


def arithmetic(s, witness):
    """Recover raw mass coordinates and contract the skew correction exactly."""
    D, B, C, S, lam = 10**12, 10**13, 10**28, 10**27, 36 * 10**15
    theta, old = vec(s, 'theta'), vec(s, 'raw')
    raw = [-21, *range(-18, 33)]
    rows = [{-21: 6 * D}]
    for t in range(-6, 11):
        for r, h in ((1, 1), (-1, 1), (0, -2)):
            a = 2 * D + 3 * r * theta[1] + h * theta[2]
            rows.append({3*t-3: -a, 3*t: a, 3*t+1: 3*r*D, 3*t+2: h*D})
    check(len(rows) == len(raw) == 52 and len(old) == 12, 'mass coordinates')
    check(36 * S * 10**14 == lam * B**2 and lam * B == 36 * C, 'bad scale')
    shifts = [36 * n for n in witness['coefficients']]
    total = sum(i * n for i, n in enumerate(shifts, 1))
    check(len(shifts) == 8 and total == 878226696593291469247302217248, 'speed')
    check(total * 409916939893 < 10**12 * lam * B < total * 409916939894, 'reciprocal')
    matrices = {k: arrays(s, k) for k in ('K', 'X', 'Z')}
    indices = {'K': vec(s, 'sites'), 'X': vec(s, 'skew'), 'Z': raw}
    transfers = witness['transfers']
    check(sum(map(len, transfers)) == 2215, 'transfer count')
    for m, (base, edges) in enumerate(zip(matrices['Z'], transfers, strict=True)):
        z = defaultdict(int)
        for i, x in enumerate(old):
            for j, y in enumerate(old):
                z[x, y] = 4 * lam * B * D**2 * base[i][j]
        used = set()
        for i, j, w in edges:
            check(0 <= i < j < 52 and (i, j) not in used and 0 < abs(w) <= S, 'bad transfer')
            used.add((i, j))
            for x, a in rows[i].items():
                for y, b in rows[j].items():
                    scaled = 10**14 * w * a * b
                    z[x, y] += scaled
                    z[y, x] -= scaled
        matrices['Z'][m] = [[z[x, y] for y in raw] for x in raw]
        check(all(x in raw and y in raw and z[y, x] == -w and abs(w) <= 10**67
                  for (x, y), w in z.items()), 'invalid skew data')
    return indices, matrices, shifts, lam, total


def signed(n):
    return 'Int.ofNat ' + hex(n) if n >= 0 else 'Int.negSucc ' + hex(-n-1)


def dense_source(matrices):
    out = []
    for kind, blocks in matrices.items():
        names = []
        for m, block in enumerate(blocks):
            keys = []
            for k, row in enumerate(block):
                name = f'words{kind}{m}_{k}'
                keys.append(name)
                out.append(f'private def {name} : List Int := [' + ', '.join(map(signed, row)) + ']')
            names.append(f'  | {m} => [' + ', '.join(keys) + ']')
        out.extend([f'def {kind} : Nat → List (List Int)', *names, '  | _ => []'])
    return '\n'.join(out) + '\n'


def compiled_source(text, indices, matrices):
    out = []
    for kind, idx in [('K', 'sites'), ('X', 'skew'), ('Z', 'raw')]:
        cases = []
        for m, block in enumerate(matrices[kind]):
            keys = []
            for k, row in enumerate(block):
                key = f'row{kind}_{m}_{k}'
                keys.append(key)
                terms = ''.join(f' + ({n}) * f ({j})' for j, n in zip(indices[kind], row, strict=True) if n)
                arg = 'f' if terms else '_f'
                out.extend([f'def {key} ({arg} : Signal) : Int :=', '  0' + terms])
            cases.append(f'  | {m} => [' + ', '.join(keys) + ']')
        out.extend(['', f'def compiled{kind} : Nat → List RowF', *cases, '  | _ => []', '',
                    f'def direct{kind} (u : Nat) : Signal → Signal := applyRow {idx} (compiled{kind} u)',
                    f'def raw{kind} (u : Nat) : Signal → Signal := lin ({kind} u) {idx}', ''])
    out.append('def stepK (f : Signal) (i : Int) : Int :=')
    for r in range(3):
        out.append(['  if i % 3 = 0 then', '  else if i % 3 = 1 then', '  else'][r])
        for j in range(3):
            taps = json.loads(one(text, rf'^  \| {r}, {j} => (\[.*\])$'))
            cols = [f'({w}) * f (i - ({r}) + ({j}) - 3*({k}))' if w else '0'
                    for k, w in enumerate(taps, -7)]
            out.append('    ' + ('0 + ' if j == 0 else '') + '(0 + ' + ' + '.join(cols) + ')'
                       + (' +' if j < 2 else ''))
    return '\n'.join(out) + '\n\n'


def layer_seed(text, nums):
    indices, _, shifts, lam, total = nums
    t = text[:text.index('def raw :')]
    t += f"def raw : List Int := {indices['Z']}\ndef shifts : List Int := {shifts}\ndef Lam : Int := {lam}\n"
    t += text[text.index('def seq :'):text.index('def K :')] + MAT + text[text.index('def b :'):]
    return re.sub(r'(?m)^theorem speed : numerator = \d+', f'theorem speed : numerator = {total}', t)


def source_seed(text, kind, renamed, nums):
    if kind in ('direct', 'semantics'):
        return text
    if kind in ('layer', 'fragment'):
        text = layer_seed(text, nums)
    text = re.sub(r'^import (\S+)$', lambda m: 'import ' + ('More' if m[1] in renamed else '') + m[1],
                  text, flags=re.M)
    text = re.sub(r'\b(Arithmetic|Marked|Packed)\b', r'\g<1>897', text)
    text = re.sub(r'\baxial_(bound|decimal|fpp|iid)\b', r'axial897_\1', text)
    if kind == 'gap':
        text = text.replace('import MoreLayer\n', 'import BothFull\n')
        def adapt(m):
            suffix, d, u = m[1], m[2], m[3]
            return (f'private theorem checked{suffix} : Both897.batchFull {d} {u} = true := by\n'
                    '  decide +kernel\n' + m[0].removesuffix(' decide +kernel') +
                    f'\n  rw [← Both897.batchFull_eq]\n  exact checked{suffix}')
        text, n = re.subn(r'^theorem batch(\d+_\d+) : batch (\d+) (\d+) = true := by decide \+kernel$', adapt,
                          text, flags=re.M)
        check(n == 8, 'unexpected gap declarations')
    return text


def apply_recipe(basis, recipe):
    if recipe is None:
        return basis
    parts = []
    for part in recipe:
        if type(part) is str:
            parts.append(part)
        else:
            start, size = part
            check(0 <= start < start + size <= len(basis), 'invalid span')
            parts.append(basis[start:start+size])
    return ''.join(parts)


def assemble(plan, raw, edits, witness):
    outputs = plan['outputs']
    renamed = {Path(e['origin']).stem for e in outputs.values() if e['kind'] in ('layer', 'renamed', 'gap')}
    text = raw[outputs['MoreLayer.lean']['origin']]
    nums = arithmetic(text, witness)
    dense = dense_source(nums[1])
    compiled = compiled_source(text, *nums[:2])
    result = {}
    for name, entry in outputs.items():
        check(re.fullmatch(r'[A-Za-z0-9_]+\.lean', name), 'nonlocal output name')
        seed = source_seed(raw[entry['origin']], entry['kind'], renamed, nums)
        body = apply_recipe(seed, edits.get(name))
        if name == 'MoreLayer.lean':
            check(body.count(MAT) == 1, 'missing dense marker')
            body = body.replace(MAT, dense)
        if name == 'MoreDirectDefs.lean':
            check(body.count(DIRECT) == 1, 'missing compiled marker')
            body = body.replace(DIRECT, compiled)
        data = body.encode('utf-8')
        check(len(data) == entry['bytes'] and sha(data) == entry['sha256'], f'output drift: {name}')
        result[name] = data
    check(len(result) == 100 and set(edits) <= set(result), 'wrong output inventory')
    return result


def metadata():
    return json.loads(get_file(HOME/'metadata.json', META_PIN, 2 << 20))


def load_plan(archive):
    plan = metadata()
    attachments = {f: get_file(HOME/f, sig, 4 << 20) for f, sig in plan['attachments'].items()}
    check(attachments['exclude.txt'].decode().splitlines() == sorted(plan['outputs']), 'output inventory')
    raw = member_texts(archive, plan['archive'])
    return assemble(plan, raw, json.loads(attachments['edits.json']), json.loads(attachments['witness.json']))


def release_bytes(name, data, plan):
    """Build one distributable source from the verified tree. No filesystem writes."""
    check(name not in plan['outputs'], f'cannot distribute this reconstructed file: {name}')
    port = plan['licensed_ports'].get(name)
    if port:
        check(sha(data) == port['sha256'], f'licensed source differs: {name}')
        if port['marked']:
            data = PORT_NOTICE + data
        check(sha(data) == port['release_sha256'], f'notice drift: {name}')
    return data


def payload(folder, reserved):
    ports = metadata()['licensed_ports']
    check(folder.is_dir() and not folder.is_symlink(), 'expected a regular payload directory')
    result = {}
    blocked = {n.casefold() for n in reserved}
    for f in sorted(folder.rglob('*')):
        check(not f.is_symlink(), 'symlink in payload')
        if f.is_dir():
            continue
        name = f.relative_to(folder).as_posix()
        check(f.is_file() and f.suffix == '.lean' and not any(p.startswith('.') for p in Path(name).parts),
              f'unexpected payload member: {name}')
        check(name.casefold() not in blocked, f'payload collision: {name}')
        blocked.add(name.casefold())
        if name in ports:
            port = ports[name]
            released = get_file(f, port['release_sha256'], 8 << 20)
            # The public copy keeps the change notice. Only the local build copy
            # removes this single packaging line. Original notices stay intact.
            if port['marked']:
                check(released.startswith(PORT_NOTICE), f'port notice missing: {name}')
                released = released[len(PORT_NOTICE):]
            check(sha(released) == port['sha256'], f'port hash drift: {name}')
            result[name] = released
        else:
            result[name] = f
    check(result, 'empty payload')
    return result


def write_tree(output, own, files):
    check(not output.is_symlink(), 'refuse symlink output')
    parent = output.parent.resolve(strict=True)
    check(parent.is_dir() and output.name not in ('', '.', '..'), 'invalid output directory')
    check(not output.exists() or (output.is_dir() and not any(output.iterdir())), 'output must be empty')
    stage = Path(tempfile.mkdtemp(prefix='.eden-src-', dir=parent))
    try:
        for name, body in own.items():
            (stage/name).write_bytes(body)
        for name, source in files.items():
            dest = stage/name
            dest.parent.mkdir(parents=True, exist_ok=True)
            if isinstance(source, bytes):
                with dest.open('xb') as dst:
                    dst.write(source)
            else:
                with source.open('rb') as src, dest.open('xb') as dst:
                    shutil.copyfileobj(src, dst)
        check(not output.exists() or (output.is_dir() and not any(output.iterdir())), 'output changed')
        os.rename(stage, output)
    finally:
        if stage.exists():
            shutil.rmtree(stage)


def run():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--axial', required=True, type=Path, help='Original pinned v1.0.0 ZIP supplied separately')
    cli.add_argument('--out', required=True, type=Path, help='Empty or absent directory in an existing parent')
    cli.add_argument('--src', type=Path, help='Other .lean sources to merge, relative module paths preserved')
    args = cli.parse_args()
    own = load_plan(args.axial)
    files = {}
    if args.src is not None:
        a = args.src.resolve(strict=True)
        d = args.out.resolve()
        check(not a.is_relative_to(d) and not d.is_relative_to(a), 'payload and output must be disjoint')
        files = payload(args.src, own)
    write_tree(args.out, own, files)
    print(f'PASS {len(own)} reconstructed source hashes, {len(files)} additional sources copied.')


if __name__ == '__main__':
    try:
        run()
    except (OSError, ValueError, KeyError, zipfile.BadZipFile) as exc:
        raise SystemExit(f'reconstruct: {exc}')
