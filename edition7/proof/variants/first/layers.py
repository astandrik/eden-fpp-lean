"""Deterministic partition of all v7 modules. A fresh segment replays its
import closure into an empty environment. Each remaining module is a stock
import-relative target. A full single --fresh run is a separate operation."""
import sys,re,hashlib,json,collections,itertools
from pathlib import Path as P
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
def closure(plan,roots):
    visits=list(roots);seen=set()
    while visits:
        k=visits.pop()
        if k not in seen:seen.add(k);visits.extend(plan['modules'][k]['deps'])
    return seen
def fresh(plan):
    order=plan['order']
    groups={}
    def divide(name,keys,size):
        for n in range(0,len(keys),size):
            groups[f'{name}{n:03}']=keys[n:n+size]
    a=sorted((k for k in order if re.fullmatch('Q7SStampA?[0-9]{5}',k)),key=lambda k:k[-5:])
    b=sorted(k for k in order if re.fullmatch('Q7TriSeal[0-9]{5}',k))
    x=sorted(k for k in order if re.fullmatch('X7Numeric[0-9]+R[0-9]+',k))
    assert [k[-5:]for k in a]==[k[-5:]for k in b]and len(a)==257 and len(x)==495
    a.remove('Q7SStampA00130')
    divide('Lower',a,5)
    divide('Upper',x,16)
    divide('Triple',b,5)
    assert len(groups)==135
    groups['AllGrids']=['W7GridRoot','Q7SStampA00130']
    groups['Foundations']='Bundle7 FromTables UpperRoute7 Q7TriLink Q7RawVerified Q7RawFitBridge Q7SepOrigins Q7TriStart W7Canonical X7BookComplete X7Coverage'.split()
    return groups
def partition(plan):
    fresh_sets=fresh(plan)
    covered=closure(plan,[m for roots in fresh_sets.values()for m in roots])
    assert len(covered)==5057,len(covered)
    todo=set(plan['order'])-covered
    assert len(todo)==1386,len(todo)
    # Keep a shared shape together and check all import-relative modules
    # in that group. Large aggregation modules are replayed on their own.
    groups=collections.defaultdict(list)
    for m in plan['order']:
        if m not in todo:continue
        group=None
        f=re.fullmatch(r'Q7(RawFit|SepOr|SepClose|TriSheet|TriClose)([0-9]{4})[01]?',m)
        if f:group=('Pay'if f[1].startswith('Tri')else'Fit')+f[2]
        else:
            f=re.fullmatch('Q7(Sep|Tri)(Sector|End)([0-9]{2})',m)
            if f:group=f[1]+f[2]+f[3]
        if group is None:group=m
        groups[group].append(m)
    flat=[m for group in groups.values()for m in group]
    assert set(flat)==todo and len(flat)==len(todo)
    assert max(map(len,groups.values()))<=4
    assert set(groups).isdisjoint(fresh_sets)
    assert set(plan['order'])==closure(plan,[plan['root']])
    assert not any('.'in n for n in flat)
    return fresh_sets,dict(groups)
def assert_log(lines,targets,fresh):
    if fresh:
        assert len(targets)==1
        assert lines=='replaying '+targets[0]+' with --fresh\n'
    else:
        # The pinned checker reports named modules in reverse argument order.
        assert lines==''.join('replaying '+m+'\n' for m in reversed(targets))
def sample(manifest):
    plan=json.loads(P(manifest).read_bytes())
    big,joints=partition(plan)
    print('fresh groups',len(big),'bridge groups',len(joints),'modules',sum(map(len,joints.values())))
    for k in ['Fit0000','Fit0011','Pay0000','X7Proof000','Pay1601','ArticleV7']:print(k,joints[k])
if __name__=='__main__':sample(sys.argv[1])

