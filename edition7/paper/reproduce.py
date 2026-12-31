"""Rebuild the accompanying document from the supplementary archive.
Requires Tectonic with the fonts already cached, and pypdf in the selected Python."""
import sys,os,hashlib,shutil,tempfile,subprocess as sp,zipfile,json
from pathlib import Path as P
if not __debug__ or not sys.flags.isolated or not sys.flags.dont_write_bytecode:
    raise SystemExit('Use Python -IB with assertions enabled')
root=P(__file__).resolve().parent
stem='eden-fpp-v7'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def local_path(value):
    # Permit the documented ../ paths while detecting redirected or dangling links.
    current=P.cwd() if not P(value).is_absolute() else P(value).anchor
    current=P(current)
    for part in P(value).parts:
        if part==P(value).anchor:continue
        if part=='..':
            if not current.is_dir():raise ValueError('Missing parent directory in path')
            current=current.parent
        else:
            current=current/part
            if current.is_symlink():raise ValueError('Use physical paths, without symlinks')
    assert current==P(value).resolve()
    return current

def main():
    if len(sys.argv)!=3:raise SystemExit('Usage: python -IB reproduce.py eden-fpp-v7-supplement.zip NEW_DIRECTORY')
    z,out=map(local_path,sys.argv[1:])
    assert z.is_file()and z.resolve()==z and z.name==stem+'-supplement.zip'
    assert out.resolve()==out and not out.exists()and not out.is_relative_to(root)
    src=root/(stem+'.tex')
    with zipfile.ZipFile(z)as arc:
        assert len(arc.namelist())==len(set(arc.namelist()))
        actual={p.relative_to(root).as_posix():sha(p)for p in root.rglob('*')if p.is_file()}
        assert set(actual)==set(arc.namelist())
        for n,h in actual.items():
            assert not (root/n).is_symlink() and hashlib.sha256(arc.read(n)).hexdigest()==h
    out.mkdir()
    shutil.copyfile(src,out/src.name)
    shutil.copyfile(z,out/z.name)
    env=dict(os.environ,SOURCE_DATE_EPOCH='1798588800',TZ='UTC')
    sp.run(['tectonic','-C','--keep-logs',src.name],cwd=out,env=env,check=True)
    sp.run([sys.executable,'-IB',root/'attach.py',stem+'.pdf','rebuilt.pdf'],cwd=out,env=env,check=True)
    print('PDF',sha(out/'rebuilt.pdf'))
if __name__=='__main__':main()
