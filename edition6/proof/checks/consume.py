"""Additional, read-only controls for the checker output and declaration graph."""
from pathlib import Path
from collections import Counter
import re
import json
import hashlib

HERE = Path(__file__).resolve().parent
PIN = "1d6746cd270ee366c92b9474849f145b06bc2935458592ce1379c216bd36192e"
AX = {"propext", "Classical.choice", "Quot.sound"}
QUAL = re.compile(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$")

def exact(reports, terms):
    actual = [name for name, _ in reports]
    if actual != list(terms):
        raise ValueError(("Unexpected declaration in the report", actual[:4], list(terms)[:4]))
    assert all(set(axs) <= AX and len(set(axs)) == len(axs) for _, axs in reports)
    return reports

def all_names(build):
    path = HERE / "names.json"
    assert hashlib.sha256(path.read_bytes()).hexdigest() == PIN
    full = json.loads(path.read_bytes())
    assert len(full) == 184 and full.keys() <= build.data["modules"].keys()
    seen = Counter()
    changed = 0
    for k, spec in build.data["modules"].items():
        names = full.get(k, spec["checks"])
        assert len(names) == len(spec["checks"])
        for old, actual in zip(spec["checks"], names, strict=True):
            if old != actual:
                assert actual.endswith("." + old)
                changed += 1
        # The ordinary verifier revalidates the raw log against this object.
        answers = build.validate(k)["answers"]
        exact(answers, names)
        seen.update(names)
    assert changed == 282 and len(seen) == 5937 and sum(seen.values()) == 5938
    assert {k:v for k,v in seen.items() if v>1} == {"EdenSix.lower":2}
    return dict(names=len(seen), lines=sum(seen.values()), expanded=changed, index=PIN)

def positives(text, names, reference, norm):
    """The line breaks of #check can depend on the name width. Only fold whitespace."""
    checks = list(names)
    lines = text.splitlines()
    i = 0
    out = {}
    for idx, term in enumerate(checks):
        begin = i
        while i < len(lines) and not QUAL.fullmatch(lines[i]):
            i += 1
        assert i > begin and i + 1 < len(lines), term
        first, second = QUAL.fullmatch(lines[i]), QUAL.fullmatch(lines[i+1])
        assert first and second and first[1] == term and second[1] == f"V6Audit.exact{idx}", term
        show = " ".join(" ".join(lines[begin:i]).split())
        if term == "EdenSix.effective":
            prefix = term+" (r L : ℕ) (h : 16 * (r + 1) * 4 ^ r ≤ L) : "
            assert show.startswith(prefix), show[:135]
            body = "∀ (r L : ℕ), 16 * (r + 1) * 4 ^ r ≤ L → " + show[len(prefix):]
        else:
            prefix = term+" : "
            assert show.startswith(prefix), show[:135]
            body = show[len(prefix):]
        assert norm(body) == reference[term], (term, body[:135])
        out[term] = norm(body)
        i += 2
    assert i == len(lines) and out == reference
    return out

def reject_display_errors(text, names, reference, norm):
    broken = [text+"trailing\n", text.splitlines()[0], "",
              text.replace("401430268786", "401430268787", 1),
              text.replace("(r L : ℕ) (h :", "(r L : ℕ) (h2 :", 1),
              text.replace("EdenSix.upper", "Unrelated.EdenSix.upper", 1),
              text.replace("V6Audit.exact0", "Other.V6Audit.exact0", 1)]
    for n in names:
        broken.append(text.replace(n, "Unrelated."+n, 1))
    for sample in broken:
        assert sample != text
        try:
            positives(sample,names,reference,norm)
        except (AssertionError,KeyError,IndexError):
            continue
        raise ValueError("A corrupted positive display was accepted")
    return len(broken)

def edges(path, keep):
    """B marks usage in both type and body, V value only, T type only, S structure."""
    result = {}
    totals = Counter()
    for line in path.read_text().splitlines():
        mod,kind,name,*arcs = line.split("\t")
        assert name and name not in result and mod and kind
        assert all(len(a)>1 and a[0] in "BVTS"for a in arcs)
        assert len({a[1:]for a in arcs}) == len(arcs)
        totals.update(a[0] for a in arcs)
        result[name] = [a[1:] for a in arcs if a[0] in keep]
    return result, dict(sorted(totals.items()))

def reach(network, *seeds):
    stack = [*seeds]
    seen = set()
    while stack:
        n = stack.pop()
        if n not in seen:
            seen.add(n)
            stack.extend(network[n])
    return seen

def require(network, starts, points, label):
    live = reach(network, *starts)
    missing = set(points) - live
    if missing:
        raise ValueError(("Missing proof expression",label,len(missing),sorted(missing)[:6]))
    return live


def demand(graph, src, *dst):
    missing = set(dst) - set(graph[src])
    if missing:
        raise ValueError(("Expected direct use in a proof body", src, sorted(missing)[:4]))

def lower_bindings(graph, src, sectors=range(17)):
    """Use the grid dimensions independently of the lists encoded in the witness."""
    totals = Counter()
    prefix = "EdenTri.GridFee."
    for d in sectors:
        for m in range(3):
            for n in range(3):
                if (d == 0 and m > n) or (d == 16 and m != 0):
                    continue
                code = f"{d:02}{m}{n}"
                stem = "EdenTri.Raw."
                done = prefix + "done" + code
                fit = stem + "fitted" + code
                raw = "EdenSix.c" + code
                demand(graph, prefix+f"sector{d:02}", done)
                demand(graph, done, fit)
                demand(graph, fit, raw, stem+"fitted_of",
                       *(stem+k+code for k in ("safe","whole","count")))
                totals["centres"] += 1
                width = 4*(69+d)
                for g in range(2 if d==0 and m*n else 1):
                    label = code+str(g)
                    rect = prefix+"rectk"+label
                    ns = "EdenSix.Rk"+label+"."
                    finish = ns+"complete"
                    demand(graph, done, rect)
                    demand(graph, rect, finish, fit, raw, ns+"forest", prefix+"instance_done")
                    demand(graph, finish, raw, ns+"forest", ns+"flagL", ns+"flagR",
                           ns+"funds", ns+"okforest", ns+"colsCount", ns+"clean",
                           ns+"part0to"+str(width), "EdenSix.book")
                    code_text = (src/("S6Stampk"+label+".lean")).read_text()
                    leaves = re.findall(
                        r"(?m)^theorem (part(\d+)to(\d+)) : RegionTag forest book (\d+) flagR c(\d+) (\d+) (\d+) := ⟨by decide \+kernel⟩$",
                        code_text)
                    used = reach(graph, finish)
                    first = 0
                    for key, lo, hi, gap, centre, start, size in leaves:
                        assert centre == code and int(gap) == d and ns+key in used
                        assert int(lo) == first == int(start) and int(size) > 0
                        first += int(size)
                        assert first == int(hi)
                    assert first == width, (finish,first,width)
                    totals["leaves"] += len(leaves)
                    totals["rows"] += width
                    totals["rectangles"] += 1
    return dict(totals)

def projection_bindings(graph, src, mods):
    """Match each proof of a projected class to its checked pieces."""
    passed = Counter()
    for i in range(171):
        name = f"X6Proof{i:03}"
        prefix = f"Signed1184.Shared.R{i}."
        root = prefix+"verified"
        leaves = [m for m in mods[name]["deps"] if m.startswith("X6DenseCheck")]
        if leaves:
            targets = set()
            for m in leaves:
                check, = mods[m]["checks"]
                assert check.startswith(f"Raw1184.F{i}.")
                targets.add(check)
            assert len(targets) == len(leaves)
            passed["dense_classes"] += 1
            passed["dense_checks"] += len(targets)
            targets.add(f"Raw1184.F{i}.entry")
        else:
            plain = (src/(name+".lean")).read_text()
            nodes = re.findall(r"(?m)^theorem ([rc]\d+) : Pieces\.take ", plain)
            assert "r0" in nodes and "c0" in nodes
            passed["direct_classes"] += 1
            passed["direct_checks"] += len(nodes)
            targets = {prefix+n for n in nodes}
            targets.add(prefix+"input")
        require(graph,[root],targets,name)
    return dict(passed)

def upper_bindings(graph, src, mods):
    """The physical keys are checked separately from the projected classes."""
    passed = Counter(projection_bindings(graph, src, mods))
    for d in range(21):
        for u in range(11):
            first = 0 if d else u
            for v in range(first,11):
                key = f"Serial1184.Grid.key{d:02}_{u:02}_{v:02}"
                assert key in graph
                passed["grid_keys"] += 1
    return dict(passed)


def finite_routes(net):
    """Marginals use a joint event. Reachability alone would accept the reverse use."""
    windows = ["Narrow", "Wide", "First", "Second"]
    def key(role, name):
        return "EdenBands."+role+name
    roles = ["together", "apart", "tails", "early", "late"]
    accounting = {key(role,w) for role in roles for w in windows}
    direct = {}
    for pos,w in enumerate(windows):
        for role in ["together","tails"]:
            direct[key(role,w)] = {key("early",w), key("late",w)}
        direct[key("apart",w)] = {key("together",w)}
    for k,selected in enumerate([windows[:2],windows[2:]]):
        direct["EdenSix."+["million","previous_windows"][k]]={key("together",w)for w in selected}
        direct["EdenSix."+["marginals","previous_marginals"][k]]={key("apart",w)for w in selected}
    direct["EdenSix.tails"]={key("tails",w)for w in windows}
    def good(src,edges):
        return (accounting & set(edges))==direct[src]
    for src, expected in direct.items():
        assert good(src,net[src]),src
    demand(net,"EdenSix.common",*["EdenSix."+n for n in ("lower","upper","million","converges","effective")])
    demand(net,"EdenSix.million","EdenBands.mean")
    changes=0
    for idx,w in enumerate(windows):
        joint=["EdenSix.million","EdenSix.previous_windows"][idx//2]
        apart=["EdenSix.marginals","EdenSix.previous_marginals"][idx//2]
        for src,left,right in [(joint,"together","apart"),(apart,"apart","together"),
                               (key("tails",w),"early","late"),(key("tails",w),"late","early")]:
            variant=[key(right,w) if n==key(left,w) else n for n in net[src]]
            assert not good(src,variant),(src,left,right)
            changes+=1
    return dict(direct=len(direct),rejected=changes)


def owners(path,plan):
    """Cross-check the imported closures without guessing the owner of an equation theorem."""
    flags = {n:1<<i for i,n in enumerate(plan["order"])}
    imports = {}
    for n in plan["order"]:
        imports[n]=flags[n]
        for dep in plan["modules"][n]["deps"]:
            imports[n] |= imports[dep]
    owner={}
    with path.open()as log:
        for line in log:
            m,t,x,*_ = line.rstrip("\n").split("\t")
            assert m in flags and x not in owner
            owner[x]=m
    unusual={}
    with path.open()as log:
        for line in log:
            m,_,x,*edges = line.rstrip("\n").split("\t")
            for edge in edges:
                target=edge[1:]
                if imports[m] & flags[owner[target]]:continue
                base=re.fullmatch(r"(.+)\.eq_\d+",target)
                assert base and base[1] in owner and (imports[m] & flags[owner[base[1]]]),(x,target)
                unusual.setdefault(target,[]).append([m,x,edge[0]])
    checked={}
    if unusual:
        with path.open()as log:
            for line in log:
                m,kind,x,*edges=line.rstrip("\n").split("\t")
                if x not in unusual:continue
                base=x.rsplit(".",1)[0]
                assert kind=="thm" and "B"+base in edges,(m,x)
                for caller,_,_ in unusual[x]:
                    assert all(imports[caller] & flags[owner[e[1:]]] for e in edges),(x,caller)
                checked[x]=dict(reported=m,base=base,base_owner=owner[base],calls=sorted(unusual[x]))
    assert checked.keys()==unusual.keys()
    return dict(owners=len(set(owner.values())),imports=len(flags),
         unrepresented=sorted(flags.keys()-set(owner.values())),
         equations=checked, references=sum(len(v)for v in unusual.values()))
