from pathlib import Path
import sys,subprocess as sp,os,shutil,json
assert __debug__
D=Path(__file__).parent.resolve()
sys.path.insert(0,str(D))
import audit
audit.saved()
W=D/'work'
W.mkdir(exist_ok=True)
assert W.resolve()==W and not W.is_symlink()
for f in ['recheck.py','closure.json']:
    a,b=D/f,W/f
    if b.exists():assert a.read_bytes()==b.read_bytes()
    else:shutil.copyfile(a,b)
for f in ['source','inputs']:
    a,b=D/f,W/f
    if not b.exists():b.symlink_to(a,target_is_directory=True)
    assert b.resolve()==a.resolve()
sp.run([sys.executable,'-I','-B','-u','recheck.py'],cwd=W,check=True)
audit.check(W)
src=(W/'audit/LowerAudit.log').read_bytes()
assert src==(D/'audit/LowerAudit.log').read_bytes()
print(src.decode())
print('PASS: kernel replay of the concrete lower bound.')
