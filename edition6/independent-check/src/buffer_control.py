"""Require storage pinning across a Python temporary, forced collection and a full block."""
import sys,gc,weakref,array,ctypes
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pointers import addr
from array import array

def check():
    # Never dereference the integer. Show why exporting it alone is insufficient.
    source=array('q',[1,2,3])
    observed=weakref.ref(source)
    number=source.buffer_info()[0]
    del source;gc.collect()
    assert number and observed() is None
    for n in (0,1,4140*177):
        a=array('q',[0])*n;ref=weakref.ref(a)
        v=addr(a);del a;gc.collect()
        assert ref()is not None and len(v)==n
        if n:
            v[n-1]=2147483671
            assert ref()[n-1]==2147483671
            try:ref().append(0)
            except BufferError:pass
            else:raise AssertionError('resizing an exported array succeeded')
        del v;gc.collect()
        assert ref()is None
    for bad in (array('d',[0.]),array('i',[0]),[0]):
        try:addr(bad)
        except AssertionError:pass
        else:raise AssertionError('wrong type accepted')
    print('PASS liveness, shared storage, resize lock, zero length and type controls',flush=True)

def original_case():
    import verify,survey
    from kernel import g,terms,side,projJ,maskmatrix
    import price
    # This is the first unrecorded block at the previous diagnostic stop.
    key=(6,7,1)
    def stress(*args):
        gc.collect()
        spare=array('q',[-3])*(177*4140)
        gc.collect()
        assert all(isinstance(v,ctypes.Array)for v in args[1:-1])
        assert not any(args[4])
        verify.fcheck(*args)
        assert not any(args[4]) and spare[10]==-3
    survey.fcheck=stress
    for field in ('ML','MR','M0'):
        for matrix in g[field].values():
            for row in matrix:row[:]=[0]*len(row)
    terms.cache_clear();side.cache_clear();projJ.cache_clear()
    maskmatrix.cache_clear();price.dataQ.cache_clear()
    gc.set_threshold(48,2,1)
    # Both constructions use raw C with no oriented correction. The full path
    # actually generates T2,T3, the survey path supplies direct zero buffers.
    record=verify.block(key)
    raw=verify.columns(*key)
    _,_,test=survey.trial(key,raw)
    assert tuple(test['case'])==key and test['first']==record['counts']
    assert test['original']==test['adjusted']==record['C61'] and test['bad']is None
    print('PASS two zero-charge paths and forced collection',key,test['first'],record['C61'],flush=True)
if __name__=='__main__':
    assert sys.argv[1:] in (['check'],['case'])
    if sys.argv[1]=='check':check()
    else:original_case()
