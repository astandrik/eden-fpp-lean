"""Independent inventory of the distributed source files before reconstruction.
Run with Python 3.12 -IB. The receipt reader alone does not run the compiler.
"""
import hashlib, json, sys
from pathlib import Path
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit('Use python3.12 -IB with assertions enabled')
PLAN = '65aba9b3caadb69c4a85f7e58b0fdf544ba88d2072c426905eaa6d5b4bde9001'
META = '5f2c929a305797b6a88f6f131f1470904568034d53915a19e359506ac4a12ed9'
RECONSTRUCTOR = '2b3b5e2f5bc3408f04ea9f71f81c8c1ca6eab7604bd0b9a5942dd8be99908844'
DRIVER = '5314210342f6ac5c4459750a0b963c751de4fd22855947c2b91d6f17c3f31c6b'
NOTICE = b'-- Eden FPP. Modified compatibility port for Lean 4.33.1. See rebuild/ATTRIBUTION.md.\n'
def sha(path):
    assert path.is_file() and path == path.resolve(), path
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()
def files(root):
    assert root.is_dir() and root == root.resolve(), root
    out = {}
    for f in sorted(root.rglob('*')):
        assert not f.is_symlink(), f
        if not f.is_dir():
            out[f.relative_to(root).as_posix()] = sha(f)
    return out
def check(root):
    assert sha(root/'inputs.json') == PLAN
    assert sha(root/'verify.py') == DRIVER
    rebuild = root/'rebuild'
    assert sha(rebuild/'metadata.json') == META
    assert sha(rebuild/'reconstruct.py') == RECONSTRUCTOR
    recipe = json.loads((rebuild/'metadata.json').read_bytes())
    assert files(rebuild) == {'metadata.json': META, 'reconstruct.py': RECONSTRUCTOR, **recipe['attachments']}
    data = json.loads((root/'inputs.json').read_bytes())
    expected = {n.replace('.', '/') + '.lean': r['sha'] for n,r in data['modules'].items()}
    assert len(expected) == 585
    raw = files(root/'src')
    ports = recipe['licensed_ports']
    assert len(raw) == 485 and len(ports) == 5 and sum(x['marked'] for x in ports.values()) == 4
    for name, port in ports.items():
        assert raw[name] == port['release_sha256']
        if port['marked']:
            text = (root/'src'/name).read_bytes()
            assert text.startswith(NOTICE) and text.count(NOTICE) == 1
            raw[name] = hashlib.sha256(text[len(NOTICE):]).hexdigest()
        assert raw[name] == port['sha256']
        assert sha(rebuild/port['license']) == recipe['attachments'][port['license']]
    declared = {k: d['sha256'] for k,d in recipe['outputs'].items()}
    assert len(declared) == 100 and not (raw.keys() & declared.keys())
    assert {**raw, **declared} == expected
    print('PASS 485 distributed inputs and 100 expected hashes match the compilation plan')
    full = root/'work/src'
    if full.exists():
        assert files(full) == expected
        print('PASS all 585 reconstructed compilation inputs match the plan')
    else:
        print('No assembled tree. Run verify.py prepare with the upstream archive to check its actual bytes.')
if __name__ == '__main__':
    check(Path(__file__).resolve().parent)
