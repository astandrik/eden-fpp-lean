"""Read each deliberate mismatch against an independent #check of the changed type."""
from itertools import combinations
import re,hashlib
def goals():
    args=['(40169171120966/10^14)','(10^17/244709083731903178)',
          '(244709083731903178/10^17)','(10^14/40169171120966)',
          'line','passage','axial','anyHeight','(fun δ ↦ 1-δ)']
    edits=[
      {0:'(40169171120967/10^14)'},
      {0:'(40169170901641/10^14)'},
      {1:'(10^17/244709083731903179)'},
      {1:'(10^17/244709069338783178)'},
      {2:'(244709030338783178/10^17)'},
      {3:'(10^14/40169171120965)'},
      {4:'passage',5:'line'},
      {6:'anyHeight',7:'axial'},
      {8:'(fun δ ↦ 1-δ/2)'},
      {7:'axial'},
    ]
    def canonical(v):
        return 'V7TimeRead.'+v if v in ['axial','anyHeight'] else v
    return ['V7TimeRead.claim '+' '.join(canonical(ed.get(i,x))for i,x in enumerate(args))for ed in edits]
def read(ref,bad):
    clean=lambda t:' '.join(t.split())
    pieces=[s for s in re.split(r'(?m)(?=^\S)',ref)if s.strip()]
    assert len(pieces)==2*len(goals())==20,pieces[:2]
    expected=[]
    for i in range(0,len(pieces),2):
        name,actual=pieces[i].split(' : ',1)
        request=clean(pieces[i+1])
        assert name=='V7TimeRead.exact_reading' and request.endswith(' : Prop'),(name,request)
        expected.append((name,clean(actual),request[:-7]))
    assert len({z[2] for z in expected})==len(expected)
    assert not re.search(r'(?i)\bPANIC\b|sorryAx|warning:|unknown identifier|timeout|resource limit|exception|tactic .+ failed|stack overflow',bad)
    issues=bad.split('ChangedTimes7.lean:')
    assert not issues.pop(0).strip() and len(issues)==bad.count('error:')==len(expected)
    observed=[]
    for line,part in enumerate(issues,5):
        tag,body=part.split('\n',1)
        assert re.fullmatch(str(line)+r':\d+: error: Type mismatch',tag),tag
        name,tail=body.split('\nhas type\n')
        received,wanted=tail.split('\nbut is expected to have type\n')
        observed.append(tuple(clean(k)for k in (name,received,wanted)))
    assert observed==expected,[(i,x,y)for i,(x,y)in enumerate(zip(observed,expected))if x!=y][:1]
    count=0
    for i,j in combinations(range(len(issues)),2):
        altered=observed.copy()
        altered[i]=(*observed[i][:2],observed[j][2])
        altered[j]=(*observed[j][:2],observed[i][2])
        assert altered!=expected
        count+=1
    assert count==45
    return dict(rejected=len(expected),exchanges=count,
        goals_sha256=hashlib.sha256('\n'.join(t[-1] for t in expected).encode()).hexdigest())
def checks(folder,command,textfile,flags):
    header='import RimRead7\nopen IndependentAxis\nset_option maxRecDepth 64000\nset_option maxHeartbeats 14000000\n'
    ref=header+''.join('#check @V7TimeRead.exact_reading\n#check ('+q+')\n' for q in goals())
    bad=header+''.join('example : '+q+' := V7TimeRead.exact_reading\n' for q in goals())
    def go(n,t,code):
        textfile(folder/(n+'.lean'),t.encode())
        return command(n,['lean',*flags,n+'.lean'],folder,expected=code)
    return read(go('ExpectedTimes7',ref,0),go('ChangedTimes7',bad,1))
