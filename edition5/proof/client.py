"""Check the original pair of decimals and two independent boundary examples."""
import fcntl, sys
from pathlib import Path
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit('Use python3.12 -IB')
root = Path(__file__).resolve().parent
sys.path.insert(0, str(root))
import verify as v
assert Path(v.__file__) == root/'verify.py'
plan = v.package()
if not (v.W/'build.json').is_file():
    raise SystemExit('Build ArticleV5 before running the example')
with (v.W/'lock').open('a') as lock:
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    bins, env, profile = v.tools(plan, v.read(v.W/'runtime.json')['portable'])
    v.tree(plan)
    before = v.binding(plan,profile)
    folder = v.trial('client')
    flags = plan['modules'][v.PUBLIC]['flags']
    examples={'Candidate12926':['strict','physical'],
              'G01Examples':['unprocessed','different_at_fifteen','from_sixteen']}
    checks={}
    for name,claims in examples.items():
        example = root/(name+'.lean')
        log = folder/(name+'.log')
        run = v.run([bins/'lean', *flags, example.name],env,root,log)
        print(log.read_text(),end='')
        assert run['exit'] == 0 and log.read_bytes() == (root/'reference'/log.name).read_bytes()
        assert run['log'] == v.sha(log)
        axioms = v.controls().reports(log.read_text(),[name+'.'+c for c in claims])
        assert all(set(row) == {'propext','Classical.choice','Quot.sound'} for row in axioms.values())
        checks[name]=dict(command=['lean',*flags,example.name],
                          source=v.sha(example), result=run, axioms=axioms)
    assert before == v.binding(plan,profile)
    v.save(folder/'pass.json',dict(**before,applications=checks))
    print('PASS both independent clients', folder.name)
