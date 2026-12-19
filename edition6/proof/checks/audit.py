"""Literal type, use, and corruption tests for the actual final declarations."""
from pathlib import Path
import hashlib
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site):
    raise SystemExit("Use -IB -S")
here=Path(__file__).resolve().parent
sys.path[:0]=[str(here),str(here.parent)]
import targets
import consume
import kernel_build as core
from kernel_build import check, digest, read, create, key
assert Path(targets.__file__)==here/"targets.py"and Path(core.__file__)==here.parent/"kernel_build.py"

def prepare(src):
    assert digest(src/"AxisIndependent.lean")=="195a1f7b5a8347bfd87402c381733b092592c683f85993a5bb95ea42e3ad8335"
    assert digest(here/"pins.json")=="03cebb418fb6f5e5d5bdfe6b94515d8a9eaa76350125cbe1c4d35cb0a7ee1002"
    assert digest(here/"TraceV6.lean")=="f8375da52657714eab4f436f73e7a08f4af0584fe061dc045b3f557574c5392f"
    for term,ty in targets.specs().items():
        k=term.split(".")[-1]
        owner="V6Lower"if k in ("lower","lower_requested","lower_strict")else"ArticleV6"
        code=(src/(owner+".lean")).read_text()
        result,=re.findall(r"(?ms)^theorem "+k+r"\b(.*?) :=",code)
        t=result.strip()
        if k=="effective":
            t=t.replace("(r L : ℕ) (h : 16*(r+1)*4^r ≤ L) :","∀ r L : ℕ, 16*(r+1)*4^r ≤ L →")
        else:
            t=t.removeprefix(":")
        check("".join(t.split())=="".join(ty.split()),"Unexpected source type for "+term)
    tests,index=targets.make()
    assert digest(here/"MeaningV6.lean")=="65e94ffda736cca1f25a4aea4787f8ee7818bc082f94bb3a12dadd33119bb28e"
    tests["MeaningV6"]=(here/"MeaningV6.lean").read_text()
    assert digest(here/"CheckRaw.lean")=="61bb1a3ba9291c3b88166ac9dfc1f4f9e4ba646669f90e900c8855e1a5f371d7"
    tests["CheckRaw"]=(here/"CheckRaw.lean").read_text()
    assert digest(here/"CheckLow.lean")=="a2368a8989638be02809cbbfbabb441c1275662a8d2650d0e96d9eafd6b3c0af"
    tests["CheckLow"]=(here/"CheckLow.lean").read_text()
    assert digest(here/"CheckCut.lean")=="616a375e351f5ec899e0cf74868699d49b1656279e5b3d4afea96f6b3fb32a7a"
    tests["CheckCut"]=(here/"CheckCut.lean").read_text()
    assert digest(here/"CheckUpper.lean")=="2c78c319ed07620b09bb5bea55ed36b4f8a34d8dd15ad6dae48bbc8e04897e1b"
    tests["CheckUpper"]=(here/"CheckUpper.lean").read_text()
    assert digest(here/"CheckSites.lean")=="0f85615ed72b19e806a4e299af4029afd7c2b111a2a341a2380a625e23515c62"
    tests["CheckSites"]=(here/"CheckSites.lean").read_text()
    tests["TraceV6"]=(here/"TraceV6.lean").read_text()
    return tests,index

def records(path,owned):
    data={}
    for row in path.read_text().splitlines():
        parts=row.split("\t")
        check(len(parts)>=3,"Incomplete graph record")
        mod,kind,item=parts[:3]
        check(mod in owned and kind in {"def","thm","nat","opaque","inductive","ctor","rec"},mod)
        check(item not in data and all(p[0] in "BTVS"for p in parts[3:]),item)
        data[item]=(mod,kind,[v[1:]for v in parts[3:]])
    for item,(_,_,edges)in data.items():
        check(set(edges)<=data.keys(),item)
    return data

def walk(data,seed):
    agenda=list(seed)
    seen=set()
    while agenda:
        item=agenda.pop()
        if item not in seen:
            seen.add(item)
            agenda.extend(data[item][2])
    return seen

def binds(nodes,needed,where):
    extra=set(needed)-nodes
    check(not extra,(where,len(extra),sorted(extra)[:5]))

def check_graph(path,owned,roots):
    nodes=records(path,owned)
    check(walk(nodes,roots)==nodes.keys(),"Unattached declaration")
    # An occurrence confined to a type cannot establish use of a finite proof.
    net,counts=consume.edges(path,"BV")
    def close(s):return consume.reach(net,"EdenSix."+s)
    common=close("common")
    lower=close("lower")
    upper=close("upper")
    finite=close("million")
    axis=close("axial")
    binds(common,["EdenSix.lower","EdenSix.upper","EdenSix.million","IndependentAxis.limits",
        "IndependentAxis.identify","EdenRect.correct","EdenRect.effective","EdenRect.converges"],"shared result")
    binds(axis,["IndependentAxis.limits","IndependentAxis.identify","IndependentAxis.passage",
        "IndependentAxis.cost","IndependentAxis.graph","IndependentAxis.law","EdenSix.lower","EdenSix.upper"],"axis")
    binds(finite,["IndependentAxis.line","IndependentAxis.passage","IndependentAxis.law",
        "IndependentAxis.raw_mean","IndependentAxis.pair","EdenBands.mean_top","EdenBands.price",
        "EdenBands.first_invoice","EdenBands.Local.unit_price","EdenBands.Local.recursion",
        "EdenBands.short_time","EdenSix.upper","EdenSix.lower"],"finite")
    binds(lower,["EdenTri.LazyHeat.lower","EdenTri.LazyHeat.fixed_start","EdenTri.GridFee.checked",
        "EdenTri.GridFee.all_checked","EdenTri.GridFee.book_proved","EdenTri.GridFee.twin_at",
        "EdenTri.GridFee.paid_left","EdenTri.GridFee.paid_right","EdenTri.Raw.fitted_of"],"lower")
    binds(upper,["EdenUpper1184.upper","EdenUpper1184.all_signs","Marked1184.upper_of_base",
        "Fast1184.packet_eq","Fast1184.gridChecks","Signed1184.Route.all_classes","Serial1184.Grid.checked"],"upper")
    full_lower=walk(nodes,["EdenSix.lower"])
    full_upper=walk(nodes,["EdenSix.upper"])
    check("EdenSix.upper"not in full_lower and "EdenSix.lower"not in full_upper,"Entangled bounds")
    expected={"centres":set(),"tokens":set(),"rectangles":set(),"classes":set(),"contacts":set()}
    for d in range(17):
        for m in range(3):
            for n in range(3):
                if (not d and m>n)or(d==16 and m):continue
                code=f"{d:02d}{m}{n}"
                expected["centres"].add("EdenTri.GridFee.done"+code)
                expected["tokens"].add("EdenTri.Raw.fitted"+code)
                for g in range(2 if not d and m*n else 1):
                    expected["rectangles"].add("EdenSix.Rk"+code+str(g)+".complete")
    for i in range(171):expected["classes"].add(f"Signed1184.Shared.R{i}.verified")
    for d in range(21):
        for a in range(11):
            for b in range(11):
                if d or a<=b:
                    expected["contacts"].add(f"Serial1184.Grid.key{d:02d}_{a:02d}_{b:02d}")
    for k,s in expected.items():
        binds(upper if k in ("contacts","classes")else lower,s,k)
    # Also exclude leakage through intermediate lemmas and through types.
    check(not (full_lower & (expected["contacts"]|expected["classes"])),"Upper tests in lower branch")
    check(not (full_upper & (expected["centres"]|expected["tokens"]|expected["rectangles"])),"Lower tests in upper branch")
    for m in range(4):
        for k in ("together","apart","tails"):
            n=k+("Narrow","Wide","First","Second")[m]
            source="EdenSix."+({"together":("million","previous_windows"),
              "apart":("marginals","previous_marginals"),"tails":("tails","tails")}[k][int(m>=2)])
            binds(consume.reach(net,source),["EdenBands."+n],source)
    check(not any(x.startswith(("EdenSix.Spot.","Serial1184.Negative.","Marked1184.RimReal.",
        "Marked1184.RimExample.","Marked1184.MaskExample.","Raw1184.Controls."))for x in walk(nodes,["EdenSix.common"])),
        "A diagnostic became a result dependency")
    return dict(declarations=len(nodes),edges=sum(len(v[2])for v in nodes.values()),
        modules=len({v[0]for v in nodes.values()}),common=len(common),lower=len(lower),
        upper=len(upper),finite=len(finite),axis=len(axis),input=digest(path),
        full_lower=len(full_lower),full_upper=len(full_upper),kinds=counts,
        coverage={k:len(v)for k,v in expected.items()})

def projection_audit(src,trace):
    # Count the actual range proofs in the generated tree, independently of the grid.
    ctr=here.parent/"controls"
    assert digest(ctr/"projection.py")=="6e9a550d56828c3acd055203132fe82e482f3d68460f8dce7ac924ee3666f24f"
    assert digest(ctr/"source-result.json")=="cccb364464d27bac2fae7fe0d8a96883fd6a8ce08f700fba1a85f13c48d71f45"
    if str(ctr) not in sys.path:sys.path.insert(0,str(ctr))
    import projection
    assert Path(projection.__file__)==ctr/"projection.py"
    codes={}
    def take(n):
        assert re.fullmatch(r"[A-Za-z0-9_]+",n)
        f=src/(n+".lean")
        h=digest(f)
        assert codes.setdefault(f.name,h)==h
        return f.read_text()
    leaves,value=projection.verify(take)
    value["rejected_rewirings"]=projection.rewirings(take)
    value["source_files"]=len(codes)
    value["sources_sha256"]=hashlib.sha256("".join(f"{codes[n]}  {n}\n" for n in sorted(codes)).encode()).hexdigest()
    check(value==read(ctr/"source-result.json"),"Projection input mismatch")
    if trace is not None:
        value["graph"]=projection.body_graph(trace,leaves)
        check(value["graph"]["projection_leaves_BV"]==3724,"Projection paths")
    return value

def review(src,modules,out):
    tests,index=prepare(src)
    states=read(out/"stages.json")
    check(set(tests)==states.keys(),"Audit stages")
    check((out/"owned.txt").read_text()=="\n".join(sorted(modules))+"\n","Owner list")
    raw={}
    for k,content in tests.items():
        file=out/(k+".lean")
        log=out/(k+".log")
        rec=states[k]
        check(file.read_text()==content and digest(file)==rec["source"],"Audit source "+k)
        check(rec["log"]==digest(log)and type(rec["exit"])is int and rec["exit"]==int(k=="AlteredV6"),k)
        raw[k]=log.read_text()
    core.reports(raw["ExpectedV6"],[])
    pins=targets.fingerprints(raw["ExpectedV6"])
    check(pins==read(here/"pins.json"),"Types differ from independent #check")
    commands=[]
    for i,n in enumerate(targets.specs()):
        commands.extend([n,f"V6Audit.exact{i}"])
    axioms=consume.exact(core.reports(raw["AssertV6"],commands),commands)
    owned=consume.positives(raw["AssertV6"],targets.specs(),pins["roots"],targets.norm)
    alterations=consume.reject_display_errors(raw["AssertV6"],targets.specs(),pins["roots"],targets.norm)
    meaning=core.reports(raw["MeaningV6"],["TestMeaning."+k for k in ("pair","not_unique","unique_value","impossible")])
    exterior=core.reports(raw["CheckRaw"],["V6Exterior."+k for k in ("extracted","numeric","raw","prefix_price")])
    separate=core.reports(raw["CheckLow"],["V6LowerAudit."+k for k in ("exact_value","requested","field")])
    omitted=core.reports(raw["CheckCut"],["V6CutAudit."+k for k in ("centre","strict_cash","below","weight_lt","one","omission")])
    upper_alone=core.reports(raw["CheckUpper"],["EdenUpperReview."+k for k in ("exact_price","exact_limit")])
    interpretation=core.reports(raw["CheckSites"],["V6Interpretation."+k for k in ("mean_limit","infimum","finite","maximum","inverse","growth")])
    rejected=targets.validate(raw["AlteredV6"],1,index,pins)
    broken=targets.selftest(raw["AlteredV6"],index,pins)
    seeds=re.findall(r"(?m)^#print axioms ([\w.]+)",tests["TraceV6"])
    trace=core.reports(raw["TraceV6"],seeds)
    graph=check_graph(out/"proof.tsv",set(modules),seeds)
    check(raw["TraceV6"].splitlines()[0]==f"Checked local closure of {graph['declarations']} declarations","Truncated trace")
    bodies,_=consume.edges(out/"proof.tsv","BV")
    lower=consume.lower_bindings(bodies,src)
    upper=consume.upper_bindings(bodies,src,modules)
    check(lower==dict(centres=144,leaves=3511,rows=45084,rectangles=147),lower)
    check(upper==dict(dense_classes=162,dense_checks=418,direct_classes=9,direct_checks=33,grid_keys=2486),upper)
    graph["bindings"]=dict(lower=lower,upper=upper)
    routes=consume.finite_routes(bodies)
    del bodies
    plan=core.load(here.parent)
    assert plan["modules"]==modules
    labels=consume.owners(out/"proof.tsv",plan)
    check(labels["owners"]==graph["modules"],"Owner count changed")
    projections=projection_audit(src,out/"proof.tsv")
    check(projections["graph"]["reachable_BV"]==graph["upper"],"Upper value closure differs")
    return dict(axioms=axioms,meaning=meaning,exterior=exterior,trace=trace,graph=graph,negative_cases=rejected,
        check_types=owned,display_rejections=alterations,lower_isolated=separate,cuts=omitted,
        projections=projections,upper_isolated=upper_alone,interpretation=interpretation,
        ownership=labels,finite_routes=routes,
        corruptions=broken,inputs=key(states),statement_pins=key(pins))

def audit(build):
    binding=build.complete()
    tests,index=prepare(build.src)
    out=build.trial("audit")
    (out/"owned.txt").write_text("\n".join(sorted(build.data["modules"]))+"\n")
    stages={}
    for k,content in tests.items():
        path=out/(k+".lean")
        with path.open("x")as f:f.write(content)
        log=out/(k+".log")
        record=core.run([build.bin/"lean",*core.STRICT,path.name],build.env,out,log)
        stages[k]=dict(**record,source=digest(path))
        print("Test",k,record["exit"],round(record["seconds"],3),flush=True)
        check(record["exit"]==int(k=="AlteredV6"),(k,out,log.read_text()[:260]))
    create(out/"stages.json",stages)
    result=review(build.src,build.data["modules"],out)
    create(out/"audit.json",result)
    receipt=dict(binding=binding,attempt=out.name,result=digest(out/"audit.json"),names=consume.all_names(build))
    create(build.work/"audit.json",receipt)
    return receipt

def reread(build):
    item=read(build.work/"audit.json")
    check(item["binding"]==build.complete(),"Audit binding changed")
    check(item["names"]==consume.all_names(build),"Axiom ledger changed")
    out=build.tmp/item["attempt"]
    check(out.parent==build.tmp and out.resolve()==out,"Invalid audit path")
    check(item["result"]==digest(out/"audit.json"),"Audit receipt changed")
    check(read(out/"audit.json")==review(build.src,build.data["modules"],out),"Audit data changed")
    return item
