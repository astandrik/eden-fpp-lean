"""Recover all three current vectors. Optionally count both sets of integer checks.
Reads ZIP members as data. This does not evaluate contact signs."""
from pathlib import Path
from fractions import Fraction as Q
import ast
import hashlib
import json
import re
import sys
import zipfile

assert __debug__ and sys.flags.no_site and sys.flags.isolated
root = Path(__file__).resolve().parent
main = '244709069338783178'
strong = '244709083731903178'
inputs = {
    main: '81444ddf44b780d28cdeb5c3e8165382601b40752286c4dbfbfce3c8dc47a0bf',
    strong: '9fb747a13091917c0932527d00007488a2dfaa6302f1b3f3868a3df8a2b28511',
}
def sha(s):
    return hashlib.sha256(s).hexdigest()

def value(v):
    assert len(v) == 12 and all(type(n) is int for n in v)
    c = sum(i*x for i,x in enumerate(v[:8],1))
    w = sum(i*x for i,x in enumerate(v[8:],1))
    return dict(axial=c,rim=w,speed=c+w,upper=str(Q(10**17,c+w)),shifts=v[:8],pp=v[8:])

def recover():
    src = (root/'statements/PortTest7.lean').read_text()
    listed = re.findall(r'\((-?\d+)(?::ℤ\))? \+ x\.x(\d+)\)',src)
    original = {int(i): int(x) for x,i in listed}
    assert len(listed) == len(original) == 12 and set(original)==set(range(1,13))
    base = [original[i] for i in range(1,13)]
    assert value(base)['speed']==244709030338783178
    small = [-13*10**9,26*10**9]+[0]*10
    tex = (root/'eden-fpp-v7.tex').read_text()
    rows = re.findall(r"^([1-4])&\\\((-?\d+)\\\)&\\\((-?\d+)\\\)&([5-8])&\\\((-?\d+)\\\)\\\\$", tex,re.M)
    assert len(rows)==4
    full = [None]*12
    for i,co,rim,j,other in rows:
        full[int(i)-1],full[int(i)+7],full[int(j)-1] = int(co),int(rim),int(other)
    data = (root/"parameters.json").read_bytes()
    assert sha(data)=="f0b2d33e3f91c97f11d0b4862d611390af854618da2e6b92b75049f8e1e90d29"
    current = json.loads(data)["parameters"]
    def array(name):return current[name]
    def add(change):
        return [x+y for x,y in zip(base,change,strict=True)]
    full_vec = array('shifts')+array('pp')
    assert add(full)==full_vec
    assert [x-y+z for x,y,z in zip(full_vec,full,small,strict=True)]==add(small)
    result={'input':value(base),'theorem_1':value(add(small)),'section_18_2':value(full_vec)}
    old,new=result['theorem_1'],result['section_18_2']
    assert old['speed']==int(main) and new['speed']==int(strong)
    assert old['rim']<0<new['rim'] and new['speed']-old['speed']==14393120000
    for row in result.values():
        assert str(row['speed'])in tex
    assert Q(new['upper'])<Q('0.40864850')<Q(old['upper'])
    assert value(add([x+y for x,y in zip(small,full)]))['speed'] not in (int(main),int(strong))
    return result

def count(groups):
    represented = [(d,u,v)for d in range(21)for u in range(11)for v in range(11)if d or u<=v]
    triples = [tuple(t) for group in groups for t in group['zone']]
    assert sorted(triples)==represented
    raw = sum(159*(159+3*d)for d,_,_ in triples)
    aligned = rectangles = vectors = slots = 0
    for group in groups:
        gap=group['d']
        assert 0<=gap<=20 and gap==max(r[0]for r in group['zone'])
        aligned+=len(group['zone'])*159*(159+3*gap)
        rectangles+=len(group['rects'])
        for rect in group['rects']:
            vectors+=len(rect['groups'])
            chosen=[0]*875
            total=0
            for vector in rect['groups']:
                start=0
                for length,word in vector['runs']:
                    assert type(length)is int and 1<=length<=875-start and 0<=word<1<<(78+gap)
                    if word:
                        for i in range(start,start+length):
                            assert not (chosen[i]&word)
                            chosen[i]|=word
                        total+=length*word.bit_count()
                    start+=length
                assert start==875
            assert sum(mask.bit_count()for mask in chosen)==total==rect['summary'][0]
            slots+=total
    assert (len(triples),raw,aligned)==(2486,74969136,76753116)
    return dict(triples=len(triples),entries=raw,comparisons=aligned,classes=len(groups),
                rectangles=rectangles,rays=vectors,prices=slots)

def audit(folder):
    answer=recover()
    for k,alias,expected in [(main,'theorem_1',(483,495,17723,14657018)),
                             (strong,'section_18_2',(503,515,18542,15435315))]:
        path=folder/('eden-upper-'+k+'-integer.zip')
        assert sha(path.read_bytes())==inputs[k]
        with zipfile.ZipFile(path)as z:
            assert len(z.namelist())==len(set(z.namelist()))
            meta=json.loads(z.read('data/input.json'))
            assert str(meta['speed'])==k
            raw=z.read('data/partitions.json')
            assert sha(raw)==meta['files']['data/partitions.json']
            totals=count(json.loads(raw))
            assert tuple(totals[n]for n in ('classes','rectangles','rays','prices'))==expected
            tables=json.loads(z.read('data/legacy.json'))
            a=tables['shifts']+tables['ALIEN_UPPER_GAUGE_V3']['rim_pp']
            if k==strong:
                assert value(a)==answer['input']
                a=[x+y for x,y in zip(a,meta['delta'],strict=True)]
                assert all(meta['counts'][key]==v for key,v in totals.items())
            assert value(a)==answer[alias]
        answer[alias]['counts']=totals
    return answer

if __name__=='__main__':
    assert len(sys.argv) in (1,2)
    values=recover()if len(sys.argv)==1 else audit(Path(sys.argv[1]))
    print(json.dumps(values,sort_keys=True,indent=2))
