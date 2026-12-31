"""Exact certificates for the two finite systems after one additional test."""
from pathlib import Path as P
from fractions import Fraction as Q
import json,sys,re,hashlib
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
p=P(__file__).resolve().parent
def read(k):return json.loads((p/(k+'.json')).read_bytes())
def data():
    doc=read('input76')
    assert hashlib.sha256((p/'input76.json').read_bytes()).hexdigest()=='cfa4479433c8d928e9114b29000653df0c60b8940e9e58e23c3b1edf80ad387f'
    return doc
def dot(x,y):return sum(a*b for a,b in zip(x,y,strict=True))
def check():
    z=data();rows=z['rows'];cost=z['weights'];ids=z['sets']
    assert ids[0]==[24,43,0,28,56,22,5,1,2,6,15,27,34,57,60,19,3,75] and ids[1]==list(range(76))
    assert rows[75]['addr']==[1,8,8,44,160,41,65] and cost==[1,2,3,4,5,6,7,8,1,2,3,4]
    cert=read('cert');points=read('attained')
    def translate(t):return [t['a']]+t['r']
    def linear(v,items):return [dot(v,z)for z in zip(*(translate(rows[i])for i in items),strict=True)]
    def value(t,x):return t['a']+dot(t['r'],x)
    def score(x):return [value(r,x)for r in rows]
    for i,(key,top)in enumerate([('short',71854272726),('long',71808042925)]):
        t=cert[key];x=points[key];a=t['active'];v=t['proof']
        assert len(a)==len(set(a))==12 and set(a)<=set(ids[i])
        assert all(type(n)is int and n>0 for n in v['multipliers'])and v['den']>0
        assert linear(v['multipliers'],a)==[v['offset']]+[-v['den']*u for u in cost]
        u=[Q(y)for y in v['continuous']]
        assert min(score(u)[j]for j in ids[i])==0 and dot(cost,u)==Q(v['offset'],v['den'])
        assert dot(cost,u)//1==top==t['score']==v['max_gain']
        assert all(type(n)is int for n in x) and dot(cost,x)==top and min(score(x)[j]for j in ids[i])>0
        assert [j for j,s in enumerate(score(x))if s<0]==([14]if i==0 else [])
        print('rows',len(ids[i]),'integer maximum',top)
    q=read('separate');H=q['scale'];D=q['den'];s=linear(q['weights'],cert['short']['active'])
    assert H==max(map(abs,rows[14]['r'])) and H>0 and D>0 and min(q['weights'])>0
    assert all(a+D*m+66*D*H*c==0 for a,m,c in zip(s[1:],rows[14]['r'],cost,strict=True))
    assert s[0]+D*rows[14]['a']-66*D*H*71854272726==q['offset']<-(2809461700*D*H)
    assert 71854272726-71808042925==46229801
    lower=Q(10**17,244709030338783178+71808042925)
    assert lower>Q(40864846923429,10**14)
    assert Q(10**17,244709083731903178)-lower<Q(30752,10**12)
    print('18 versus 76. Difference 46229801. Row 14 is strictly negative for every smaller-system maximizer.')
if __name__=='__main__':check()
