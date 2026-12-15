"""Turn the verified version 3 dependency export into a standalone offline reader."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def source_map(lean, finite, audit):
    """Use the joint build's version of T2Early and its compiled dependencies."""
    plan = json.loads((finite / "reference/plan.json").read_bytes())
    sources = {}
    for m, entry in plan["modules"].items():
        path = finite / "source" / (m + ".lean")
        content = path.read_bytes()
        assert digest(content) == entry["source"] and path == path.resolve()
        sources[m] = content.decode()
    included = {}
    for line in (audit / "SHA256SUMS").read_text().splitlines():
        check, name = line.split("  ", 1)
        path = audit / name
        if path.suffix != ".lean":
            continue
        raw = path.read_bytes()
        assert path == path.resolve() and digest(raw) == check
        assert path.stem not in included
        included[path.stem] = raw.decode()
    overlap = set(sources) & set(included)
    assert overlap == {"T2Early", "TheoremTwo", "TheoremTwoAudit", "TheoremTwoMargins", "TiltAudit"}
    assert {name for name in overlap if sources[name] != included[name]} == {"T2Early"}
    sources.update(included)
    sources["EditionThree"] = (lean / "EditionThree.lean").read_text()
    assert "EdenPeak.laplace42" in sources["T2Early"]
    return sources


def generate(lean, graph, finite, audit, output):
    ref = json.loads((lean / "reference.json").read_bytes())
    assert digest((lean / "EditionThree.lean").read_bytes()) == ref["sources"]["EditionThree.lean"]
    stats = ref["graph"]
    data = {}
    with graph.open() as stream:
        for line in stream:
            owner, kind, name, *deps = line.rstrip("\n").split("\t")
            assert name not in data and len(set(deps)) == len(deps)
            data[name] = (owner, kind, tuple(sorted(map(sys.intern, deps))))
    names = sorted(data)
    modules = sorted({x[0] for x in data.values()})
    mid = {name: i for i, name in enumerate(modules)}
    ids = {name: i for i, name in enumerate(names)}
    code = source_map(lean, finite, audit)
    snippets = {str(mid[k]): v for k, v in code.items() if k in mid}
    assert len(modules) == stats["modules"] and len(data) == stats["nodes"]
    assert sum(len(x[2]) for x in data.values()) == stats["edges"]
    canonical = hashlib.sha256()
    rows = []
    for name in names:
        m, k, children = data[name]
        canonical.update(("\t".join((m, k, name, *children)) + "\n").encode())
        rows.append([name, mid[m], k, [ids[d] for d in children]])
    assert canonical.hexdigest() == stats["canonical_sha256"]
    quick = [
        ("All results", "EdenWalk.version_three"),
        ("The lattice law", "EdenWalk.law"),
        ("Walk costs", "EdenWalk.time"),
        ("First interval", "EdenCommon.inclusion"),
        ("Mean at one million", "EdenWalk.precise_mean"),
        ("Joint probability", "EdenWalk.joint_precision"),
        ("Eight tails", "EdenWalk.article_tails"),
        ("Harris inequality", "EdenWalk.harris"),
        ("Earlier statement", "EdenFiniteDistance.theorem2"),
        ("Refined interval", "EdenRevision.strong"),
        ("Lower estimate", "EdenPeak.lower"),
        ("Upper estimate", "Tight.upper"),
        ("Convergence in L¹", "EdenShared.L1"),
        ("Seven columns", "EdenStrip.expected"),
        ("Exponential moments", "EdenGammaPaths.log_moment"),
        ("All 6,567 blocks", "EdenMoment.all_checked"),
        ("Price routing", "EdenMoment.pair_route"),
    ]
    assert all(target in ids for _, target in quick), [k for _, k in quick if k not in ids]
    reachable, stack = set(), [quick[0][1]]
    while stack:
        item = stack.pop()
        if item not in reachable:
            reachable.add(item)
            stack.extend(data[item][2])
    assert reachable == set(ids)
    for i in range(6567):
        seg = "TiltSeg%04d" % (i // 4)
        for name in [seg + ".ok" + str(i), "_private." + seg + ".0." + seg + ".check" + str(i),
                     "_private." + seg + ".0." + seg + ".pk" + str(i),
                     "Bundle%04d.v%d" % divmod(i, 8), "TPrice%02d.v%d" % divmod(i, 256)]:
            assert name in reachable, name
    payload = dict(rows=rows, modules=modules, src=snippets, stats=stats, main=True,
                   sha=canonical.hexdigest(), quick=[[t, ids[v]] for t, v in quick])
    src = json.dumps(payload, ensure_ascii=False, separators=(",", ":"))
    for c in "<>&\u2028\u2029":
        src = src.replace(c, "\\u%04x" % ord(c))
    template = Path(__file__).with_name("reader.html.in").read_text()
    assert "http://" not in template and "https://" not in template
    text = template.replace("%%HEADING%%", "Eden FPP  ·  Proof explorer").replace("%%PAYLOAD%%", src)
    assert text.count("<script>") == text.count("</script>") == 1
    assert not re.search(r"/Users/|/private/|/Volumes/|\.codex/|github_pat_|ghp_|localhost|127\.0\.0\.1", text)
    content = text.encode()
    if output.exists():
        assert not output.is_symlink() and output.read_bytes() == content
    else:
        with output.open("xb") as f:
            f.write(content)
    print("PASS", stats["nodes"], "names,", stats["edges"], "references,", len(snippets), "sources")
    print(digest(content), output.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("paper_lean", "finite", "audit", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    root = args.paper_lean.resolve()
    assert (root / "work/result.json").read_bytes() == (root / "reference.json").read_bytes()
    generate(root, root / "work/graph/edges.tsv", args.finite.resolve(), args.audit.resolve(), args.output)
