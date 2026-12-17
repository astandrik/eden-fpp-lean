"""Recalculate the original lower matrix comparison, controls and scaling example."""
import argparse, hashlib, json, sys, subprocess, tempfile
from pathlib import Path
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.version_info[:2] == (3,12)):
    raise SystemExit('Use python3.12 -IB, without -O')
D = Path(__file__).resolve().parent
def pin(f,signature):
    assert f.is_file() and not f.is_symlink() and f.stat().st_size < 4_000_000, f
    raw=f.read_bytes()
    assert hashlib.sha256(raw).hexdigest()==signature, f
    return raw
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source',type=Path,required=True)
    args=parser.parse_args()
    source=args.source.resolve(strict=True)
    control=json.loads((D/'lower/verify.json').read_bytes())['inputs']
    assert set(control)=={'README.md','run.py','claim.json'}
    with tempfile.TemporaryDirectory(prefix='eden-12926-') as temp:
        root=Path(temp).resolve()
        code=root/'audit/their_lower'
        code.mkdir(parents=True)
        s=root/'source'
        s.mkdir()
        for k,v in control.items():
            (s/k).write_bytes(pin(source/k,v))
        for k in ['witness.py','verify.py','controls.py','readme_control.py','verify.json']:
            (code/k).write_bytes((D/'lower'/k).read_bytes())
        for program,expected in [('verify','verify'),('controls','full-controls'),('readme_control','readme-control')]:
            run=subprocess.run([sys.executable,'-IB',program+'.py'],capture_output=True,cwd=code)
            if run.returncode!=0:
                print(run.stderr.decode(errors='replace')[-756:],file=sys.stderr)
                raise SystemExit('Failed '+program)
            result=run.stdout
            assert result==(D/'lower'/(expected+'.json')).read_bytes(),expected
            if program=='verify':
                val=json.loads(result)
                assert val['contacts']['count']==3_758_016 and len(val['blocks'])==111
                assert sum(t['count'] for t in val['exposed'].values())==368
            print('PASS',program,hashlib.sha256(result).hexdigest(),flush=True)
    print('Lower arithmetic, controls and the scaling counterexample agree with the three stored outputs.')
if __name__=='__main__':main()
