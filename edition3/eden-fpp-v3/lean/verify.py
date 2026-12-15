"""Replay the final printed statement after the full common audit.

Run python3.12 -IB verify.py in a fresh copy. Supply the five existing
environment variables and EDEN_AUDIT pointing to the completed suite.
The suite can be a fresh verification or a completed full resumption.
Only the new paper directory receives compiler outputs.
"""
from collections import Counter
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess as sp
import sys
import time

if not __debug__ or sys.version_info[:2] != (3, 12) or not sys.flags.isolated or not sys.dont_write_bytecode:
    raise SystemExit("Use python3.12 -IB verify.py")
D = Path(__file__).resolve().parent
ROOT = "EdenWalk.version_three"
NEW = ["WalkHarris", "EditionThree", "Independent"]
NAMES = {
    "WalkHarris": ["EdenWalk." + x for x in
                   ("pair_on_graph", "harris", "point_covers_line", "joint_bound", "exact_from_tails")],
    "EditionThree": ["EdenWalk.article_tails", "EdenWalk.joint_precision", ROOT],
    "Independent": ["EdenIndependent.from_manuscript"],
}
STANDARD = ["propext", "Classical.choice", "Quot.sound"]
IMPORTS = "cd95746fc28295f8abb4d6f48148387ce8a14349602a869ab5dfcebc96131987"
SUITE = "e756d644c807ee9d4cf469f3e73f41e6bc57c826798e7957e6f95ad820d942a1"
CHECKER = "4a99c4ab0c2c33af34e7fc9776890f4b367a6cea17eaa811019ac334416d2d5e"
REPLAY = "2da1abb0c2690510b6db2f3b249605b42421f2972e86a9e4a3d0056463081449"
INSPECT = "003a2dd0135b73b78695137adf3cd1f27ea2862277f6b0a19e71349a66a83df9"


def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def clean(text):
    assert not re.search(r"panic at|backtrace:|uncaught exception|fatal error|terminate called|"
                         r"signal [0-9]+:|stack overflow|sorryAx|ofReduceBool|declaration uses|"
                         r"\berror(?:\([^)]*\))?:|found a problem", text, re.I)


def audit_inputs():
    audit = Path(os.environ["EDEN_AUDIT"])
    assert audit.is_absolute() and audit.is_dir() and audit == audit.resolve()
    assert not D.is_relative_to(audit) and not audit.is_relative_to(D)
    assert sha(audit / "SHA256SUMS") == SUITE and sha(audit / "verify_all.py") == CHECKER
    sys.path.insert(0, str(audit))
    import verify_all as v
    expected = v.pin()
    assert sha(audit / "reference/evidence.json") == sha(v.PW / "final.json") == REPLAY
    record = read(v.W / "result.json")
    assert record["source"] == SUITE and record["audit"] == REPLAY
    assert record["mode"] in ("fresh", "full")
    assert expected == read(v.PW / "final.json")
    base = v.inputs()
    assert sha(base / "checks/Inspect.lean") == INSPECT
    for key in ("EDEN_KIT", "EDEN_V2", "EDEN_FINITE", "EDEN_PROJECT"):
        root = v.root(key)
        assert not D.is_relative_to(root) and not root.is_relative_to(D)
    sys.path.insert(0, str(audit / "physical"))
    from run import c, paths
    assert c.O == v.PW
    selected = paths["all"]
    c.anchor(selected)
    return audit / "physical", c, selected, base / "checks/Inspect.lean"


def check_auxiliary(paths, base):
    manifest = base / "reference/aux.json"
    assert sha(manifest) == "852b3b2c6d5c9089b69d316d0b796b69e4158bb94b8521b4e09db063920570ca"
    expected = read(manifest)
    assert len(expected) == 16
    found = {}
    for i, folder in enumerate(paths):
        for file in folder.rglob("*"):
            if file.name.endswith((".ir", ".ir.sig", ".olean.server", ".olean.private", ".olean.sig")):
                entry = file.relative_to(folder).as_posix()
                assert i == 7 and entry not in found and file.is_file()
                found[entry] = sha(file)
    assert found == expected
    print("PASS joint auxiliary files", len(found), flush=True)


def bind(paths):
    """Check every local object on the joint search path, including copies."""
    assert sha(D / "imports.json") == IMPORTS
    wanted = read(D / "imports.json")
    assert len(wanted) == 4848
    actual = set()
    for index, folder in enumerate(paths):
        assert folder.is_dir()
        for path in folder.rglob("*.olean"):
            name = ".".join(path.relative_to(folder).with_suffix("").parts)
            assert name in wanted and name not in actual and path.is_file(), name
            assert wanted[name] == [index, sha(path)], name
            actual.add(name)
    assert actual == set(wanted)
    assert not set(NEW) & actual
    print("PASS joint import inventory", len(actual), flush=True)
    return actual


def transcript(folder, name):
    item = read(folder / (name + ".json"))
    obj = folder / (name + ".olean")
    log = folder / (name + ".log")
    text = log.read_text()
    clean(text)
    assert item["module"] == name and item["object"] == sha(obj) and item["log"] == sha(log)
    assert item["reports"] == {key: STANDARD for key in NAMES[name]}
    expected = ["'" + key + "' depends on axioms: [propext, Classical.choice, Quot.sound]"
                for key in NAMES[name]]
    assert [line for line in text.splitlines() if line.startswith("'") and "axiom" in line] == expected
    replay = (folder / (name + ".reentry")).read_text()
    clean(replay)
    assert replay.splitlines() == ["replaying " + name]
    return {k: v for k, v in item.items() if k != "seconds"}


def export(c, dirs, inspector, modules, dest):
    """Traverse expressions in kernel declarations. Exclude imported library modules."""
    dest.mkdir()
    assert sha(inspector) == INSPECT
    (dest / "modules.txt").write_text("\n".join(sorted(modules)) + "\n")
    text = inspector.read_text().replace("import Lean\n", "import Lean\nimport EditionThree\n", 1)
    text += '\n#inspectEden "modules.txt" "edges.tsv" ' + ROOT + "\n#print axioms " + ROOT + "\n"
    name = dest / "Bind.lean"
    name.write_text(text)
    env = c.where(dirs)
    deps = sp.check_output([c.B / "lean", "--deps", name.name], env=env, cwd=dest, text=True)
    local = {Path(x).resolve() for x in deps.splitlines() if
             not Path(x).resolve().is_relative_to(c.B.parent / "lib/lean")}
    assert local == {c.get("EditionThree", dirs)}
    with (dest / "Bind.log").open("xb") as f:
        status = sp.run([c.B / "lean", *c.flags, name.name], cwd=dest, env=env, stdout=f, stderr=sp.STDOUT)
    assert status.returncode == 0


def check_graph(dest, modules):
    by_name = {}
    owners = {}
    kinds = {}
    with (dest / "edges.tsv").open() as f:
        for line in f:
            owner, kind, name, *refs = line.rstrip("\n").split("\t")
            assert name and name not in by_name and owner in modules
            assert kind in ("nat", "def", "thm", "ctor", "rec", "inductive", "opaque")
            assert len(refs) == len(set(refs))
            by_name[name] = tuple(map(sys.intern, refs))
            owners[name] = sys.intern(owner)
            kinds[name] = sys.intern(kind)
    log = (dest / "Bind.log").read_text()
    clean(log)
    assert log.splitlines() == [
        "Checked local closure of " + str(len(by_name)) + " declarations",
        "'" + ROOT + "' depends on axioms: [propext, Classical.choice, Quot.sound]"]

    def closure(name):
        seen, stack = set(), [name]
        while stack:
            key = stack.pop()
            if key not in seen:
                seen.add(key)
                stack.extend(by_name[key])
        return seen

    all_names = closure(ROOT)
    assert all_names == set(by_name)
    direct = {"EdenWalk.lattice_results", "EdenWalk.precise_mean",
              "EdenWalk.joint_precision", "EdenFiniteDistance.stronger"}
    assert direct <= set(by_name[ROOT])
    assert {"EdenWalk.article_tails", "EdenWalk.harris", "EdenWalk.joint_bound",
            "EdenWalk.point_covers_line", "EdenTails.late_harris", "EdenMoment.all_checked",
            "EdenFiniteDistance.checked", "EdenTails.early326", "EdenTails.early327",
            "EdenT2.Reserve.l435810", "EdenT2.Reserve.p439165",
            "EdenT2.Reserve.l436800", "EdenT2.Reserve.p440165"} <= closure("EdenWalk.joint_precision")
    assert {"EdenWalk.law_map", "EdenWalk.time_eq", "EdenShared.L1", "EdenRevision.strong",
            "EdenPeak.lower", "Quinn7463.checked", "Tight.AllMargins", "EdenBatch.AllBlocks",
            "EdenWalk.converge_iff", "OAI.CompanionFPP.passageTime"} <= all_names
    assert "EdenMoment.all_checked" not in closure("EdenWalk.precise_mean")
    prices = closure("EdenMoment.all_checked")
    for i in range(1642):
        group = "TiltSeg%04d" % i
        assert group + ".ready" in prices, group
        for block in range(i * 4, min(i * 4 + 4, 6567)):
            assert group + ".ok" + str(block) in prices, block
    digest = hashlib.sha256()
    for key in sorted(by_name):
        digest.update(("\t".join([owners[key], kinds[key], key, *sorted(by_name[key])]) + "\n").encode())
    summary = dict(root=ROOT, nodes=len(by_name), edges=sum(map(len, by_name.values())),
                   modules=len(set(owners.values())), canonical_sha256=digest.hexdigest(),
                   kinds=dict(Counter(kinds.values())), segments=1642, blocks=6567)
    print("PASS version 3 dependency graph", summary, flush=True)
    return summary


def run():
    if len(sys.argv) != 1 or os.environ.get("LEAN_PATH"):
        raise SystemExit("Unset LEAN_PATH, then use python3.12 -IB verify.py")
    start = time.monotonic()
    out = D / "work"
    if out.exists() or out.is_symlink():
        raise SystemExit("Use a fresh paper directory and keep the compiled audit inputs.")
    assert sha(D / "reference.json") == "b690cfcf44b3e4d7a48cc076e9c54875fb4edd4fac318bccd9b772429a6ba429"
    reference = read(D / "reference.json")
    files = ["EditionThree.lean", "Independent.lean", "controls.py", "imports.json"]
    assert all((D / f).resolve() == D / f for f in files)
    sources = {f: sha(D / f) for f in files}
    assert sources == reference["sources"]
    physical, c, inputs, inspector = audit_inputs()
    modules = bind(inputs)
    check_auxiliary(inputs, inspector.parent.parent)
    sys.path.insert(0, str(D))
    from controls import exercise
    out.mkdir()
    c.O = D
    dirs = [out, *inputs]
    c.anchor(dirs)
    for name in NEW:
        source = physical if name == "WalkHarris" else D
        record = c.check(name, dirs, "work", source=source)
        clean((out / (name + ".log")).read_text())
        assert record["imports"] == {key: sha(c.get(key, dirs)) for key in record["imports"]}
        assert {key: val for key, val in record.items() if key != "seconds"} == reference["compiled"][name]
    c.replay(NEW, dirs, "work")
    verified = {name: transcript(out, name) for name in NEW}
    controls = exercise(c, dirs, D, out)
    assert controls == reference["controls"]
    allowed = modules | {"EditionThree", "WalkHarris"}
    export(c, dirs, inspector, allowed, out / "graph")
    graph = check_graph(out / "graph", allowed)
    result = dict(sources=sources, compiled=verified, controls=controls, graph=graph)
    assert result == reference
    c.save(out / "result.json", result)
    print("Elapsed seconds", round(time.monotonic() - start, 2))
    print("PASS version 3 on one field of unordered lattice edges.")


if __name__ == "__main__":
    run()
