#!/usr/bin/env python3
"""Offline verifier for the seventh edition. No downloads, no Lake invocations."""
from pathlib import Path
import argparse, fcntl, hashlib, json, os, re, subprocess, sys
if not (__debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
        and sys.version_info >= (3,11)):
    raise SystemExit("Use Python 3.11+ with -IB -S and no optimization")
root = Path(__file__).resolve().parent
profiles = dict(current=("ArticleRim7",5707,5723,9450),
                first=("ArticleV7",6443,6459,9959), upper=("UpperRim7",2384,2384,5295))

def sha(p):
    assert p.is_file() and p.resolve()==p, p
    with p.open("rb") as source:
        return hashlib.file_digest(source,"sha256").hexdigest()

def payload():
    published={}
    for line in (root/"SHA256SUMS").read_text().splitlines():
        h,x=line.split("  ",1)
        assert re.fullmatch("[a-f0-9]{64}",h) and x not in published and x!="SHA256SUMS"
        assert not Path(x).is_absolute() and not set((".","..",""))&set(x.split("/"))
        published[x]=h
    actual={}
    for p in root.rglob("*"):
        assert not p.is_symlink(),p
        if p.is_file() and p!=root/"SHA256SUMS":
            actual[p.relative_to(root).as_posix()]=sha(p)
    assert actual==published,("Package differs from SHA256SUMS",sorted(published.keys()^actual.keys())[:4],
        sorted(k for k in actual.keys()&published.keys() if actual[k]!=published[k])[:4])
    return actual

def load(variant):
    dist=root if variant=="current" else root/"variants"/variant
    sys.path[:0]=[str(dist),str(root/"checks"),str(root/"rebuild")]
    import check as c, assemble
    assert Path(c.__file__)==dist/"check.py" and Path(assemble.__file__)==root/"rebuild/assemble.py"
    plan=c.load(dist)
    assert c.INPUT==assemble.PLANS[variant]
    rows=plan["modules"]
    assert (plan["root"], len(rows),sum(len(e["outputs"])for e in rows.values()),
            sum(len(e["checks"])for e in rows.values()))==profiles[variant]
    assert c.closure(plan,[c.ROOT])==plan["order"]
    return c,dist,plan,assemble

def prepare(c,dist,plan,assemble,variant,work,axial):
    meta={"variant":variant,"manifest":c.INPUT,"driver":sha(dist/"check.py"),
          "root":c.ROOT,"external":assemble.ORIGINAL}
    identity=work/"selection.json"
    if not identity.exists():
        assert {p.name for p in work.iterdir()}=={"build.lock"},"Choose a new work directory"
        c.create(identity,meta)
    assert identity.resolve()==identity and c.read(identity)==meta,"Work directory belongs to another tree"
    for name in ["inputs.json","check.py",*plan["setup"]]:
        dst=work/name
        if not dst.exists():
            with dst.open("xb") as f:f.write((dist/name).read_bytes())
        assert sha(dst)==sha(dist/name)
    if axial is not None:
        assert sha(axial)==assemble.ORIGINAL,"Wrong external source ZIP"
    if not (work/"src").exists():
        assert axial is not None, "Supply --axial for the first assembly"
        assemble.reassemble(axial,work/"src",variant)
    assert (work/"src").resolve()==work/"src"
    c.check_sources(work/"src",plan)

def confirm(c,work,binding):
    record=c.read(work/"replay.json")
    command=["leanchecker","-v","--fresh",c.ROOT]
    assert record["binding"]==binding and record["command"]==command
    assert re.fullmatch(r"fresh-[-_a-zA-Z0-9]+",record["attempt"])
    folder=work/"attempts"/record["attempt"]
    assert sha(folder/"start.json")==record["started"]
    start=c.read(folder/"start.json")
    assert start["binding"]==binding and start["command"]==command
    stats=record["stats"]
    assert stats==c.read(folder/"result.json") and type(stats["exit"])is int and stats["exit"]==0
    assert stats["elapsed_ns"]>0 and stats["seconds"]==stats["elapsed_ns"]/1e9
    assert stats["log"]==sha(folder/"output.log")
    assert (folder/"output.log").read_bytes()==f"replaying {c.ROOT} with --fresh\n".encode()
    print("Validated single-root replay record",c.ROOT,stats["seconds"],"s",flush=True)
    return record

def execute(opts):
    files=payload()
    c,dist,plan,assemble=load(opts.variant)
    print("Package hashes match.",len(files),"files.",opts.variant,*profiles[opts.variant],flush=True)
    if opts.action=="check":return
    if opts.action=="reference":
        assert opts.variant=="current"
        subprocess.run([sys.executable,"-IB","-S",root/"variants/first/history.py"],check=True)
        from readback import reference
        reference(c,root,plan)
        return
    assert opts.work is not None, "Supply --work"
    work=opts.work.absolute()
    assert work.resolve()==work and not work.is_relative_to(root) and not root.is_relative_to(work)
    if opts.axial is not None:
        opts.axial=opts.axial.resolve(strict=True)
        assert not opts.axial.is_relative_to(work)
    if opts.action in ("prepare","build","full"):work.mkdir(parents=True,exist_ok=True)
    assert (work/"build.lock").resolve()==work/"build.lock"
    with (work/"build.lock").open("a")as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if opts.action in ("audit","replay","record"):
            assert (work/"selection.json").exists() and (work/"src").is_dir()
        prepare(c,dist,plan,assemble,opts.variant,work,opts.axial)
        if opts.action=="prepare":return
        if opts.through:
            assert opts.action=="build" and all(n in plan["modules"]for n in opts.through)
        build=c.Build(dist,work,plan,opts.portable)
        if opts.action in ("build","full"):
            names=c.closure(plan,opts.through) if opts.through else plan["order"]
            for n in names:
                if (work/"PAUSE").exists():raise SystemExit(75)
                build.build_one(n)
            if opts.through:
                assert set(names)==set(build.cache)
                print("Validated restricted build",len(names),"modules. Targets",*opts.through)
                return
        articles=build.complete()
        objects={n:r['outputs']for n,r in build.cache.items()}
        assert articles["modules"]==len(objects)==profiles[opts.variant][1]
        assert articles["files"]==profiles[opts.variant][2]
        checked=dict(articles=articles,objects=objects)
        saved=work/"built.json"
        if not saved.exists():c.create(saved,checked)
        assert c.read(saved)==checked
        print("Validated compiler records",c.ROOT,articles["modules"],articles["records"],flush=True)
        if opts.action=="build":return
        if opts.action in ("full","replay","record"):
            if not (work/"replay.json").exists():
                assert opts.action!="record","Missing replay"
                build.replay(c.key(checked))
            confirm(c,work,dict(**articles,audit=c.key(checked)))
        if opts.action=="audit" or (opts.action=="full" and opts.variant=="current"):
            assert opts.variant=="current"
            from audit import challenge
            challenge(c,root,plan,work,build.bin,build.env,build.profile,objects,opts.out)
        assert c.inventory(work/"obj")==build.seen and c.tools(dist,work,plan,opts.portable)[2]==build.profile
        c.check_sources(work/"src",plan,False)

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("action",choices=("check","reference","prepare","build","replay","record","audit","full"))
    p.add_argument("--variant",choices=profiles,default="current")
    for param in ("work","axial","out"):p.add_argument("--"+param,type=Path)
    p.add_argument("--through",nargs="+",help="Build only these module closures")
    p.add_argument("--portable",action="store_true",help="Check source revisions in EDEN_PROJECT instead of binary identity")
    execute(p.parse_args())
