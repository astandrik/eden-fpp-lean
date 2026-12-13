"""Tie two fresh scalar runs to the exact finite formulas without executing log contents."""
from pathlib import Path
import subprocess, sys
if not __debug__:
    raise RuntimeError("Enable assertions")
if len(sys.argv)!=3:
    raise SystemExit("Usage: python3 -IB link.py LOWER_LOG UPPER_LOG")
root=Path(__file__).resolve().parent
args=[sys.executable,"-IB",str(root/"finite.py"),*[str(Path(p).resolve()) for p in sys.argv[1:]]]
result=subprocess.check_output(args,cwd=root,text=True)
assert result.strip()==(root/"runs/v5.log").read_text().strip()
print(result,end="")
print("PASS: the two scalar replays reproduce the v5 numbers")
