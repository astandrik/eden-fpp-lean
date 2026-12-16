"""Expression dependency audit for the new lower bound.
Uses the v4 Lean visitor, distinguishing constants in proof values from those
only appearing in statement types. Test modules are intentionally unreachable.
"""
import json,re,collections
from pathlib import Path
root='EdenForty.'
top=['EdenForty.'+x for x in ('common','strict','lower','two_fifths_limit','sharper_limit','million',
     'Packed.verified01','Packed.allExact01','Packed.allPriced01','separate_tails','separate_windows')]
base=['Eden897.upper','IndependentAxis.limits','IndependentAxis.identify']
roots=top+base
trial=['EdenForty.from_verified01','EdenForty.sharp_lower_of_planes01',
        'EdenForty.unique_of_planes01','EdenForty.Million.narrow','EdenForty.Million.wide',
        'EdenForty.Packed.close_shared_4','EdenForty.Packed.close_single_3','EdenPrice.verified3_00']+base
standard={'propext','Classical.choice','Quot.sound'}

def trace_source(g,modules,goals):
    intro=g.trace().split('#inspectEden "owned.txt"')[0]
    assert intro.count('import AuditV4')==1
    assert all(re.fullmatch('[A-Za-z][A-Za-z_0-9]*',n)for n in modules)
    assert all(re.fullmatch('[A-Za-z][A-Za-z0-9_.]*',n)for n in goals)
    intro=intro.replace('import AuditV4','\n'.join('import '+n for n in modules))
    return intro+'#inspectEden "owned.txt" "proof.tsv" '+' '.join(goals)+'\n'+''.join('#print axioms '+n+'\n'for n in goals)

def stats(g,table,owners,prior,goals,expected=None):
    items=g.parse(table,set(owners)|set(prior['owned']))
    v4=g.parse(prior['table'],set(prior['owned']))
    shared=set(v4).intersection(items)
    assert all(items[n]==v4[n]for n in shared)
    full={n:g.walk(items,n) for n in goals}
    proof={n:g.walk(items,n,False) for n in goals}
    assert set(items)==set().union(*(s.keys()for s in full.values()))
    for n in base:
        assert set(full[n])==set(g.walk(v4,n)),n
    summary=dict(total=g.digest(items,items),v4_common=len(shared),
          by_root={n:g.digest(items,t)for n,t in full.items()},value_counts={n:len(p)for n,p in proof.items()})
    if expected is not None:
        assert goals==roots
        summary.update(verify(g,items,proof,full,expected))
    return summary,items,proof,full

def verify(g,items,proof,full,expected):
    low=proof['EdenForty.lower']
    allproof=proof['EdenForty.common']
    whole=full['EdenForty.common']
    model=['IndependentAxis.identify','IndependentAxis.limits','Eden897.upper']
    low_need=['EdenForty.'+x for x in ('sharp_lower_of_planes01','initial_sharp01','flat_sq_sharp01',
         'table_sharp01','central_sharp01','free_sharp01','lower01','local40',
         'grid40_of_passed01','ends40','plane40_of_passed01','projected_bound01_of_matrix',
         'Packed.verified01','Packed.allExact01','Packed.allPriced01','Packed.joined01',
         'Packed.accepted01_sound','Packed.claims_enclose01','Packed.of_checked01',
         'Packed.join01_rows','Packed.passed_of_claims01','growth01','glue01','accounting01')]
    low_need += ['EdenWall.scaled_bound','EdenRect.rectangle_bound',
         'EdenPrice.certified_of_small_numbers','EdenPrice.certified_of_spread_numbers',
         'EdenPrice.inSpread_of_aligned01','EdenPrice.Lanes.spread_sound','EdenPrice.Lanes.slice_sound']
    low_need += ['EdenPrice.inSpread'+str(d) for d in range(4,17)]
    low_need += ['EdenPrice.alignment'+str(d) for d in range(4,17)]
    low_need += ['EdenForty.Packed.exactRows'+str(d).zfill(2) for d in range(17)]
    low_need += ['EdenPrice.numbers'+k for k in ('0','1','2','3','Spread')]
    low_need += ['EdenPrice.'+v for v in expected['prices']]
    low_need += ['EdenForty.Packed.'+v for v in expected['rows']]
    finite=['EdenForty.Million.'+s for s in ('mean','early395','early389','late425','narrow','wide')]
    finite+=['EdenV4.window','EdenV4.slow','EdenV4.fast','Eden897.slow_one','Eden897.mean_high']
    upper=['Arithmetic897.batch'+str(d)+'_'+str(k) for d in range(21) for k in range(8)]
    def need(reachable,targets):
        missing=sorted(set(targets)-reachable.keys())
        assert not missing,(len(missing),missing[:24])
    need(low,low_need)
    need(allproof,model+finite+low_need+upper)
    need(proof['EdenForty.separate_tails'],['IndependentAxis.pair','EdenForty.Million.four_tails_of_lower',
         'EdenForty.Million.early395','EdenForty.Million.early389','EdenForty.Million.late425',
         'Eden897.slow_one','EdenForty.lower'])
    need(proof['EdenForty.separate_windows'],['EdenForty.Million.marginals',
         'EdenForty.Million.windows_of_lower','EdenForty.Million.narrow','EdenForty.Million.wide'])
    need(proof['EdenForty.two_fifths_limit'],model+low_need+upper)
    need(whole,['IndependentAxis.law','IndependentAxis.passage','IndependentAxis.line',
          'EdenTwoFifths','EdenSharper40','EdenMillion40'])
    assert 'Eden897.upper' not in low and 'Eden897.lower' not in low
    assert 'EdenFitted.lower' not in low
    assert not any(items[n][0].startswith(('Reject','Pilot','Calibrate'))for n in whole)
    assert len(expected['prices'])==133
    # The prover creates private names. Their concrete module owners and
    # terminal name components are both checked.
    done=collections.Counter()
    for n in low:
        last=n.split('.')[-1]
        if re.fullmatch(r'set(?:[0123]|Spread)_\d\d_\d\d_ok',last)or re.fullmatch(r'batch\d\d_\d\d\d_ok',last):
            done[items[n][0]]+=1
    assert dict(done)==expected['counts'],[(k,done[k],v)for k,v in expected['counts'].items()if done[k]!=v][:12]
    for n in expected['counts']:assert (n.startswith('CheckGap') or n.startswith('PriceArithmetic'))
    chosen=low_need[:36]+finite+model+['EdenPrice.verifiedSpread_36','EdenForty.Packed.exactRows16']
    return dict(checked_paths={n:g.path(allproof,n)for n in chosen},numerical_checks=dict(sorted(done.items())),
        upper_signs=len(upper),price_modules=len(expected['prices']),row_modules=len(expected['rows']))
