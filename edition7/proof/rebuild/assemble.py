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
RULES="ad499903a736aceef72886b7ce733b49a744645e2d16b91cc4014b4bed070c76"
REVISIONS="6d0cc9e0a4a5be5e8775a80300a2615de947099802898b40689bb467689d9c5c"
PLANS={'current': '7fa025e07c6fb8254dee9647fb960682129c820ada8bff95ee2c59cbb1a5db32', 'first': '2c2d33dcdda865ea803f4e766ae66a6f72c9577a996e150ca19e437f69ca01cd', 'upper': '19fde2ca87e8835715c9afc3e667d62e9803cc1c162a82ff7e30815ffac936f0'}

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

def next_version(t):
    t=re.sub(r'(?<=[a-zA-Z])1184\b','1329',t)
    return t.replace('import W6','import W7').replace('244506386786418781','244709069338783178')

def reassemble(archive, target, variant="current"):
    check(variant in PLANS,"Unknown variant")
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
    base=DIST/"variants"/"first"/"inputs.json"
    book=json.loads(exact(base,PLANS["first"],4<<20))
    change=json.loads(exact(HOME/"changes.json",RULES,32<<20))
    wanted={m.replace(".","/")+".lean":v["sha"]for m,v in book["modules"].items()}
    originals=previous.load_plan(archive)
    corpus={}
    for name,raw in originals.items():
        t=raw.decode("utf-8")
        corpus[name]=t
        corpus["@"+name]=adapt(t)
        corpus["%"+name]=next_version(adapt(t))
    check(len(change)==185 and len(originals)==100,"Wrong source set")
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
    updates=json.loads(exact(HOME/"revisions.json",REVISIONS,32<<20))
    check(len(updates)==30 and updates.keys()<=made.keys(),"Unexpected revision set")
    modern=json.loads(exact(DIST/"inputs.json",PLANS["current"],4<<20))
    if variant!="first":
        for name,recipe in updates.items():
            text=made[name].decode("utf-8")
            parts=[]
            cursor=0
            for step in recipe:
                if isinstance(step,str):
                    parts.append(step)
                else:
                    a,b=step
                    check(type(a) is int and type(b) is int and cursor<=a<b<=len(text),name)
                    cursor=b
                    parts.append(text[a:b])
            check(cursor>0,name)
            made[name]="".join(parts).encode("utf-8")
        book=modern
        if variant=="upper":
            book=json.loads(exact(DIST/"variants"/"upper"/"inputs.json",PLANS["upper"],4<<20))
            check(book["modules"].items()<=modern["modules"].items(),"Incorrect upper subset")
    wanted={n.replace(".","/")+".lean":m["sha"]for n,m in book["modules"].items()}
    check(all(sha(body)==wanted.get(name)for name,body in made.items()),"Recipe output changed")
    files=previous.payload(DIST/"src",made)
    check(len(files)==5522,"Missing source")
    if variant=="first":
        extra=previous.payload(DIST/"variants"/"first"/"src",made)
        check(len(extra)==1963 and extra.keys()<=wanted.keys(),"Incorrect first-pair sources")
        files.update(extra)
    files={k:v for k,v in files.items()if k in wanted}
    check(not files.keys()&made.keys()and files.keys()|made.keys()==wanted.keys(),"Different source set")
    for name,source in files.items():
        check(sha(source if isinstance(source,bytes)else source.read_bytes())==wanted[name],name)
    previous.write_tree(target,made,files)
    check({x.relative_to(target).as_posix():sha(x.read_bytes())for x in target.rglob("*")
           if x.is_file()}==wanted,"Output drift")
    print("Verified",variant,len(made),"reconstructed and",len(files),"packaged sources.",flush=True)
