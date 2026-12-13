"""Read the integer certificates and audit their handoff to the FPP formulas."""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import re, json, math

if not __debug__:
    raise RuntimeError("Enable assertions")
ROOT = Path(__file__).resolve().parent
RUN = ROOT / "runs"
EVIDENCE = ROOT / "evidence/eden-fpp-time-constant-z2"


def one(s, start):
    rows = [r for r in s.splitlines() if r.startswith(start)]
    assert len(rows) == 1, start
    return rows[0]


def fields(s, start):
    return {k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',one(s,start))}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def lower(s):
    cfg = json.loads((ROOT/"extensions/rational/audit.json").read_text())
    assert one(s,"Original ").split()[1] == digest(EVIDENCE/"astandrik-8/run.py")
    assert one(s,"Original ").split()[3] == digest(ROOT/"extensions/rational/beyond_scalar.cpp")
    assert [one(s,f"ARRAY {i} ").split()[-1] for i in range(1,11)] == cfg['arrays']
    assert "accepted 13728496 3843339737" in s and "rejected 13728495" in s
    assert "negative control rejected altered f10" in s
    # Always select the complete block at the new rate. No monotonicity needed.
    tag = "rate 13728496/10000000 D6 13 D7 8 D8 5 D9 4 D10 3 bytes 271901152"
    assert s.count(tag) == 1
    block = s.split(tag)[1].split('accepted 13728496')[0]
    assert one(block,"PASS mu") == "PASS mu >= 3843339737/10000000000"
    assert one(block,"theta/c floors") == "theta/c floors 3843339737 3843339737"
    eq = re.findall(r'^equal maxima count (\d+) worst (-?\d+)',block,re.M)
    ne = re.findall(r'^unequal maxima count (\d+) worst (-?\d+)',block,re.M)
    tail = re.findall(r'^scaled tail (-?\d+) limit (\d+) negative allowance (\d+) corrected ceiling (-?\d+)',block,re.M)
    assert len(eq)==len(ne)==len(tail)==5
    minima = [3174609244,-1000000015,-99999998,-48000002,-211336]
    assert one(s,"independent positivity ") == f"independent positivity {minima} 387227830 10813541997"
    assert sum((6+i)*v for i,v in enumerate(minima)) == 10813541997 > 0
    count = 0
    for i,(D,E,U) in enumerate(zip([13,8,5,4,3],[115242090,19316268,2059780,277888,-529],
                                   [76667343,9506860,1222148,20980,-2241])):
        r = 6+i
        T,L,h,ceil = map(int,tail[i])
        assert L == D+(10 if r>=8 else 0)
        assert h == max(0,-minima[i])
        a = (D+1)**(r+1)-2*(D+1)*D**r+D**(r+1)
        b = ((D+1)**r-D**r)*L
        assert tuple(map(int,eq[i])) == (a,E) and tuple(map(int,ne[i])) == (b,U)
        count += a+b
        num = T*100**L+2*h*59**(L+1)
        assert ceil == math.ceil(F(num,41*100**L))
        if r==7:
            assert T<0 and ceil==3233656
    assert count==187016148 and one(block,"finite pairs ")==f"finite pairs {count}"
    assert num==int(one(block,"signed tail test ").split()[-1])==-511600729062624591451894339882608
    assert E<0 and U<0 and ceil==-124780
    assert "equal maxima count 3899059 worst 1032 " in s.split("rate 13728495/")[1]
    assert "R9 valid 1690981 positive 415148" in block and "R10 valid 989527 positive 1122" in block
    return F(13728496,10**7)


def upper(s):
    cfg = json.loads((ROOT/"extensions/wide/height.json").read_text())
    src = digest(EVIDENCE/"astandrik-9/run.py")
    assert src == digest(ROOT/"extensions/wide/run.py") == cfg["digests"]["run.py"]
    assert one(s,"Original input ").split()[2] == src
    assert one(s,"Original input ").split()[4] == digest(ROOT/"extensions/wide/wide_scalar.cpp")
    main = (RUN/"new-main.log").read_text()
    policy = (RUN/"policy-full.log").read_text()
    assert one(main,"Program ").split()[1]==src
    graph = one(s,"Export ").split()[1:7]
    assert graph == one(policy,"Export ").split()[1:7]
    assert graph[:3]==["13","13448351","247562138"] and len(graph)==6
    assert one(s,"verified phase=G")=="verified phase=G through_states=13448351 through_edges=247562138"
    g = fields(s,"lifts=")
    assert g['lifts']==247562138 and g['flags_checked']==247562138*8 and g['forced_lifts']==0
    assert g['max_total']==41 and g['max_charge']==6
    assert fields(s,"OK scale=")==dict(scale=10**9,conditions=107586808,starts=25010344,prices=968281272,scalar_sweeps=14)
    sweeps = [fields(s,f"sweep={i} ")["B"] for i in range(1,10)]
    assert sweeps==cfg["checkpoints"]==[int(one(main,f"sweep {i} ").split()[2]) for i in range(1,10)]
    assert sweeps==[fields(policy,f"sweep={i} ")["B"] for i in range(1,10)]
    assert fields(policy,"policy starts=")["hi"]==sweeps[-1]==434953314
    r = fields(s,"sweep=9 ")
    assert (r["relax"],r["V_seed"],r["V_min_OG"]) == (0,932917161,358030261)
    for p,b,v,u in [(13,436538487,940556152,359178726),(14,436660776,941147788,359267302),
                    (15,436783116,941739994,359355912)]:
        row=fields(s,f"CERT p={p} ")
        assert row["scale"]==10**9 and row["q"]==1000
        assert (row["B"],row["seed"],row["min"])==(b,v,u)
        assert row["checks"]==107586808 and row["starts"]==25010344
        assert math.ceil(F(row["num"]*10**12,row["den"]))==b
    return fields(s,"CERT p=14 "), r


def checked(low,high):
    c = lower(low)
    prices,mean = upper(high)
    changes=[(low,lower,term) for term in [
        "13728496/10000000","-529 word 1045503","-511600729062624591451894339882608",
        "3233656\n","10813541997","accepted 13728496 3843339737"]]
    changes += [(high,upper,term) for term in [
        "forced_lifts=0","B=434953314","seed=941147788","V_min_OG=358030261",
        "V_seed=932917161","checks=107586808","flags_checked=1980497104"]]
    for s,fun,term in changes:
        assert term in s
        digit = next(t for t in term if t.isdigit())
        corrupted = s.replace(term,term.replace(digit,'9' if digit!='9' else '8',1))
        try:
            fun(corrupted)
        except (ValueError, AssertionError, IndexError, KeyError):
            continue
        raise AssertionError(f"Undetected corruption of {term!r}")
    print("Record checks: 187016148 finite cases, signed tail, 9 sweeps, 3 tilts, 13 mutations rejected")
    return c, prices, mean
