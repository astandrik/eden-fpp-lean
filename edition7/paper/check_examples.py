"""Run the small arithmetic checks. No installation or network access.
With --assets, use only the corresponding ZIPs in this release. The contact
check imports Python helpers after verifying the full pinned ZIP digest.
"""
from pathlib import Path
import argparse, csv, hashlib, json, os, re, subprocess, sys
if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB -S")
root=Path(__file__).resolve().parent
def execute(name,*args,compare=None,binary=None,expect=0):
    cmd=[sys.executable,'-IB','-S',name,*args]
    t=subprocess.run(cmd,cwd=root,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    assert t.returncode==expect,(name,t.returncode,t.stderr[-400:])
    if compare:
        assert json.loads(t.stdout)==json.loads((root/compare).read_bytes()),compare
    if binary:assert t.stdout==(root/binary).read_bytes(),binary
    print("Checked",name,compare or binary or '',flush=True)
    return t.stdout
def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--assets',type=Path)
    cli.add_argument('--trees',type=Path,nargs=2,metavar=('FIRST','CURRENT'))
    options=cli.parse_args()
    execute('rational.py',compare='small.json')
    execute('fronts.py',compare='fronts.json')
    execute('currents.py',compare='currents.json')
    execute('match_upper.py',binary='match_upper.txt')
    execute('anytime.py')
    execute('constraints/audit75.py')
    execute('extension/arithmetic.py')
    execute('landmarks/data/landmarks.py',binary='landmarks/data/witnesses.json')
    execute('landmarks/data/check.py','--compare',binary='landmarks/data/comparison.json')
    execute('landmarks/data/make_rows.py',binary='landmarks/MarkRows7.lean')
    if options.trees:
        first,current=map(Path.resolve,options.trees)
        execute('locators.py',first,current)
        execute('match_upper.py',current/'src')
    if options.assets:
        folder=options.assets.resolve()
        execute('payments.py',folder/'eden-lower-40169170901641.zip',compare='payments.json')
        execute('compare_currents.py',folder,compare='current-sets.json')
        for s,t in [('244709069338783178','old'),('244709083731903178','d21')]:
            execute('check_contacts.py',folder/('eden-upper-'+s+'-integer.zip'),compare='coverage-'+t+'.json')
    print('Selected example checks passed. The full integer tests and Lean replay are separate.')
if __name__=='__main__':main()
