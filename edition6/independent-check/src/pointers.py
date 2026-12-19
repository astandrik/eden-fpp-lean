"""Pinned signed 64-bit arrays across all C ABI calls, including empty inputs."""
from array import array
from ctypes import c_int64,c_void_p,addressof,sizeof,alignment
import sys
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
assert sys.byteorder=='little' and sizeof(c_int64)==8

def addr(x):
    # Keeping the returned ctypes array alive pins the original array's storage
    # for the entire duration of the call. No integer pointer is exported.
    assert type(x) is array and x.typecode=='q' and x.itemsize==8
    view=(c_int64*len(x)).from_buffer(x)
    assert sizeof(view)==len(x)*8
    if x:
        assert addressof(view)==x.buffer_info()[0]
        assert addressof(view)%alignment(c_int64)==0
    return view
