from proof import *
import fcntl
def stamp(i):
    m=f'Margin{i:04d}'
    return dict(zone=sha(A/'receipts'/f'Zone{i:04d}.json'),raw=sha(C/f'Bundle{i:04d}.json'),
        old=sha(A/'base.json'),objects={s:sha(D/f'{s}.olean')for s in ('Recover','SlackOps')},
        source=sha(D/f'{m}.lean'),program=sha(D/'proof.py'),tool=sha(D/'build.py'))
def check(i):
    m=zone(i)
    p=D/f'{m}.json'
    cached=p.exists()
    key=stamp(i)
    if not cached:
        with (D/'heavy.lock').open('a')as lock:
            fcntl.flock(lock,fcntl.LOCK_SH)
            assert compile(m),m
    r=json.loads(p.read_text())
    assert r['sha256']==key['source'] and r['flags']==cmd[1:] and r['module']==m
    assert r['object']==sha(D/f'{m}.olean') and r['log']==sha(D/f'{m}.log')
    assert set(r['axioms'])=={f'Margin{i}.ready'}
    assert set(r['axioms'][f'Margin{i}.ready'].split(', '))<={'propext','Quot.sound','Classical.choice'}
    binding=D/'bindings'/f'{m}.json'
    record=dict(inputs=key,receipt=sha(p))
    if binding.exists():assert json.loads(binding.read_text())==record
    else:binding.write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
    return (i,cached,r['rss'],r['wall'])
