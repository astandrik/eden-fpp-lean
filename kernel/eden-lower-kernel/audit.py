from pathlib import Path
import collections,hashlib,sys,json,subprocess as sp,os,re
D=Path(__file__).parent.resolve()
assert __debug__
def sha(p):
    with open(p,'rb')as f:return hashlib.file_digest(f,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def check(root):
    cfg=load(root/'closure.json')
    report=load(root/'audit/index.json')
    assert report['roots']==cfg['roots']==['LowerAudit']
    modules=cfg['modules']
    assert len(modules)==357 and modules.keys()==report['modules'].keys()
    assert sum('number' in x for x in modules.values())==34
    assert sha(root/'source/lake-manifest.json')=='ca43c682eeb15dd6c3e5d932575a27198bf92d48fc602d5561a7388f12e5a59d'
    names=[]
    for name,x in modules.items():
        rec=root/'audit'/(name+'.json'); r=load(rec)
        assert sha(rec)==report['modules'][name]
        assert r['key']['inputs']==x
        assert r['key']['lean']==report['lean'] and '4.33.1' in report['lean']
        assert r['key']['imports']=={k:report['modules'][k] for k in x['deps']}
        log=root/'audit'/(name+'.log')
        assert sha(log)==r['log']
        if 'number'in x:
            f=root/'source/Flat.lean';p=root/'inputs'/(x['number']+'.bin')
            assert sha(f)==x['source'] and sha(p)==x['bytes'] and x['size']==p.stat().st_size
            assert 'doCheck := true'in f.read_text()
            assert [l.split()[:2]for l in log.read_text().splitlines()]==[['write',name],['check',name]]
        else:
            f=root/'source'/Path(*name.split('.')).with_suffix('.lean')
            assert sha(f)==x['source']
            assert not re.search(r'^\s*(axiom|admit|sorry|unsafe|run_tac)\b|\bnative_decide\b|\bofReduceBool\b',f.read_text(),re.M)
            expected=re.findall(r'^#print axioms (\S+)',f.read_text(),re.M)
            if any('.'not in n for n in expected):
                prefix,=re.findall(r'^namespace (\S+)',f.read_text(),re.M)
                assert prefix.startswith('Wide.Trace.Saved')
                expected=[prefix+'.'+v for v in expected]
            out=log.read_text()
            assert 'error:' not in out and 'sorryAx' not in out and 'ofReduceBool' not in out
            got=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",out,re.M)
            assert all(not a or set(a.split(', '))<={'propext','Quot.sound','Classical.choice'} for _,a in got)
            assert sorted(expected)==sorted(r['reports'])==sorted(n for n,ax in got),name
            names.extend(expected)
    assert len(names)==976 and len(set(names))==970
    text=(root/'audit/LowerAudit.log').read_text()
    assert 'EdenPaper.lower :' in text and 'EdenPaper.lower_data :' in text and 'EdenPaper.limit_lower :' in text
    assert '3843339737 / 10000000000 ≤ actualSourceTimeConstant (latticeEmbed (1, 0))' in text
    assert '384333973715964 / 1000000000000000 < actualSourceTimeConstant' in text
    assert 'Measure.infinitePi' in text and 'sInf' in text and 'expMeasure 1' in text
    for name in ['lower','lower_data','lower_fine','lower_log','limit_lower']:
        assert f"'EdenPaper.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]" in text
    print('PASS 357 modules, 34 numeric inputs, 976 axiom responses, 970 distinct names. Exact model and endpoints in the saved receipts.')
def saved():
    sums={}
    for s in (D/'SHA256SUMS').read_text().splitlines():
        h,f=s.split('  ',1);p=D/f
        assert p.is_file()and not p.is_symlink() and p.resolve().is_relative_to(D)and f not in sums
        assert sha(p)==h,f
        sums[f]=h
    assert {str(p.relative_to(D))for p in D.rglob('*')if p.is_file()and p!=D/'SHA256SUMS' and p.relative_to(D).parts[0]!='work'}==set(sums)
    print('PASS',len(sums),'checksums')
    check(D)
if __name__=='__main__':saved()
