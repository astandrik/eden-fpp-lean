"""Names are pinned independently of the files that issue #print axioms."""
import re,collections
F='EdenFiniteDistance.'
verified=('checked','theorem2','tails','joint','previous')
allowed={'propext','Classical.choice','Quot.sound'}
def stable(m):
    if m=='TheoremTwo':return [F+n for n in verified]
    if m=='TheoremTwoAudit':
        return [F+n for n in (*verified,'early','events','point_integrable','line_integrable')]+[
          'EdenT2.mean','EdenT2Literal.same_intervals','EdenT2Literal.same_five',
          'EdenT2Review.original_environment','EdenT2Review.minimum']
    if m=='TheoremTwoMargins':return [F+n for n in ('stronger','comparison','earlier_level')]
    if m=='MeanClosed':return ['EdenT2.mean','EdenT2.point_mean_upper']
    if m=='TiltAudit':
        return ['EdenMoment.'+x for x in ('all_checked','rows','rangeU','leader','flat','seedMean','seedMeanLe')]
    return None
def guard(m,log,*,negative=False):
    # Some compiler-internal diagnostics are compatible with exit status zero.
    if re.search(r'PANIC at|backtrace:|uncaught exception|fatal error|terminate called|signal [0-9]+:|sorryAx|ofReduceBool|declaration uses',log,re.I):
        raise AssertionError((m,'unexpected diagnostic'))
    if not negative and re.search(r'\berror(?:\([^)]*\))?:',log):
        raise AssertionError((m,'unexpected error'))
def scan(m,src,log):
    guard(m,log)
    expect=re.findall(r'^#print axioms (\S+)',src,re.M)
    if stable(m) is not None:assert sorted(expect)==sorted(stable(m)),(m,'source report list')
    reports={}
    for line in log.splitlines():
        if line.startswith("'")and 'axiom'in line:
            hit=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",line)
            assert hit,(m,line)
            xs=hit[2].split(', ') if hit[2] else []
            assert set(xs)<=allowed and len(xs)==len(set(xs))and hit[1]not in reports,(m,line)
            if stable(m) is not None:
                expect_set={'propext'} if hit[1] in ('EdenMoment.seedMean','EdenMoment.seedMeanLe') else allowed
                assert set(xs)==expect_set,(m,line)
            reports[hit[1]]=xs
    assert sorted(reports)==sorted(expect),(m,len(expect),len(reports))
    return reports
def selftest():
    src='#print axioms plain\n#print axioms second'
    one="'plain' does not depend on any axioms"
    two="'second' depends on axioms: [propext, Quot.sound]"
    assert len(scan('test',src,one+'\n'+two))==2
    for m,s,o in [('test',src,one+'\n'+one),('test',src,two),('test',src,one+'\n'+two+'\n'+two),
      ('test',src,one+'\n'+two.replace('propext','sorryAx')),('test',src,one+'\n'+two+'?'),
      ('TheoremTwo','',''),('TheoremTwoAudit','',''),('MeanClosed','',''),('TiltAudit','',''),
      ('TheoremTwoMargins','',''),('test',src,'PANIC at Lean.Compiler\n'+one+'\n'+two),
      ('test',src,one+'\n'+two+'\nbacktrace:'),('test',src,'uncaught exception\n'+one+'\n'+two),
      ('test',src,one+'\n'+two+'\nerror: internal')]:
        try:scan(m,s,o)
        except AssertionError:continue
        raise AssertionError('malformed report accepted')
    print('PASS two valid forms and fourteen rejected mutations including internal diagnostics')
if __name__=='__main__':selftest()
