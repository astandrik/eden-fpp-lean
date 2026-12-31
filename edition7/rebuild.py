#!/usr/bin/env python3
"""Recreate the publication assets offline from a verified checkout of edition7.
This reproduces packaging only. It does not build Lean or run the integer checks.
"""
from pathlib import Path, PurePosixPath
import argparse,hashlib,json,os,re,shutil,stat,subprocess,sys,tempfile,zipfile
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site):
    raise SystemExit("Use python3.12 -IB -S without optimization.")
home=Path(__file__).resolve().parent

def digest(p):
    assert p.is_file() and p.resolve()==p,p
    with p.open('rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()

def entries(folder):
    assert folder.is_dir() and folder.resolve()==folder
    contents={}
    for f in folder.rglob('*'):
        assert not f.is_symlink(),f
        if f.is_dir():continue
        n=f.relative_to(folder).as_posix()
        assert f.is_file() and not any(k.startswith('.')for k in n.split('/'))
        contents[n]=f
    assert len(contents)==len(set(k.casefold()for k in contents))
    return contents

def listed(file):
    items={}
    for line in file.read_text().splitlines():
        code,name=line.split('  ',1)
        assert re.fullmatch('[a-f0-9]{64}',code) and name not in items
        assert not name.startswith('/') and not {'.','..',''}&set(name.split('/'))and '\\'not in name
        items[name]=code
    return items

def write_zip(folder,output,plan):
    files=entries(folder)
    if plan['order']=='lexical':
        seq=sorted(files)
    elif plan['order']=='directories':
        seq=sorted(files,key=PurePosixPath)
    else:
        assert plan['order']=='checksum-last'
        seq=sorted(k for k in files if not k.endswith('/SHA256SUMS'))+[plan['last']]
    assert len(seq)==len(set(seq))==plan['count'] and set(seq)==set(files)
    with zipfile.ZipFile(output,'x',compression=zipfile.ZIP_DEFLATED)as z:
        for k in seq:
            meta=zipfile.ZipInfo(k,tuple(plan['date']))
            meta.create_system=3
            meta.external_attr=(stat.S_IFREG|0o644)<<16
            z.writestr(meta,files[k].read_bytes(),compress_type=zipfile.ZIP_DEFLATED,compresslevel=plan['level'])

def check(directory):
    actual={k:digest(f) for k,f in entries(directory).items()}
    expected=listed(home/'RELEASE.sha256')
    expected['SHA256SUMS']=digest(home/'RELEASE.sha256')
    assert expected.keys()==actual.keys(),sorted(expected.keys()^actual.keys())
    diffs=[k for k,v in expected.items()if actual[k]!=v]
    assert not diffs,('Byte differences in artifacts',diffs)
    print("Matched all",len(expected),"assets byte for byte.",flush=True)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('output',type=Path)
    p.add_argument('--pdf-python',type=Path,help='Interpreter with pypdf 6.21.4')
    p.add_argument('--compare',action='store_true',help='Verify an existing asset set without writing')
    opt=p.parse_args()
    src=entries(home)
    assert {k:digest(f)for k,f in src.items() if k!='SHA256SUMS'}==listed(home/'SHA256SUMS')
    dest=opt.output.absolute()
    assert dest==dest.resolve() and not dest.is_relative_to(home)
    if opt.compare:
        check(dest)
        return
    pdf=opt.pdf_python or Path(sys.executable)
    dest.mkdir()
    data=json.loads((home/'format.json').read_text())
    assert all(name in listed(home/'RELEASE.sha256')for name in data)
    for name,rule in data.items():
        assert Path(name).name==name and name.endswith('.zip')
        path=home/rule['from']
        assert path.is_relative_to(home) and '..'not in path.parts
        write_zip(path,dest/name,rule)
        print('Packed',name,flush=True)
    for file in ['eden-fpp-v7.tex','REPRODUCE.md']:shutil.copyfile(home/'paper'/file,dest/file)
    for name,f in entries(home/'tools').items():shutil.copyfile(f,dest/name)
    shutil.copyfile(home/'RELEASE.sha256',dest/'SHA256SUMS')
    subprocess.run([sys.executable,'-IB','-S',home/'proof/viewer/build_map.py',dest/'eden-fpp-v7-map.html'],check=True)
    with tempfile.TemporaryDirectory(prefix='typeset-',dir=dest)as scratch:
        rendered=Path(scratch)/'out'
        subprocess.run([pdf,'-IB',home/'paper/reproduce.py',dest/'eden-fpp-v7-supplement.zip',rendered],
                       check=True,cwd=home/'paper')
        shutil.copyfile(rendered/'rebuilt.pdf',dest/'eden-fpp-v7.pdf')
    check(dest)

if __name__=='__main__':main()
