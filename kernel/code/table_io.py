"""Fixed-width certificate records, transposed by column per chunk and compressed."""
from pathlib import Path
import zlib,struct,hashlib,time,sys,os
assert __debug__
WIDTHS={'words':80, 'offsets':4, 'groups':16}
RECORDS={'words':13448351, 'offsets':13448352, 'groups':275337114}
HASHES={'words':'119f210f5fa3cf30ee174178bff35d9a859d2587fe0c381292683dcb6ab8c61a',
        'groups':'2755b06c79fa96f4ef51351dc2faade335cd0c5b0d384220db669141dc138d85',
        'offsets':'15a213aeb09ba2b8ca449f40914a483d3e20fa46c0364eb3cc0897f7e353bf60'}
def sha(f):
    with open(f,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def chunks(k):
    count=RECORDS[k]
    step=(1<<24)//WIDTHS[k]
    for i in range(0,count,step):
        yield min(step,count-i)
def encode(cert,store,k):
    src=cert/k;out=store/(k+'.zz')
    assert sha(src)==HASHES[k]
    if out.exists():
        decode(store,None,k)
        return
    w=WIDTHS[k]
    tmp=out.with_suffix('.partial')
    with src.open('rb') as f,tmp.open('wb') as g:
        for n in chunks(k):
            buf=f.read(n*w)
            assert len(buf)==n*w
            s=zlib.compress(b''.join(buf[i::w]for i in range(w)),5)
            g.write(struct.pack('<I',len(s)))
            g.write(s)
        assert not f.read(1)
    decode(store,None,k,tmp)
    os.replace(tmp,out)
def decode(store,cert,k,file=None):
    if cert is not None:
        out=cert/k
        if out.exists():
            assert sha(out)==HASHES[k],k
            return
        tmp=out.with_suffix('.partial')
    h=hashlib.sha256()
    w=WIDTHS[k]
    src=file or (store/(k+'.zz'))
    with src.open('rb') as f,open(tmp if cert is not None else os.devnull,'wb') as dest:
        for n in chunks(k):
            length,=struct.unpack('<I',f.read(4))
            assert 0<length<2**25
            packed=f.read(length)
            assert len(packed)==length
            z=zlib.decompressobj()
            s=z.decompress(packed,n*w+1)
            assert z.eof and len(s)==w*n and not z.unused_data and not z.unconsumed_tail
            raw=bytearray(n*w)
            for i in range(w):
                raw[i::w]=s[i*n:(i+1)*n]
            h.update(raw)
            dest.write(raw)
        assert not f.read(1)
    assert h.hexdigest()==HASHES[k],k
    if cert is not None:os.replace(tmp,out)
if __name__=='__main__':
    cert,store=map(Path,sys.argv[1:3])
    for k in WIDTHS:
        t=time.monotonic()
        encode(cert,store,k)
        print(k,RECORDS[k],(store/(k+'.zz')).stat().st_size,round(time.monotonic()-t,2),HASHES[k],flush=True)
