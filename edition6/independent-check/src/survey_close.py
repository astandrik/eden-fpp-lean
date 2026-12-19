"""Reconcile the auxiliary zero-bond sweep against the exact original projection hashes."""
from pathlib import Path
import sys,hashlib,json
from array import array
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import root,plan,sha,spare,load,Q
assert __debug__ and sys.flags.isolated and sys.flags.no_site
folder=root/'data/survey'
expected=set('%02d-%02d-%02d.json'%i for i in plan)
assert len(expected)==2486 and expected==set(i.name for i in folder.glob('??-??-??.json'))
h=hashlib.sha256()
rows=paired=offset=negative=keys=leaves=total=0
diff=0
for d,u,v in plan:
    f='%02d-%02d-%02d'%(d,u,v)
    data=(folder/(f+'.json')).read_bytes();h.update(data)
    rec=load(data);base=load((root/'data/full'/(f+'.json')).read_bytes())
    assert rec['case']==base['key']==[d,u,v]
    assert rec['original']==base['C61']
    blob=(root/'tmp/grid'/(f+('.no'if d<=2 else'.bin'))).read_bytes()
    assert sha(blob)==rec['adjusted']
    assert d<=2 or rec['adjusted']==rec['original']
    if rec['adjusted']!=rec['original']:diff+=1
    counts=rec['first']
    assert counts[0]==2*counts[1]-78 and counts[0]>=78 and counts[6]==78*828
    assert counts[4]==counts[5]==counts[7]==0 and rec['bad']is None
    w=array('q');w.frombytes(blob);assert len(w)==159*(159+3*d)
    negative+=sum(v<0 for v in w);keys+=min(w)<0;rows+=counts[0];leaves+=counts[2]
    paired+=(13+828*(78+d))*(13+828*78)
    total+=len(w)
out=dict(method='zero MJ, original upper input, unchanged shift and PP coefficients',
         root=h.hexdigest(),blocks=len(expected),windowPairs=paired,different=diff,raw=total,
         rawNegative=negative,blocksWithNegative=keys,right=rows,left=leaves,unresolved=0,
         upper=str(Q(10**17,244506386786418781)),source={
         str(k.relative_to(root)):sha(k.read_bytes())for k in [root/'src/survey.py',root/'src/survey_close.py',root/'src/pointers.py',
              root/'data/full/inputs.json',root/'data/full/summary.json',root/'logs/surveyA.txt']})
spare(folder/'summary.json',(json.dumps(out,sort_keys=True,indent=1)+'\n').encode())
print('PASS zero-gauge finite sweep',out)
