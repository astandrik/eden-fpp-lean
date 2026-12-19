"""Independent numerical replay of s-d-h #1184. No network or installation."""
from pathlib import Path
import sys,os,time,hashlib,subprocess,difflib,json
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
assert sys.byteorder=='little' and sys.version_info[:2]==(3,12)
root=Path(__file__).resolve().parent
src=root/'src';tmp=root/'tmp';data=root/'data';logs=root/'logs'
os.chdir(root)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(p):return json.loads(p.read_bytes())
def sources():
    files={}
    for line in (root/'SHA256SUMS').read_text().splitlines():
        h,name=line.split('  ',1);f=root/name
        assert name not in files and f.is_file()and not f.is_symlink()
        assert f.resolve().is_relative_to(root) and sha(f)==h,name
        files[name]=h
    for folder in [src,data/'classes',root/'expected']:
        assert {f.relative_to(root).as_posix()for f in folder.rglob('*')if f.is_file()}<={*files}
    for f in ['replay.py','data/integer.json','src/verify.py','src/survey.py','src/proof_check.cpp']:assert f in files
    return files
def run(step,cmd):
    assert not (root/'PAUSE').exists()
    start=time.monotonic()
    print('begin',step,flush=True)
    with (logs/(step+'.txt')).open('xb')as log:
        proc=subprocess.run(cmd,cwd=root,env=env,stdout=log,stderr=subprocess.STDOUT)
    elapsed=time.monotonic()-start
    lines=(logs/(step+'.txt')).read_text().splitlines()
    print(step,'exit',proc.returncode,'s',round(elapsed,3),'last',lines[-1][:400]if lines else '',flush=True)
    assert files==sources()
    if proc.returncode:
        print('\n'.join(lines[-12:])[:1200]);raise SystemExit(proc.returncode)
def python(step,*args):
    run(step,[sys.executable,'-IB','-S',src/args[0],*args[1:]])
def group(name):
    assert not any(x.is_symlink()for x in (data/name).rglob('*'))
    v=load(data/name/'summary.json');check=load(root/'expected'/(name+'.json'))
    fields=['case','original','adjusted','first','bad'] if name=='survey'else [
        'key','raw','C61','T2','T3','counts','minimum','original','raw_neg']
    group=hashlib.sha256();count=0
    for f in sorted((data/name).glob('??-??-??.json')):
        row=load(f)
        assert row[fields[0]]==list(map(int,f.stem.split('-')))
        group.update((json.dumps({key:row[key]for key in fields},sort_keys=True,separators=(',',':'))+'\n').encode())
        count+=1
    assert count==2486 and group.hexdigest()==check['portable']
    for k,m in check['summary'].items():assert m==v[k],(name,k)
    assert v['upper']=='100000000000000000/244506386786418781'
    print('portable',name,count,group.hexdigest(),flush=True)
def flags():
    f=tmp/'binary.sha256'
    return ''.join(sha(x)+'  '+x.name+'\n'for x in sorted(tmp.glob('*.dylib')))
def report():
    assert (tmp/'binary.sha256').read_text()==flags()
    group('full');group('survey')
    r=load(data/'classes_audited.json')
    assert {k:v for k,v in r.items()if k!='hashes'}==load(root/'expected/classes.json')
    assert r['classes']==171 and r['trivial']==455 and r['rays']==1666
    assert 'failed controls' in (logs/'control.txt').read_text()
    assert 'PASS liveness' in (logs/'buffers.txt').read_text()
    assert 'PASS two zero-charge paths' in (logs/'regression.txt').read_text()
    print('PASS: all 2,486 original blocks, all 2,486 zero-bond blocks and the 171 shared classes.')
    print('The numerical price is 100000000000000000 / 244506386786418781.')
    print('This does not run Lean or establish the separate physical comparison.')
files=sources()
if sys.argv[1:]==['verify']:
    print('PASS original archive files',len(files));sys.exit(0)
if sys.argv[1:]==['inspect']:
    report();sys.exit(0)
assert sys.argv[1:]==['full'],'Use verify, full or inspect.'
for folder in [logs,tmp,data/'full',data/'survey',data/'pilot2',data/'classes_audited.json']:
    assert not folder.exists(),'Use a new extracted directory.'
logs.mkdir();tmp.mkdir()
env=dict(os.environ,TMPDIR=str(tmp),CLANG_MODULE_CACHE_PATH=str(tmp/'clang'),TZ='UTC',OMP_NUM_THREADS='1',
         VECLIB_MAXIMUM_THREADS='1',OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1',PYTHONDONTWRITEBYTECODE='1')
for name in ('price','forest','proof_check'):
    run('compile-'+name,['c++','-std=c++20','-fPIC','-shared','-O3','-Wall','-Wextra','-Werror',
                         src/(name+'.cpp'),'-o',tmp/(name+'.dylib')])
(tmp/'binary.sha256').write_text(flags())
python('buffers','buffer_control.py','check')
python('control','verify.py','control')
python('small','verify.py','pilot')
python('signs','verify.py','run','0','1')
python('combine','verify.py','combine')
group('full')
python('regression','buffer_control.py','case')
python('surveyA','survey.py')
python('collect','survey_close.py')
group('survey')
python('assemble','rebuild_classes.py')
python('rays','proof_check.py')
report()
