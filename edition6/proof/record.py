#!/usr/bin/env python3
"""Read back the reference record without running Lean.

This checks internal consistency of the supplied files. For independent
kernel verification use verify.py with a new work directory.
"""
from pathlib import Path
from collections import Counter
from datetime import datetime
import hashlib
import json
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB -S record.py")
root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root/'checks')]
import verify
import audit
import kernel_build as core
from kernel_build import digest, key, read, loc
import consume
REF=root/'reference'

def verify_duration(r,exit_code=0):
    assert type(r["exit"]) is int and r["exit"]==exit_code
    assert type(r["elapsed_ns"]) is int and r["elapsed_ns"]>0
    assert r["seconds"]==r["elapsed_ns"]/1e9 and r["cpu"]>0
    assert type(r["rss_bytes"]) is int and r["rss_bytes"]>0
    assert datetime.fromisoformat(r["start"])<=datetime.fromisoformat(r["stop"])

def profiles(folder):
    data=core.load(folder)
    runtime=read(REF/'runtime.json')
    assert runtime==dict(portable=False,plan=core.INPUT,toolchain=data["toolchain"],libraries=data["libraries"])
    before=read(REF/'start.json')
    assert type(before["initial_objects"]) is int and before["initial_objects"]==0
    assert before["plan"]==core.INPUT and before["runtime"]==key(runtime)
    assert datetime.fromisoformat(before["created"]).tzinfo
    return data,runtime,before

def inspect_module(k,expected,receipt,log,pk,previous):
    assert receipt["name"]==k and receipt["runtime"]==pk
    verify_duration(receipt)
    assert receipt["flags"]==expected["flags"] and receipt["source"]==expected["sha"]
    assert receipt["uses"]=={n:key(previous[n]) for n in expected["deps"]}
    assert receipt["log"]==hashlib.sha256(log.encode()).hexdigest()
    assert receipt["answers"]==core.reports(log,core.expected(k,expected))
    assert set(receipt["outputs"])=={loc(k,ex)for ex in expected["outputs"]}
    assert all(re.fullmatch("[a-f0-9]{64}",h) for h in receipt["outputs"].values())

def inspected(plan,runtime,before):
    records=read(REF/"records.json")
    traces=read(REF/"logs.json")
    assert set(records)==set(traces)==set(plan["modules"])
    pk=key(runtime)
    seen={}
    declarations=Counter()
    outputs={}
    for k in plan["order"]:
        r=records[k]
        inspect_module(k,plan["modules"][k],r,traces[k],pk,seen)
        assert r["start"]>=before["created"]
        assert not outputs.keys() & r["outputs"].keys()
        outputs.update(r["outputs"])
        declarations.update(n for n,_ in r["answers"])
        seen[k]=r
    assert (len(outputs),len(declarations),sum(declarations.values()))==(3591,5937,5938)
    assert {k:c for k,c in declarations.items()if c>1}=={"EdenSix.lower":2}
    for m in ("ArticleV6","V6Lower","X6Upper"):
        assert traces[m]==(REF/(m+".log")).read_text()
    result=dict(plan=core.INPUT,runtime=pk,objects=key(outputs),records=key(records),
                modules=len(records),files=len(outputs),initial=digest(REF/'start.json'))
    assert result==read(REF/'fingerprints.json')
    return result,records

def review_reference(plan,binding):
    out=REF/'audit'
    rec=read(REF/'audit-receipt.json')
    assert rec['binding']==binding and rec['result']==digest(out/'audit.json')
    assert rec['names']==dict(names=5937,lines=5938,expanded=282,index=consume.PIN)
    for stage,meta in read(out/'stages.json').items():
        verify_duration(meta,1 if stage=="AlteredV6" else 0)
    result=audit.review(root/"src",plan["modules"],out)
    assert read(out/"audit.json")==result
    return rec,result

def replay(binding,audit_receipt):
    cert=read(REF/"replay.json")
    init=read(REF/"replay-start.json")
    payload=dict(**binding,audit=audit_receipt)
    assert payload==cert["binding"]==init["binding"]
    assert cert["command"]==init["command"]==["leanchecker","-v","--fresh","ArticleV6"]
    assert cert["started"]==digest(REF/"replay-start.json")
    r=cert["stats"]
    verify_duration(r)
    assert r==read(REF/"replay-result.json")
    assert init["when"]<=r["start"] and r["log"]==digest(REF/"replay.log")
    assert (REF/"replay.log").read_bytes()==b"replaying ArticleV6 with --fresh\n"
    return r

def statistics(before,records,replayed):
    last=max(r['stop']for r in records.values())
    wall=(datetime.fromisoformat(last)-datetime.fromisoformat(before['created'])).total_seconds()
    assert last<=replayed["start"]
    return dict(build_started=before["created"],build_stopped=last,
                build_span_seconds=int(wall),
                build_module_seconds=round(sum(r['elapsed_ns']for r in records.values())/1e9,3),
                build_module_cpu_seconds=round(sum(r['cpu']for r in records.values()),3),
                build_peak_single_module_bytes=max(r['rss_bytes']for r in records.values()),
                replay_seconds=replayed['seconds'],replay_cpu_seconds=replayed['cpu'],
                replay_rss_bytes=replayed['rss_bytes'])

def readall():
    plan,runtime,before=profiles(root)
    binding,records=inspected(plan,runtime,before)
    rec,proof=review_reference(plan,binding)
    replayed=replay(binding,rec)
    times=statistics(before,records,replayed)
    return dict(fingerprints=binding,commands=rec['names'],timings=times,
                statement_count=len(proof['check_types']),
                diagnostic_count=len(proof['negative_cases']),
                swaps=proof['corruptions']['swaps'],graph=proof['graph'])

if __name__=='__main__':
    if len(sys.argv)!=1:raise SystemExit('No parameters expected')
    verify.manifest()
    result=readall()
    assert read(REF/"summary.json")==result
    print(json.dumps(result,indent=2,sort_keys=True))
    print("Reference record matches. This step did not execute Lean.")
