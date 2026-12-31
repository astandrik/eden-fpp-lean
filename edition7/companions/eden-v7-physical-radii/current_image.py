"""Validate an actual fresh ArticleRim7 replay before a relative application.

Supported inputs are the user's complete build or the byte-exact reference image.
The latter is identified by the digest of all 5,723 objects, grouped by module.
"""
import re, sys
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
PLAN='7fa025e07c6fb8254dee9647fb960682129c820ada8bff95ee2c59cbb1a5db32'
REF='3c385f411c41c7c230a17d232b186348ebf9a2c9d4ebb74225c6160300b4488d'
def validate(c,tree):
    assert tree.resolve()==tree and c.digest(tree/'inputs.json')==PLAN
    plan=c.read(tree/'inputs.json')
    assert plan['root']=='ArticleRim7' and len(plan['modules'])==5707
    assert c.closure(plan,['ArticleRim7'])==plan['order']
    c.check_sources(tree/'src',plan,False)
    rec=c.read(tree/'replay.json')
    assert rec['command']==['leanchecker','-v','--fresh','ArticleRim7']
    if (tree/'built.json').exists():
        built=c.read(tree/'built.json')
        records=built['objects']
        binding=built['articles']
        assert rec['binding']==dict(**binding,audit=c.key(built))
        assert re.fullmatch(r'fresh-[-_a-zA-Z0-9]+',rec['attempt'])
        attempt=tree/'attempts'/rec['attempt']
        profile=c.read(tree/'runtime.json')
        assert c.key(profile)==binding['runtime'] and profile['plan']==PLAN
        assert binding['objects']==c.key({k:v for h in records.values()for k,v in h.items()})
    else:
        # The reference replay used a separately assembled, already compiled image.
        attempt=tree
        binding=c.read(tree/'preflight.json')
        records=c.read(tree/'objects.json')
        assert c.key(records)==REF==binding['objects']
        assert rec['binding']==binding and binding['root']=='ArticleRim7'
        assert binding['compiler']==plan['toolchain'] and binding['libs']==c.key(plan['libraries'])
        profile=dict(toolchain=plan['toolchain'],libraries=plan['libraries'],portable=False,plan=PLAN)
    assert binding['plan']==PLAN and binding['modules']==5707 and binding['files']==5723
    assert set(records)==set(plan['modules'])
    for name,r in records.items():
        assert set(r)=={c.loc(name,ext)for ext in plan['modules'][name]['outputs']}
    start=c.read(attempt/'start.json')
    assert rec['started']==c.digest(attempt/'start.json')
    assert start['command']==rec['command'] and start['binding']==rec['binding']
    stats=c.read(attempt/'result.json')
    assert stats==rec['stats'] and type(stats['exit'])is int and stats['exit']==0
    assert stats['seconds']==stats['elapsed_ns']/1e9>0 and stats['rss_bytes']>0
    assert stats['log']==c.digest(attempt/'output.log')
    assert (attempt/'output.log').read_bytes()==b'replaying ArticleRim7 with --fresh\n'
    files={k:v for group in records.values()for k,v in group.items()}
    assert len(files)==5723==sum(map(len,records.values()))
    assert c.inventory(tree/'obj')==files
    return tree,profile,records
