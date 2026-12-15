"""Check the literal statement against nearby false transcriptions on the same imports."""
import re
import subprocess as sp
from pathlib import Path

AXIOMS = "depends on axioms: [propext, Classical.choice, Quot.sound]"


def generate(source):
    literal = (source / "Independent.lean").read_text()
    assert literal.count("theorem from_manuscript :") == 1
    assert literal.count("exact EdenWalk.version_three") == 1
    prop = " ".join(literal.split("theorem from_manuscript :")[1].split(" := by")[0].split())
    header = """import Independent
open MeasureTheory ProbabilityTheory Filter OAI.CompanionFPP EdenIndependent
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
noncomputable def other : Measure Sample :=
  Measure.infinitePi (fun _ : lattice.edgeSet ↦ expMeasure 2)
noncomputable def shifted (n : ℕ) (w : Sample) : ℝ :=
  sInf (Set.range fun p : lattice.Walk (0, 0) ((n : ℤ), 1) ↦ pathCost w p)
"""
    lines = header.splitlines()
    lines += ["theorem exactCopy : " + prop + " := EdenWalk.version_three", "#print axioms exactCopy"]
    mutations = [
        ("rate of the limit", "∀ᵐ w ∂law", "∀ᵐ w ∂other"),
        ("mass of the joint event", "995213141310 / 10^12 ≤ law.real", "995213141310 / 10^12 ≤ other.real"),
        ("law of expectation", "∫ w, T 1000000 w ∂law", "∫ w, T 1000000 w ∂other"),
        ("point versus line", "384326 ≤ T 1000000 w", "384326 ≤ L 1000000 w"),
        ("different vertex", "T n w /", "shifted n w /"),
        ("changed normalization", "T n w / (n : ℝ)", "T n w / ((n : ℝ) + 1)"),
        ("absolute value after integration", "∫ w, |T n w / (n : ℝ) - μ| ∂law",
         "|(∫ w, T n w / (n : ℝ) ∂law) - μ|"),
        ("unique limit", "∃! μ", "∃ μ"),
        ("lower drift", "4321247915177881", "4321247915177880"),
        ("upper rescaling", "4000000043", "4000000044"),
        ("rounded speed", "260190297195", "260190297194"),
        ("strict lower mean", "1000000000 < (∫", "1000000000 ≤ (∫"),
        ("upper mean", "43750757932", "43750757931"),
        ("distance", "T 1000000 w", "T 999999 w"),
        ("line threshold", "435712", "435711"),
        ("point threshold", "439102", "439101"),
        ("joint line threshold", "435810", "435712"),
        ("joint point threshold", "439165", "439102"),
        ("joint probability", "995213141310", "995213141311"),
        ("earlier probability", "999910001189", "999910001190"),
        ("earlier event", "440165", "440164"),
    ]
    bad = {}
    for label, old, new in mutations:
        changed = prop.replace(old, new, 1)
        assert changed != prop, label
        bad[len(lines) + 1] = label
        lines.append("example : " + changed + " := EdenWalk.version_three")
    assert len(bad) == len(set(bad.values())) == 21
    return "\n".join(lines) + "\n", bad


def validate(status, text, bad):
    assert status == 1
    assert not re.search(r"panic at|backtrace:|uncaught exception|fatal error|unknown identifier|"
                         r"signal [0-9]+:|terminate called|found a problem|stack overflow|"
                         r"invalid header|unknown module|sorryAx|ofReduceBool|declaration uses", text, re.I)
    assert [s for s in text.splitlines() if s.startswith("'") and "axiom" in s] == [
        "'exactCopy' " + AXIOMS]
    headers = re.findall(r"^NearMiss\.lean:(\d+):[0-9]+: error(?:\([^)]*\))?: (.*)$", text, re.M)
    assert [int(i) for i, _ in headers] == list(bad), headers[:3]
    assert all("type mismatch" in s.lower() for _, s in headers)
    assert text.count("error:") + text.count("error(") == len(bad)


def exercise(c, paths, source, out):
    text, bad = generate(source)
    name = out / "NearMiss.lean"
    name.write_text(text)
    env = c.where(paths)
    result = sp.run([c.B / "lean", *c.flags, name.name], cwd=out, env=env, text=True,
                    stdout=sp.PIPE, stderr=sp.STDOUT)
    raw = result.stdout
    (out / "NearMiss.log").write_text(raw)
    validate(result.returncode, raw, bad)
    for damaged in (raw.replace("Type mismatch", "Bad import", 1),
                    raw.replace("Classical.choice", "newAxiom", 1),
                    raw.replace("NearMiss.lean:", "Wrong.lean:", 1),
                    raw + "\nPANIC at compiler\n", raw + "\nerror: unrelated\n",
                    raw + "\nsignal 6: abort\n", raw + "\nterminate called\n",
                    raw + "\nfound a problem\n", raw + "\nstack overflow\n"):
        assert damaged != raw
        try:
            validate(result.returncode, damaged, bad)
        except AssertionError:
            continue
        raise AssertionError("Corrupt diagnostic was accepted")
    print("PASS 1 exact copy, 21 negative controls and 9 damaged transcripts", flush=True)
    return dict(positive=1, negative=list(bad.values()), transcripts=9, source=c.sha(name))
