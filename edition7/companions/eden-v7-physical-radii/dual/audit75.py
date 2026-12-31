"""Independent integer and rational arithmetic for the working rows. No LP solver or external program."""
from fractions import Fraction as Q
from pathlib import Path
from hashlib import sha256
import json,sys,itertools,re
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
p=Path(__file__).resolve().parent
def read(file):return json.loads((p/(file+'.json')).read_bytes())
def mult(a,x):return sum(s*t for s,t in zip(a,x,strict=True))
def slack(r,x):return r['a']+mult(r['r'],x)
def coords(v):return v['a'],*v['r']
def address(v):
 d,u,t,i,a,j,b=v['addr']
 return (d,u,t,13+875*i+a,13+875*j+b)
def values(v,x):return [slack(r,x) for r in v]
def same(t,r):return all(t[k]==r[k]for k in t)
def title(x):return ' '.join(str(k)for k in x)
def parse(text,field):
 s,=re.findall(r'(?m)^def '+field+r'\s*:\s*(?:Box7\.)?(?:Row|Change)\s*:=\s*⟨([^⟩]+)⟩',text)
 return tuple(map(int,s.split(',')))
def check_lean(src,rows,core,rest,points):
 def text(m):return (src/(m+'.lean')).read_text()
 t='\n'.join(text(n)for n in ['Seven7','MoreRows7','BorderRows7','FiveOptima7'])
 for i,r in enumerate(core):
    assert parse(t,'contact'+str(i))==coords(rows[r])
    name='PortCell'+str(i);a=title(address(rows[r]))
    assert (('priceAt '+a+' x = ') if i!=16 else ('bill x '+a+' = '))in text(name)
 for i in rest:assert parse(t,'line'+str(i))==coords(rows[i])
 pool,=re.findall(r'(?m)^def pool := core \+\+ \[([^\]]+)\]',t)
 assert pool.split(', ')==['line'+str(i)for i in rest]
 for key,tag in [('free','high'),('box','budgeted')]:
    assert parse(t,tag)==tuple(points[key]['x'])
 assert parse(text('StrictFamily7'),'previous')==tuple(read('contrast')['x'])
 for witness,goal,radius in [(parse(t,'common'),53359999572,10**12),(parse(t,'hit'),53384759182,1008067821833),
          (parse(text('GainData7'),'hit'),53393120000,1010792161688)]:
    assert min(values(rows,witness))>=0 and mult(weights,witness)==goal and max(map(abs,witness))==radius
 print('All 75 rows, 17 contact addresses and 6 witnesses match the assembled Lean sources.')
def check_dual(d,selected,all_rows,opt):
 y=d['multipliers'];den=d['den'];b=d['offset']
 assert len(y)==len(selected) and min(y)>=0 and den>0
 assert mult(y,[v['a']for v in selected])==b
 assert all(mult(y,c)==-den*w for c,w in zip(zip(*(v['r']for v in selected),strict=True),weights,strict=True))
 x=list(map(Q,d['continuous']))
 assert min(values(all_rows,x))==0 and mult(weights,x)==Q(b,den)
 assert b//den==opt==d['max_gain']
 return x
def verify():
 assert sha256((p/'input75.json').read_bytes()).hexdigest()=='ef736ac0b9de55af1f6bd0975bca8c7e97e9d8a515c4d19274bb7f2330330909'
 assert weights==[1,2,3,4,5,6,7,8,1,2,3,4] and len(rows)==len(set(map(address,rows)))==75
 duplicates=[(i,j)for i,j in itertools.combinations(range(75),2)if coords(rows[i])==coords(rows[j])]
 assert duplicates==[(58,62),(59,63)]
 assert len(set(map(coords,rows)))==73
 assert all(len(s['r'])==len(weights) and all(type(x) is int for x in coords(s))for s in rows)
 a=read('assignment');core=a['core'];rest=a['supplement'];pts=read('points')
 assert len(core)==17 and sorted(core+rest)==list(range(75))
 old=read('seven')['rows'];sub=read('conditions')['constraints']
 assert all(same(rows[i],r)for i,r in zip(core[:7],old,strict=True))
 assert all(same(rows[i],r)for i,r in zip(core,old+[r for r in sub if r not in old]+[rows[19],rows[3]],strict=True))
 assert [i for i,x in enumerate(rows) if any(same(x,s)for s in sub)]==read('contrast')['small']
 ref=read('dual');s=read('second')
 assert s['rows']==[core[i] for i in s['ids']]==pts['free']['active']
 raw=[rows[i]for i in s['rows']]
 check_dual(s['certificate'],raw,rows,80167004812)
 R=1035000000000
 extra=[dict(r=[sign*int(i==j)for i in range(12)],a=R) for sign in [-1,1]for j in range(12)]
 # The seven contacts, lower face 3, upper faces 9..12, then contact 11.
 extra_choice=old+[extra[14]]+extra[8:12]+[rows[27]]
 check_dual(ref[str(R)],extra_choice,rows+extra,53463793713)
 assert [i for i in sorted(core) if i in core[:7]+[27]]+[83,84,85,86]==pts['box']['active']
 for k,g,limits in [('free',80167004812,rows),('box',53463793713,rows+extra)]:
    v=pts[k];x=v['x'];n=244709030338783178+g
    assert all(type(i)is int for i in x)and mult(weights,x)==g==v['G'] and min(values(limits,x))>0
    assert n==v['N'] and Q(10**17,244709083731903178)-Q(10**17,n)<Q(44711 if k=='free'else 119,10**12)
    print(k,'integer maximum',g,'positive slacks',len(limits),'price at positive optimum',str(Q(10**17,n)))
 u=read('contrast');h=check_dual(ref['free'],sub,sub,81601359391)
 assert mult(weights,u['x'])==81601359391 and min(values(sub,u['x']))>0
 assert [i for i,r in enumerate(rows) if slack(r,u['x'])<0]==[3,71,72,73,74]==u['negative75']
 neighbors=[t for t in itertools.product(*[{z//1,-((-z)//1)}for z in h])if mult(weights,t)==81601359391]
 assert len(neighbors)==199 and all(min(values(sub,t))<0 for t in neighbors)
 print('Restricted system checked, including all',len(neighbors),'nearest roundings at the target.')
 if len(sys.argv)>1:check_lean(Path(sys.argv[1]),rows,core,rest,pts)
 assert len(sys.argv)<=2
if __name__=='__main__':
 q=read('input75');rows=q['rows'];weights=q['weights'];verify()
