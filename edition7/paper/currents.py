"""Exact readings for Sections 18.2 and 18.3. This checks arithmetic only."""
from fractions import Fraction as F
import json
def read():
    B=10**17
    orig=244709030338783178
    main=244709069338783178
    target=F(4086485,10**7)
    x=(-678543270769,-597025719377,-1031102891772,-948065034860,
       335266368900,-668669728912,84769556253,27192241245,
       1033631834952,1033631834952,1033631834952,1033631834952)
    weights=(*range(1,9),*range(1,5))
    g=sum(a*b for a,b in zip(weights,x,strict=True))
    assert g==53393120000 and orig+g==244709083731903178 and main-orig==39*10**9
    now=F(B,orig+g);previous=F(B,main)
    assert F(408648499986,10**12)<now<F(408648499987,10**12)<target<previous
    assert F(24035,10**12)<previous-now<F(24036,10**12)
    required=10**24//4086485+1-orig
    assert required==53384759182 and (orig+required)*4086485-10**24==1004600
    assert (orig+g)*4086485-10**24==34166358349330
    norm=max(map(abs,x))
    assert norm==1033631834952 and 102535*1008067821833<100000*norm<102536*1008067821833
    rows=[[4,5,8,37,153,42,430],[12,10,6,40,304,44,872],[0,0,0,43,421,43,421],
          [6,9,8,39,415,47,850],[14,2,0,75,860,51,870],[1,8,8,44,126,38,150],[0,8,8,40,741,44,288]]
    codes=[[d,u,v,13+875*a+s,13+875*b+t]for d,u,v,a,s,b,t in rows]
    assert codes[3]==[6,9,8,34553,41988]
    return dict(changes=list(x),base=orig,speed_numerator=orig+g,old_gain=main-orig,
                gain=g,radius=norm,required_gain=required,time=str(now),improvement=str(previous-now),tests=codes)
if __name__=='__main__':print(json.dumps(read(),sort_keys=True))
