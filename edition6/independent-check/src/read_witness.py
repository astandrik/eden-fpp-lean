"""Read the pinned witness as data. Never import, compile or execute the submitted program."""
import base64,hashlib,json,re,sys,zlib
from pathlib import Path
assert __debug__ and sys.flags.dont_write_bytecode and sys.flags.isolated and sys.flags.no_site
root=Path(__file__).resolve().parents[1]
raw=root.parents[1]/'external'
def sha(b):return hashlib.sha256(b).hexdigest()
def load(f):
    def unique(pairs):
        d=dict(pairs)
        assert len(pairs)==len(d)
        return d
    return json.loads(f,object_pairs_hook=unique)
def spare(p,b):
    if not p.exists():
        with p.open('xb')as o:o.write(b)
    assert p.read_bytes()==b
def payload():
    meta=load((raw/'pr.json').read_bytes())
    assert meta['sha']=='44683b45e54f364924a109173fddf13a7e4244c9'
    assert meta['source']=='s-d-h/left-to-solve-biology'
    files={}
    for key in ('README.md','run.py','claim.json'):
        b=(raw/key).read_bytes()
        assert meta['files'][key]['sha256']==sha(b)
        assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==meta['files'][key]['blob']
        files[key]=b
    assert sha(files['run.py'])=='2fb5a9f73b71a3d64bd46992b755a4aeebed45548e71d5e05955303d276327e4'
    enc,=re.findall(rb'^UPPER_PAYLOAD_B85 = "([^"]+)"$',files['run.py'],re.M)
    z=zlib.decompressobj()
    b=z.decompress(base64.b85decode(enc),4*1024*1024)
    assert z.eof and not z.unused_data and not z.unconsumed_tail
    return load(b)
if __name__=='__main__':
    p=payload()
    s=(json.dumps(p,sort_keys=True,separators=(',',':'))+'\n').encode()
    spare(root/'data'/'integer.json',s)
    print('witness',len(s),sha(s))
    for d in (p,p['ALIEN_UPPER_GAUGE_V3']):
        for k,v in d.items():
            if isinstance(v,list):
                row=v
                sh=[]
                while isinstance(row,list):
                    sh.append(len(row))
                    if row:row=row[0]
                    else:break
                print(k,sh,repr(v)[:99])
            elif isinstance(v,dict):print(k,len(v),list(v)[:7])
            else:print(k,repr(v)[:85])
