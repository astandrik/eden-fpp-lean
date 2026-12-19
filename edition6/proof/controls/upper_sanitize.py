"""Optional UBSan run with the exact unmodified v6 upper arithmetic archive.

Use Python 3.12, an existing compatible Clang installation and a new directory.
Run python3.12 -IB -S upper_sanitize.py eden-1184-integer-r2.zip /new/directory
The supplied replay.py performs the original preflight and post-run validation.
"""
from pathlib import Path
import sys,os,json,subprocess as sp,hashlib,zipfile,stat,re,time,datetime
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site):
    raise SystemExit("Use Python 3.12 -IB -S")
assert sys.version_info[:2]==(3,12) and len(sys.argv)==3 and sys.byteorder=="little"
archive=Path(sys.argv[1]).resolve()
work=Path(sys.argv[2]).absolute()
assert work.resolve()==work and not work.exists()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
key="b9db5fa58717fc543185ca23cfa6010f7b5a56ef35e3040607f383d5f84b8737"
assert sha(archive)==key
work.mkdir()
root=work/'eden-1184-integer-r2'
with zipfile.ZipFile(archive)as z:
    assert len(z.namelist())==len(set(z.namelist()))==196
    for entry in z.infolist():
        parts=entry.filename.split('/')
        assert len(parts)>=2 and parts[0]==root.name and not set(parts)&{'','.','..'}
        assert re.fullmatch("[a-zA-Z0-9._/-]+",entry.filename)
        assert not stat.S_ISLNK(entry.external_attr>>16)and entry.file_size<200000
        out=work.joinpath(*parts)
        out.parent.mkdir(parents=True,exist_ok=True)
        with out.open("xb")as f:f.write(z.read(entry))
assert sha(root/'SHA256SUMS')=="3eae6aa845decdf4a922da055be7a0171bff407221b9a54ad47417e7a359e551"
src=root/'src'
tmp=root/'tmp'
logs=root/'logs'
for p in (tmp,logs):p.mkdir()
env=dict(PATH=os.environ['PATH'],HOME=os.environ['HOME'],TZ='UTC',LC_ALL='C',TMPDIR=str(tmp),
         CLANG_MODULE_CACHE_PATH=str(tmp/'clang'),VECLIB_MAXIMUM_THREADS='1',OMP_NUM_THREADS='1',
         MKL_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1',PYTHONDONTWRITEBYTECODE='1',
         UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
def now():
    return datetime.datetime.now(datetime.UTC).isoformat(timespec="seconds")
records={}
def run(step,args):
    print(now(),'begin',step,flush=True)
    assert not (root/'PAUSE').exists()
    log=logs/(step+'.txt')
    clock=time.monotonic()
    with log.open("xb")as f:
        process=sp.Popen(args,cwd=root,stdout=f,stderr=sp.STDOUT,env=env)
        pid,status,usage=os.wait4(process.pid,0)
        assert pid==process.pid
        process.returncode=os.waitstatus_to_exitcode(status)
    elapsed=time.monotonic()-clock
    payload=log.read_text()
    print(now(),step,process.returncode,round(elapsed,3),flush=True)
    if process.returncode!=0 or re.search('runtime error:|UndefinedBehaviorSanitizer:|SUMMARY: .*Sanitizer',payload):
        print(payload[-1278:])
        raise SystemExit("Rejected "+step)
    records[step]=dict(wall=round(elapsed,3),cpu=round(usage.ru_stime+usage.ru_utime,3),
            rss_bytes=usage.ru_maxrss*(1 if sys.platform=='darwin'else 1024),exit=process.returncode,
            log=sha(log))
    (work/(step+'.json')).write_text(json.dumps(records[step],sort_keys=True)+'\n')
def py(step,name,*args):
    run(step,[sys.executable,'-IB','-S',name,*args])
py('initial','replay.py','verify')
flags=['-std=c++20','-fPIC','-shared','-O3','-Wall','-Wextra','-Werror',
       '-fsanitize=undefined','-fno-sanitize-recover=all']
compiler=sp.check_output(['c++','--version'],text=True,env=env).splitlines()[0]
assert 'clang' in compiler.lower()
for name in ('price','forest','proof_check'):
    run('compile-'+name,['c++',*flags,src/(name+'.cpp'),'-o',tmp/(name+'.dylib')])
bins=sorted(tmp.glob('*.dylib'))
assert len(bins)==3
for obj in bins:
    assert 'ubsan' in sp.check_output(['nm','-u',str(obj)],env=env,text=True).lower(),obj.name
(tmp/'binary.sha256').write_text(''.join(sha(p)+'  '+p.name+'\n' for p in bins))
py('buffers',src/'buffer_control.py','check')
py('control',src/'verify.py','control')
py('small',src/'verify.py','pilot')
py('signs',src/'verify.py','run','0','1')
py('combine',src/'verify.py','combine')
py('regression',src/'buffer_control.py','case')
py('surveyA',src/'survey.py')
py('collect',src/'survey_close.py')
py('assemble',src/'rebuild_classes.py')
py('rays',src/'proof_check.py')
py('inspection','replay.py','inspect')
result=(logs/'inspection.txt').read_text()
assert 'PASS: all 2,486 original blocks, all 2,486 zero-bond blocks and the 171 shared classes.' in result
assert sha(archive)==key
p=dict(archive=key,compiler=compiler,flags=flags,records=records,summary=result.splitlines())
(work/'confirmed.json').write_text(json.dumps(p,indent=1,sort_keys=True)+'\n')
print(result)
