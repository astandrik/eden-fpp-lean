"""Match each deliberately altered claim to an independent type printer."""
import itertools,re
def check(ref,bad):
    clean=lambda t:' '.join(t.split())
    r=[s for s in re.split(r'(?m)(?=^\S)',ref)if s.strip()]
    assert len(r)==34
    expected=[]
    for n in range(0,34,2):
        term,actual=r[n].split(' : ',1)
        goal=clean(r[n+1])
        assert goal.endswith(' : Prop')
        expected.append((term,clean(actual),goal[:-7]))
    assert len({s[-1]for s in expected})==17
    assert not re.search(r'(?i)\bPANIC\b|sorryAx|warning:|unknown identifier|timeout|resource limit|exception|tactic .+ failed|stack overflow',bad)
    messages=bad.split('Miss7.lean:')
    assert not messages.pop(0).strip() and len(messages)==bad.count('error:')==17
    actual=[]
    for line,block in enumerate(messages,5):
        tag,body=block.split('\n',1)
        assert re.fullmatch(str(line)+r':\d+: error: Type mismatch',tag)
        what,tail=body.split('\nhas type\n')
        src,goal=tail.split('\nbut is expected to have type\n')
        actual.append(tuple(clean(a)for a in (what,src,goal)))
    assert actual==expected,[(i,a,b)for i,(a,b)in enumerate(zip(actual,expected,strict=True))if a!=b][:1]
    swaps=0
    for i,j in itertools.combinations(range(len(expected)),2):
        altered=list(expected)
        altered[i]=(*expected[i][:2],expected[j][2])
        altered[j]=(*expected[j][:2],expected[i][2])
        assert altered!=actual
        swaps+=1
    assert swaps==136
    return expected
