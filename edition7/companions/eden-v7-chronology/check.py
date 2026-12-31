"""Offline Lean build and replay for the seventh Eden article. No package-manager calls."""
import datetime as dt
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
        and sys.version_info >= (3, 11)):
    raise SystemExit("Use Python >=3.11 with -IB -S and no optimisation")

ROOT = "Chronology7"
INPUT = "810bedcc7fffcc4c5b451ad8d7b548b827e8b261a3d5aef07fa1f8da720d6026"
COMPILER = ["-j1", "-DElab.async=false", "-DwarningAsError=true"]
STRICT = COMPILER[:2] + ["-DautoImplicit=false", "-DrelaxedAutoImplicit=false"] + COMPILER[2:]
EXTRA = [".olean", ".olean.private", ".olean.server", ".ir", ".ir.sig"]
AX = {"propext","Classical.choice","Quot.sound"}
risky = re.compile(r"\b(sorry|admit|sorryAx|native_decide|axiom|ofReduceBool|ofReduceNat|run_tac|unsafe|implemented_by|extern|initialize|run_cmd|macro|elab|IO|skipKernelTC|elab_rules|syntax)\b|#eval|#run|[\x00-\x08\u200b\u202a-\u202e\u2066-\u2069]")
bad = re.compile(r"\b(PANIC|warning|error|sorry|sorryAx|ofReduceBool|ofReduceNat|failed|native_decide|admit)\b",re.I)

def check(h, why):
    if not h:
        raise ValueError(why)

def digest(p):
    check(p.is_file() and p.resolve()==p, f"Expected a regular file at {p}")
    with p.open("rb") as f:
        return hashlib.file_digest(f,"sha256").hexdigest()

def key(x):
    return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(",",":")).encode()).hexdigest()

def loc(n,ext):
    check(re.fullmatch("[a-zA-Z_0-9.]+",n) and not set(n.split(".")) & {""}, "Invalid module name")
    return n.replace(".","/")+ext

def read(p):
    return json.loads(p.read_bytes())

def create(p,x):
    with p.open("x") as f:
        json.dump(x,f,sort_keys=True,indent=1)
        f.write("\n")

def now():
    return dt.datetime.now(dt.UTC).isoformat(timespec="seconds")

def load(folder):
    check(digest(folder/"inputs.json")==INPUT, "Source manifest changed")
    a=read(folder/"inputs.json")
    modules=a["modules"]
    check(a["root"]==ROOT and a["version"]==7 and len(a["order"])==len(modules)==117,"Wrong source graph")
    for f,h in a["setup"].items():
        check(digest(folder/f)==h,f)
    seen=set()
    outside=set()
    for k in a["order"]:
        v=modules[k]
        check(k not in seen and set(v["deps"])<=seen,k)
        check(v["outputs"] in ([".olean"],EXTRA) and v["flags"] in (COMPILER,STRICT,["-j1"]),k)
        outside.update(v["external"])
        seen.add(k)
    check(outside==set(a["libraries"]), "Inconsistent library set")
    check(set(closure(a,[ROOT]))==seen and len(outside)==82,"Unreachable source")
    return a

def closure(data, targets):
    todo=list(targets)
    selected=set()
    while todo:
        n=todo.pop()
        if n not in selected:
            selected.add(n)
            todo.extend(data["modules"][n]["deps"])
    return [k for k in data["order"] if k in selected]

def inventory(folder):
    vals={}
    for p in folder.rglob("*"):
        check(not p.is_symlink(),f"Unexpected symlink {p}")
        if not p.is_dir():
            vals[p.relative_to(folder).as_posix()]=digest(p)
    return vals

def check_sources(src,data,scan=True):
    expected={loc(k,".lean"):v["sha"] for k,v in data["modules"].items()}
    actual=inventory(src)
    check(expected==actual,"The assembled source tree does not match inputs.json")
    if not scan:
        return
    for k,v in data["modules"].items():
        p=src/loc(k,".lean")
        t=p.read_text(encoding="utf-8")
        if k=="Final13":
            phrase="No log or foreign code is used as an axiom."
            check(t.count(phrase)==1,k)
            t=t.replace(phrase,"")
        if k in data["readers"]:
            check(v["sha"]==data["readers"][k] and "mkRawNatLit" in t and
                  all(m[0] in ("elab","elab_rules","syntax") for m in risky.finditer(t)),k)
        else:
            check(not risky.search(t),f"Unapproved source construct in {k}")
        found=re.findall(r"(?m)^(?:public |meta |private )?import +([.a-zA-Z_0-9]+)",t)
        check([i for i in found if i in data["modules"]]==v["deps"] and
              [i for i in found if i not in data["modules"]]==v["external"],f"Import mismatch in {k}")
        check(bool(re.search(r"(?m)^module\s*$",t))==(len(v["outputs"])==5),k)
        check(re.findall(r"(?m)^#print axioms (\S+)",t)==v["checks"],k)
    print("Validated",len(actual),"sources. Numeral readers, if present, are pinned.",flush=True)

def reports(text,names=None):
    check(not bad.search(text),"Compiler output contains a diagnostic")
    pairs=re.findall(r"^'(.+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$",text,re.M)
    results=[]
    for n,t in pairs:
        values=re.split(r",[ \t]*(?:\r?\n[ \t]+)?",t) if t else []
        check(set(values)<=AX and len(values)==len(set(values)),f"Unexpected axioms for {n}")
        results.append([n,values])
    if names is not None:
        check(len(names)==len(results) and all(n==a or n.endswith("."+a) for a,(n,_) in zip(names,results)),
              f"Missing or reordered axiom checks {names[:4]} / {results[:4]}")
    return results

def tools(folder,work,data,portable):
    bins=Path(os.environ["EDEN_LEAN_BIN"]).resolve()
    lake=Path(os.environ["EDEN_PROJECT"]).resolve() if "EDEN_PREBUILT" not in os.environ else None
    cfg=read(folder/"lake-manifest.json")
    check(len(cfg["packages"])==9 and (folder/"lean-toolchain").read_text().strip()=="leanprover/lean4:v4.33.1","Wrong pin set")
    env=dict(HOME=os.environ["HOME"],TMPDIR=str(work/"tmp"),PATH=str(bins)+":/usr/bin:/bin",
             TZ="UTC",LC_ALL="C",LEAN_NUM_THREADS="1")
    libs=[]
    if lake is None:
        check(not portable, "Prebuilt dependency archives require exact olean identity")
        libbase=Path(os.environ["EDEN_PREBUILT"]).resolve()
        libs=[(libbase/p["name"]).resolve() for p in cfg["packages"] if p["name"]!="Cli"]
        check(all(p.is_dir() for p in libs),"Missing library root")
    else:
        for pkg in cfg["packages"]:
            d=(lake/cfg["packagesDir"]/pkg["name"]).resolve()
            def git(*args):
                return subprocess.check_output(["git","-C",d,*args],text=True,
                    env=dict(env,GIT_OPTIONAL_LOCKS="0",GIT_NO_LAZY_FETCH="1")).strip()
            check(git("rev-parse","HEAD")==pkg["rev"] and not git("status","--porcelain","-uno"),pkg["name"])
            lib=d/".lake/build/lib/lean"
            if lib.is_dir():libs.append(lib)
            else:check(pkg["name"]=="Cli","Missing built dependency")
    v=subprocess.check_output([bins/"lean","--version"],text=True,env=env).strip()
    check("version 4.33.1,"in v and "819816b2e0a3bf405af45ae5c7af2491d8f5bee6"in v,"Toolchain revision")
    info=dict(lean=digest((bins/"lean").resolve()),checker=digest((bins/"leanchecker").resolve()),version=v)
    if not portable:check(info==data["toolchain"],"Compiler binary drift. Use --portable only for a different build of the pinned source.")
    search=[*libs,bins.parent/"lib/lean"]
    for k in data["modules"]:
        check(not any((r/loc(k,".olean")).exists()for r in search),f"Ambiguous local module {k}")
    outside={}
    for n in data["libraries"]:
        p,=(r/loc(n,".olean")for r in search if (r/loc(n,".olean")).is_file())
        outside[n]=digest(p.resolve())
    if not portable: check(outside==data["libraries"],"Dependency binary drift")
    profile=dict(toolchain=info,libraries=outside,portable=portable,plan=INPUT)
    env["LEAN_PATH"]=os.pathsep.join(map(str,[work/"obj",*libs]))
    return bins,env,profile

def run(cmd,env,cwd,log):
    before=now()
    with log.open("xb")as out:
        start=time.monotonic_ns()
        p=subprocess.Popen(cmd,env=env,cwd=cwd,stdout=out,stderr=subprocess.STDOUT)
        pid,raw,res=os.wait4(p.pid,0)
        elapsed=time.monotonic_ns()-start
        check(pid==p.pid and elapsed>0,"Missing process measurement")
        p.returncode=os.waitstatus_to_exitcode(raw)
    return dict(exit=p.returncode,elapsed_ns=elapsed,seconds=elapsed/1e9,cpu=res.ru_utime+res.ru_stime,
                rss_bytes=res.ru_maxrss*(1 if sys.platform=="darwin"else 1024),
                log=digest(log),start=before,stop=now())

class Build:
    def __init__(self,dist,work,data,portable=False):
        self.dist,self.work,self.data,self.portable=dist,work,data,portable
        self.src,self.obj,self.rec,self.tmp=(work/k for k in ("src","obj","accepted","attempts"))
        for d in (self.obj,self.rec,self.tmp,work/"tmp"):
            d.mkdir(exist_ok=True)
            check(d.resolve()==d,"Invalid output tree")
        self.bin,self.env,self.profile=tools(dist,work,data,portable)
        path=self.work/"runtime.json"
        if not path.exists():
            check(not any(self.obj.iterdir())and not any(self.rec.iterdir()),"An empty object tree is required")
            create(path,self.profile)
            create(self.work/"start.json",dict(initial_objects=0,created=now(),plan=INPUT,runtime=key(self.profile)))
        check(self.profile==read(path),"Runtime changed, use an empty directory")
        self.cache={}
        self.seen={}
    def outputs(self,k,record):
        v=self.data["modules"][k]
        paths=[loc(k,ex) for ex in v["outputs"]]
        check(set(paths)==set(record["outputs"]),k)
        for p in paths:
            check(digest(self.obj/p)==record["outputs"][p],f"Stale object {p}")
    def validate(self,k):
        if k in self.cache:return self.cache[k]
        m=self.data["modules"][k]
        p=self.rec/(k+".json")
        check(p.exists(),f"Missing compiled module {k}")
        r=read(p)
        check(r["name"]==k and type(r["exit"])is int and r["exit"]==0 and
              r["runtime"]==key(self.profile) and r["flags"]==m["flags"]and r["seconds"]>0,k)
        check(r["source"]==m["sha"]==digest(self.src/loc(k,".lean")),f"Wrong source binding {k}")
        uses={i:key(self.validate(i))for i in m["deps"]}
        check(r["uses"]==uses,f"Changed dependency {k}")
        out=self.rec/(k+".log")
        check(r["log"]==digest(out)and reports(out.read_text(),m["checks"])==r["answers"],k)
        self.outputs(k,r)
        self.cache[k]=r
        self.seen.update(r["outputs"])
        return r
    def trial(self,name):
        return Path(tempfile.mkdtemp(prefix=name+"-",dir=self.tmp))
    def build_one(self,k):
        p=self.rec/(k+".json")
        if p.exists():return self.validate(k)
        target=self.data["modules"][k]
        deps={i:key(self.validate(i))for i in target["deps"]}
        def repeat():
            check(digest(self.src/loc(k,".lean"))==target["sha"],k)
            for i in target["deps"]:
                self.outputs(i,self.cache[i])
                check(key(read(self.rec/(i+".json")))==deps[i],f"Receipt changed at {i}")
        repeat()
        out=self.rec/(k+".log")
        check(not out.exists()and all(not(self.obj/loc(k,e)).exists()for e in target["outputs"]),k)
        temp=self.trial(k)
        t=temp/"unit.olean"
        log=temp/"stdout.log"
        stats=run([self.bin/"lean",*target["flags"],"-o",t,loc(k,".lean")],self.env,self.src,log)
        create(temp/"run.json",stats)
        if stats["exit"]!=0:
            raise ValueError((k,stats["exit"],log.name,temp.name,log.read_text()[:500]))
        r=dict(**stats,name=k,source=target["sha"],flags=target["flags"],runtime=key(self.profile),
               uses=deps,answers=reports(log.read_text(),target["checks"]),
               outputs={loc(k,e):digest(t.with_suffix(e)) for e in target["outputs"]})
        repeat()
        check(set(x.name for x in temp.iterdir())=={"unit"+e for e in target["outputs"]}|{"run.json","stdout.log"},k)
        for ext in target["outputs"]:
            dst=self.obj/loc(k,ext)
            dst.parent.mkdir(parents=True,exist_ok=True)
            t.with_suffix(ext).rename(dst)
        log.rename(out)
        create(p,r)
        self.cache[k]=r
        self.seen.update(r["outputs"])
        print("ACCEPT",k,round(r["seconds"],3),r["rss_bytes"],flush=True)
        return r
    def complete(self):
        for k in self.data["order"]:self.validate(k)
        check(self.seen==inventory(self.obj),"Extra or missing compiled artifacts")
        check(set(p.name for p in self.rec.iterdir())=={k+ext for k in self.data["order"]for ext in (".log",".json")},"Receipt inventory")
        return dict(objects=key(self.seen),records=key(self.cache),runtime=key(self.profile),
                    modules=len(self.cache),files=len(self.seen),plan=INPUT)
    def replay(self,audit):
        before=dict(**self.complete(),audit=audit)
        check_sources(self.src,self.data,False)
        check(digest((self.bin/"leanchecker").resolve())==self.profile["toolchain"]["checker"],"Checker drift")
        args=["leanchecker","-v","--fresh",ROOT]
        t=self.trial("fresh")
        create(t/"start.json",dict(binding=before,command=args,when=now()))
        stats=run([self.bin/args[0],*args[1:]],self.env,self.obj,t/"output.log")
        create(t/"result.json",stats)
        check(stats["exit"]==0 and (t/"output.log").read_bytes()==b"replaying Chronology7 with --fresh\n","Full replay failed")
        check_sources(self.src,self.data,False)
        check(self.profile==tools(self.dist,self.work,self.data,self.portable)[2],"Replay runtime drift")
        self.cache.clear();self.seen.clear()
        check(dict(**self.complete(),audit=audit)==before,"Changed inputs during replay")
        check(digest(t/"output.log")==stats["log"],"Checker receipt changed")
        cert=dict(binding=before,command=args,stats=stats,attempt=t.name,started=digest(t/"start.json"))
        create(self.work/"replay.json",cert)
        print("Fresh replay passed",stats["seconds"],stats["rss_bytes"],flush=True)
        return cert

def main():
    import argparse, shutil
    p=argparse.ArgumentParser(description="Local verification of the pinned Lean source graph")
    p.add_argument("work",type=Path)
    p.add_argument("--portable",action="store_true")
    p.add_argument("--build-only",action="store_true")
    p.add_argument("--check-only",action="store_true")
    p.add_argument("--through",nargs="+")
    opts=p.parse_args()
    folder=Path(__file__).resolve().parent
    work=opts.work.resolve()
    check(work!=folder and not work.is_relative_to(folder/"src"),"Separate work area required")
    work.mkdir(parents=True,exist_ok=True)
    with (work/"build.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        db=load(folder)
        check_sources(folder/"src",db)
        if not (work/"src").exists():shutil.copytree(folder/"src",work/"src")
        check_sources(work/"src",db,False)
        build=Build(folder,work,db,opts.portable)
        for k in (closure(db,opts.through) if opts.through else db["order"]):
            if (work/"PAUSE").exists():return 75
            build.validate(k) if opts.check_only else build.build_one(k)
        if opts.through:return 0
        binding=build.complete()
        print("Entire graph",binding,flush=True)
        check_sources(work/"src",db,False)
        if opts.build_only or opts.check_only:return 0
        audit={"source":INPUT,"root":ROOT,"kernel":True}
        prior=work/"replay.json"
        if prior.exists():
            rec=read(prior)
            log=work/"attempts"/rec["attempt"]/"output.log"
            check(rec["binding"]==dict(**binding,audit=audit) and rec["stats"]["exit"]==0 and
                  rec["stats"]["log"]==digest(log) and log.read_text()=="replaying "+ROOT+" with --fresh\n",
                  "Invalid completed replay")
            print("Checked earlier replay receipt",rec["stats"]["seconds"],flush=True)
        else:build.replay(audit)
        return 0
if __name__=="__main__":
    sys.exit(main())
