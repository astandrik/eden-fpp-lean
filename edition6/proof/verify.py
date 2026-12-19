#!/usr/bin/env python3
"""Offline verification of Anton Standrik's v6 Eden proof. Python 3.12, no network or installations."""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

if not (__debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit("Run with python3.12 -IB -S and no optimisation")
root=Path(__file__).resolve().parent

def manifest():
    files={}
    for line in (root/"SHA256SUMS").read_text().splitlines():
        h,p=line.split("  ",1)
        assert re.fullmatch("[0-9a-f]{64}",h)and p not in files and not Path(p).is_absolute()
        assert not set(p.split("/")) & {".","..",""}
        files[p]=h
    actual={}
    for p in root.rglob("*"):
        assert not p.is_symlink(),p
        if p.is_file()and p!=root/"SHA256SUMS":
            with p.open("rb")as handle:
                actual[p.relative_to(root).as_posix()]=hashlib.file_digest(handle,"sha256").hexdigest()
    assert actual==files,("Distribution drift",sorted(actual.keys()^files.keys())[:5],
        [k for k in actual.keys()&files.keys()if actual[k]!=files[k]][:5])
    return files

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("step",choices=["check","prepare","build","audit","replay","full","readback"])
    cli.add_argument("--work",type=Path,help="A dedicated directory outside this package")
    cli.add_argument("--axial",type=Path,help="The original v1.0.0 archive, needed only on first assembly")
    cli.add_argument("--portable",action="store_true",help="Same source revisions with locally built binaries")
    cli.add_argument("--until",help="Stop the build after this module's import closure, for pilots only")
    opts=cli.parse_args()
    before=manifest()
    sys.path[:0]=[str(root),str(root/"checks")]
    import kernel_build as core
    import audit
    assert Path(core.__file__)==root/"kernel_build.py" and Path(audit.__file__)==root/"checks/audit.py"
    data=core.load(root)
    if opts.step=="check":
        print("Verified payload hashes and source manifest.",len(data["order"]),"modules.")
        return
    if opts.until:
        assert opts.step=="build"and opts.until in data["modules"]
    if opts.work is None:cli.error("--work is required for this step")
    w=opts.work.absolute()
    assert w.resolve()==w and not w.is_relative_to(root)and not root.is_relative_to(w)
    w.mkdir(parents=True,exist_ok=True)
    with (w/"verify.lock").open("a")as guard:
        fcntl.flock(guard,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if not (w/"src").exists():
            assert opts.step in ("full","prepare","build")and opts.axial,"Supply --axial with the original archive"
            assert set(w.iterdir())=={w/"verify.lock"},"Use a new work directory"
            subprocess.run([sys.executable,"-IB","-S",root/"rebuild/assemble.py","--axial",opts.axial.absolute(),
                            "--out",w/"src"],check=True,cwd=w)
        core.check_sources(w/"src",data)
        if opts.step=="prepare":return
        build=core.Build(root,w,data,opts.portable)
        if opts.step in ("full","build"):
            for k in core.closure(data,[opts.until or data["root"]]):
                if (w/"PAUSE").exists():
                    print("Stopped before",k,"because the work directory contains PAUSE.")
                    raise SystemExit(75)
                build.build_one(k)
            if opts.until and opts.until!=data["root"]:
                print("Only a partial build was requested.",len(build.cache),"modules.")
                return
        tag=build.complete()
        print("All compiled artifacts and receipts matched.",json.dumps(tag,sort_keys=True),flush=True)
        if not opts.portable and (root/"reference/fingerprints.json").is_file():
            ref=core.read(root/"reference/fingerprints.json")
            assert tag["objects"]==ref["objects"] and ref["plan"]==tag["plan"]
        if opts.step=="build":return
        if opts.step in ("full","audit")and not (w/"audit.json").exists():
            audit.audit(build)
        evidence=audit.reread(build)
        print("All type, negative and reachability tests matched.",evidence["result"],flush=True)
        if opts.step=="audit":return
        if opts.step in ("full","replay")and not (w/"replay.json").exists():
            build.replay(evidence)
        r=core.read(w/"replay.json")
        assert r["binding"]==dict(**tag,audit=evidence)
        assert r["command"]==["leanchecker","-v","--fresh","ArticleV6"]
        run=w/"attempts"/r["attempt"]
        assert run.parent==w/"attempts" and run.resolve()==run
        assert r["started"]==core.digest(run/"start.json")
        start=core.read(run/"start.json")
        assert start["binding"]==r["binding"] and start["command"]==r["command"]
        assert set(start)=={"when","binding","command"} and isinstance(start["when"],str)
        assert r["stats"]==core.read(run/"result.json")and type(r["stats"]["exit"])is int and r["stats"]["exit"]==0
        assert r["stats"]["log"]==core.digest(run/"output.log")
        assert (run/"output.log").read_bytes()==b"replaying ArticleV6 with --fresh\n"
        assert r["stats"]["seconds"]>0 and before==manifest()
        print("Verified full fresh replay of ArticleV6.",round(r["stats"]["seconds"],3),"seconds.")

if __name__=="__main__":main()
