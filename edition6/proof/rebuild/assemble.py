"""Build the exact local source tree using a separately obtained axial-fpp-proof.zip.
The original archive is read as data. None of its scripts is executed."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site):
    raise SystemExit("Use python3 -IB -S without -O")

HOME=Path(__file__).resolve().parent
DIST=HOME.parent
ORIGINAL="99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7"
BASE="2b3b5e2f5bc3408f04ea9f71f81c8c1ca6eab7604bd0b9a5942dd8be99908844"
RULES="2db6012ce03cac27f48afdf1ad3c5f274eed6122846f48f1de16faa02e06548a"
PLAN="c49a9508976e6b92a77c19805505fd7828c56cb0be25502a390906fac6192bfc"

def check(h,msg):
    if not h:
        raise ValueError(msg)

def sha(data):
    return hashlib.sha256(data).hexdigest()

def exact(path,pin,size):
    check(path.resolve()==path and path.is_file()and path.stat().st_size<=size,path)
    data=path.read_bytes()
    check(sha(data)==pin,f"Unexpected bytes in {path.name}")
    return data

def adapt(t):
    t=re.sub(r'(Arithmetic|Marked|Packed|Signed|Fast|Both)897',r'\g<1>1184',t)
    return t.replace('import More','import W6').replace('namespace FPP','namespace FPP.U1184').replace('end FPP','end FPP.U1184')

def reassemble(archive,target):
    archive=Path(archive).absolute()
    target=Path(target).absolute()
    check(target.resolve()==target and not target.is_relative_to(DIST) and not DIST.is_relative_to(target),
          "Use an empty output outside the distribution")
    check(not archive.is_relative_to(target),"Input must not be in the output directory")
    exact(archive,ORIGINAL,433407)
    exact(HOME/"base/reconstruct.py",BASE,1<<20)
    sys.path.insert(0,str(HOME/"base"))
    import reconstruct as previous
    check(Path(previous.__file__).resolve()==HOME/"base/reconstruct.py","Wrong assembler")
    book=json.loads(exact(DIST/"inputs.json",PLAN,4<<20))
    change=json.loads(exact(HOME/"changes.json",RULES,32<<20))
    wanted={m.replace(".","/")+".lean":v["sha"]for m,v in book["modules"].items()}
    originals=previous.load_plan(archive)
    corpus={}
    for name,raw in originals.items():
        t=raw.decode("utf-8")
        corpus[name]=t
        corpus["@"+name]=adapt(t)
    check(len(change)==148 and len(originals)==100,"Wrong source set")
    made={}
    for name,recipe in change.items():
        check(name in wanted and "/"not in name and re.fullmatch(r"[A-Za-z_0-9]+\.lean",name),name)
        segments=[]
        matched=False
        for value in recipe:
            if isinstance(value,str):
                segments.append(value)
            else:
                source,start,stop=value
                check(type(start)is int and type(stop)is int and
                      0<=start<stop<=len(corpus[source]),"Invalid span")
                segments.append(corpus[source][start:stop])
                matched=True
        raw="".join(segments).encode("utf-8")
        check(matched and sha(raw)==wanted[name],name)
        made[name]=raw
    files=previous.payload(DIST/"src",made)
    check(len(files)==3427 and set(files)|set(made)==set(wanted),"Wrong path set")
    for name,src in files.items():
        check(sha(src if isinstance(src,bytes)else src.read_bytes())==wanted[name],name)
    previous.write_tree(target,made,files)
    check({x.relative_to(target).as_posix():sha(x.read_bytes())for x in target.rglob("*")
           if x.is_file()}==wanted,"Output drift")
    print(f"Verified {len(made)} reconstructed and {len(files)} packaged sources.",flush=True)

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--axial",type=Path,required=True)
    cli.add_argument("--out",type=Path,required=True)
    opts=cli.parse_args()
    reassemble(opts.axial,opts.out)
