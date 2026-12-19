"""Read the projection proof from the Lean sources. Optionally check its body graph.
Run from proof with python3.12 -IB -S controls/projection.py src [--graph ...].
"""
import argparse
import hashlib
import json
import re
from collections import Counter
from pathlib import Path

if not __debug__:
    raise SystemExit("Use a Python interpreter with assertions enabled.")


def match(pattern, value):
    m = re.fullmatch(pattern, value)
    assert m, value[:160]
    return m.groups()


def declarations(text):
    out = {}
    pattern = r"^theorem (\w+) : ([^\n]+? :=[^\n]*(?:\n  [^\n]+)*)$"
    for name, spec in re.findall(pattern, text, re.M):
        assert name not in out
        out[name] = " ".join(spec.split())
    assert len(out) == len(re.findall("^theorem ", text, re.M))
    return out


def class_order(src):
    article = src("ArticleV6")
    assert ("theorem upper : EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 :=\n"
            "  EdenUpper1184.upper.trans_eq (by norm_num)\n") in article
    assert "Fast1184.gridChecks Signed1184.Route.all_classes" in src("X6Upper")
    s = src("X6Full")
    assert re.findall(r"^import (\w+)$", s, re.M) == [
        f"X6Proof{i:03d}" for i in range(171)] + ["X6Route"]
    q = declarations(s)
    assert q.pop("all_classes") == "ListAccepted := fun i hi ↦ through0_171 i (Nat.zero_le i) hi"
    result = []

    def descend(name, lo, hi):
        assert hi > lo
        if hi == lo + 1:
            assert name == f"(interval_one solo{lo})"
            assert q.pop(f"solo{lo}") == (
                f"Covers {lo} := by intro d rw [Layout.limitOf, if_pos (by decide)] "
                f"exact Signed1184.Shared.R{lo}.verified")
            result.append(lo)
            return
        pattern = (r"∀ i : ℕ, (\d+) ≤ i → i < (\d+) → Covers i := interval_join \(m := (\d+)\) "
                   r"(\(interval_one \w+\)|\w+) (\(interval_one \w+\)|\w+)")
        a, b, cut, left, right = match(pattern, q.pop(name))
        m = int(cut)
        assert (int(a), int(b)) == (lo, hi) and lo < m < hi and left != right
        descend(left, lo, m)
        descend(right, m, hi)

    descend("through0_171", 0, 171)
    assert not q and result == list(range(171))
    return result


def trace_class(src, k, gap, leaves, owners, totals):
    key = f"{k:03d}"
    root = "X6Proof" + key
    entry = src(root)
    local = f"Signed1184.Shared.R{k}"
    raw = f"Raw1184.F{k}"
    assert f"\nnamespace {local}\n" in entry
    q = declarations(entry)
    origin = {name: (root, local) for name in q}
    modules = set(re.findall(r"^import (X6DenseCheck\w+)$", entry, re.M))
    consumed = set()

    def get(name):
        assert name in q and name not in consumed, (key, name)
        consumed.add(name)
        return q[name]

    def import_checks(suffix, data):
        name = "X6DenseCheck" + key + suffix
        assert name in modules
        modules.remove(name)
        s = src(name)
        assert f"\nnamespace {raw}\n" in s and f"import {data}\n" in s
        for label, value in declarations(s).items():
            assert label not in q
            q[label] = value
            origin[label] = name, raw

    def interval(name, predicate, lo, n, role, start, length):
        spec = r"(?:Raw1184\.|Pieces\.)?take (\d+) (\d+) \(([^()]*)\) = true := (.+)"
        a, b, f, proof = match(spec, get(name))
        assert (int(a), int(b), f) == (lo, n, predicate)
        if proof == "by decide +kernel":
            assert n or (role == "ray" and not lo)
            file, prefix = origin[name]
            tag = prefix + "." + name
            assert tag not in owners
            owners[tag] = file
            leaves.append([k, role, start, length, lo, n])
            totals[role + "_leaves"] += 1
            totals[role + "_indices"] += n
            return
        join = r"(?:Raw1184|Pieces)\.join \(a := (\d+)\) \(n := (\d+)\) \(m := (\d+)\) (\w+) (\w+)"
        off, x, y, left, right = match(join, proof)
        x, y = int(x), int(y)
        assert int(off) == lo and min(x, y) > 0 and x + y == n and left != right
        totals["range_joins"] += 1
        interval(left, predicate, lo, x, role, start, length)
        interval(right, predicate, lo + x, y, role, start, length)

    def panel(name, offset, width):
        spec = r"Segment\.supported (\d+|e0) input (\d+) (\d+) := (.+)"
        d, a, b, proof = match(spec, get(name))
        assert (int(a), int(b)) == (offset, width)
        if proof.startswith("Segment.join"):
            assert d == "e0"
            split = r"Segment\.join \(m := (\d+)\) \(n := (\d+)\) (\w+) (\w+)"
            x, y, left, right = match(split, proof)
            x, y = int(x), int(y)
            assert min(x, y) > 0 and x + y == width and left != right
            totals["panel_joins"] += 1
            panel(left, offset, x)
            panel(right, offset + x, y)
            return
        assert int(d) == gap
        pair = f"{offset}_{width}"
        head = (f"Raw1184.portion Raw1184.Chunks.valid{pair} (a := {raw}.entry) "
                f"(by decide) _ (by decide) cross{pair}_rates ")
        assert proof.startswith(head)
        import_checks("_" + pair, "X6Dense" + key + "S")
        goal = f"Segment.test entry cross{pair}_rates Chunks.block{pair} {width} {gap}"
        interval(proof[len(head):], goal, 0, 159, "column", offset, width)
        totals["panels"] += 1

    target = get("verified")
    expected = f"Ray.reduced {gap} 0 (fun i j ↦ "
    assert target.startswith(expected)
    target = target[len(expected):]
    if target.startswith("input.record j i)"):
        assert f"import X6Input{key}\n" in entry
        inp = src("X6Input" + key)
        assert f"abbrev cells := Signed1184.Shared.D{k}.cells\n" in inp
        assert "def input : Screen.Input := ⟨cells,0,vectors,credits⟩" in inp
        head = ("input.record j i) := Pieces.closed Signed1184.Archive.valid _ "
                "(by decide) input (by decide) ")
        assert target.startswith(head)
        r, c = target[len(head):].split()
        interval(r, "input.rowOK Signed1184.Archive.book", 0, 0, "ray", 0, 828)
        interval(c, f"input.slotOK Signed1184.Archive.book {gap}", 0, 159, "column", 0, 828)
        totals["whole"] += 1
    else:
        head = f"Screen.val 62 (Signed1184.Shared.D{k}.cells j) i) := "
        assert target.startswith(head)
        target = target[len(head):]
        whole = target.startswith("Raw1184.closed ")
        data = "X6Dense" + key + ("F" if whole else "S")
        input_text = src(data)
        assert f"\nnamespace {raw}\n" in input_text
        n, = re.findall(r"^def entry : Input := ⟨cells,(\d+),rays,wholerates⟩$", input_text, re.M)
        n = int(n)
        ray_ids = re.findall(r"^def rvec(\d+) : Nat := 0x[0-9a-f]+$", input_text, re.M)
        assert n <= 80 and list(map(int, ray_ids)) == list(range(n))
        import_checks("Rays", data)
        if whole:
            head = f"Raw1184.closed Raw1184.Stone.valid (a := {raw}.entry) (by decide) _ (by decide) "
        else:
            head = f"Raw1184.combine Raw1184.Stone.valid {raw}.entry {gap} "
            assert f'local notation "e0" => ({gap} : ℕ)' in entry
        assert target.startswith(head)
        r, c = target[len(head):].split()
        interval(r, "entry.rowOK Stone.book", 0, n, "ray", 0, 828)
        if whole:
            import_checks("", data)
            interval(c, f"entry.slotOK Stone.book {gap}", 0, 159, "column", 0, 828)
            totals["whole"] += 1
        else:
            panel(c, 0, 828)
            totals["sliced"] += 1
    assert not modules and consumed == q.keys()
    totals["classes"] += 1
    totals["local_theorems"] += len(q)


def proof_nodes(path):
    owners, arcs = {}, {}
    with path.open(encoding="utf-8") as f:
        for line in f:
            module, kind, who, *deps = line.rstrip("\n").split("\t")
            assert module and who and who not in arcs
            assert kind in {"def", "thm", "nat", "opaque", "inductive", "ctor", "rec"}
            assert all(len(t) > 1 and t[0] in "BVTS" for t in deps)
            assert len(set(t[1:] for t in deps)) == len(deps)
            owners[who] = module, kind
            arcs[who] = deps
    assert all(t[1:] in arcs for row in arcs.values() for t in row)
    return owners, arcs


def reachable(arcs, modes, root="EdenSix.upper"):
    stack, seen = [root], set()
    while stack:
        name = stack.pop()
        if name not in seen:
            seen.add(name)
            stack.extend(t[1:] for t in arcs[name] if t[0] in modes)
    return seen


def membership(names, owners, arcs):
    present = reachable(arcs, "BV")
    for name, module in names.items():
        assert name in present, "Missing proof-body path to " + name
        assert owners[name] == (module, "thm"), name
    return len(present)


def body_graph(path, leaves):
    owners, arcs = proof_nodes(path)
    required = dict(leaves)
    required.update({"EdenSix.upper": "ArticleV6", "EdenUpper1184.upper": "X6Upper",
                     "EdenUpper1184.all_signs": "X6Upper", "Signed1184.Route.all_classes": "X6Full"})
    for k in range(171):
        required[f"Signed1184.Shared.R{k}.verified"] = f"X6Proof{k:03d}"
    count = membership(required, owners, arcs)
    projected = reachable(arcs, "BV", "Signed1184.Route.all_classes")
    assert leaves.keys() <= projected, "A leaf lies outside the projection proof"
    # Preserve every vertex and arc destination. Relabel every incoming link to
    # one genuine leaf as type-only or structural, then repeat the reachability test.
    victim = "Raw1184.F149.rr0"
    assert victim in leaves
    touched = {item: deps for item, deps in arcs.items() if any(t[1:] == victim for t in deps)}
    assert touched
    for tag in "TS":
        for item, deps in touched.items():
            arcs[item] = [tag + victim if t[1:] == victim else t for t in deps]
        assert victim in reachable(arcs, "BVTS")
        try:
            membership(required, owners, arcs)
        except AssertionError as e:
            assert str(e) == "Missing proof-body path to " + victim
        else:
            raise AssertionError("Non-value edges passed")
    arcs.update(touched)
    assert membership(required, owners, arcs) == count
    return {"reachable_BV": count, "projection_leaves_BV": len(projected.intersection(leaves)),
            "rejected_edge_relabels": 2}


def verify(src):
    order = class_order(src)
    table, = re.findall(r"^def limitTable : ℕ := (0x[0-9a-f]+)$", src("X6SheetIndex"), re.M)
    levels = int(table, 16)
    leaves, names, totals = [], {}, Counter()
    for k in order:
        d = (levels >> (5*k)) % 32
        assert d <= 20
        trace_class(src, k, d, leaves, names, totals)
    assert totals["ray_indices"] == 1666
    assert totals["column_indices"] == 159 * (totals["panels"] + totals["whole"])
    assert len(leaves) == len(names) == 3724
    assert sum(n*m for _, r, _, m, _, n in leaves if r == "column") == 171*828*159
    assert sum(n*m for _, r, _, m, _, n in leaves if r == "ray") == 1666*828
    digest = hashlib.sha256(json.dumps(leaves, separators=(",", ":")).encode()).hexdigest()
    owners = "".join(f"{names[name]}\t{name}\n" for name in sorted(names)).encode()
    return names, dict(totals, interval_sha256=digest, owners_sha256=hashlib.sha256(owners).hexdigest())


def rewirings(src):
    rules = [
        ("X6Full", None, "(interval_one solo0) (interval_one solo1)",
         "(interval_one solo1) (interval_one solo0)"),
        ("X6Full", None, "exact Signed1184.Shared.R44.verified", "exact Signed1184.Shared.R34.verified"),
        ("X6Proof149", 149, "supported0_204 supported204_204", "supported204_204 supported0_204"),
        ("X6Proof149", 149, "rr0_79 join0_828", "rr0_79 join0_408"),
        ("X6Proof149", 149, "rr0_79 join0_828", "rr0 join0_828"),
        ("X6Proof098", 98, "c0 c74", "c0 c0"),
        ("X6DenseCheck149Rays", 149, "(m := 4) rr0 rr4", "(m := 4) rr4 rr0"),
        ("X6DenseCheck000_0_408", 0, "(m := 76) cross0_408_h0_83 cross0_408_h83_159",
         "(m := 76) cross0_408_h0_83 cross0_408_h0_83")
    ]
    table, = re.findall(r"^def limitTable : ℕ := (0x[0-9a-f]+)$", src("X6SheetIndex"), re.M)
    for module, k, original, bad in rules:
        s = src(module)
        assert s.count(original) == 1
        wrong = s.replace(original, bad)

        def altered(file):
            return wrong if file == module else src(file)

        try:
            if k is None:
                class_order(altered)
            else:
                trace_class(altered, k, (int(table, 16) >> (5*k)) % 32, [], {}, Counter())
        except AssertionError:
            continue
        raise AssertionError("Accepted a broken reference in " + module)
    return len(rules)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="directory containing the X6 Lean modules")
    parser.add_argument("--graph", type=Path, help="proof.tsv from the same release")
    args = parser.parse_args()
    hashes = {}

    def src(name):
        assert re.fullmatch(r"[A-Za-z0-9_]+", name)
        file = args.source / (name + ".lean")
        assert file.is_file() and not file.is_symlink(), file.name
        data = file.read_bytes()
        digest = hashlib.sha256(data).hexdigest()
        assert hashes.setdefault(file.name, digest) == digest
        return data.decode()

    leaves, result = verify(src)
    rejected = rewirings(src)
    assert (leaves, result) == verify(src)
    result["rejected_rewirings"] = rejected
    result["source_files"] = len(hashes)
    result["sources_sha256"] = hashlib.sha256(
        "".join(f"{hashes[n]}  {n}\n" for n in sorted(hashes)).encode()).hexdigest()
    if args.graph:
        result["graph"] = body_graph(args.graph, leaves)
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
