"""Compute a graph of expression dependencies, excluding libraries."""
import re,collections,hashlib,json
from pathlib import Path
D=Path(__file__).resolve().parent
roots=['EdenBounds.version_four','PR839.certified','EdenIndependent.from_fourth',
       'EdenIndependent.four_events','EdenIndependent.from_manuscript',
       'EdenBounds.claim839','EdenBounds.upper','EdenBounds.lower',
       'EdenBounds.decimal','EdenBounds.literal','EdenBounds.million',
       'IndependentAxis.enclosure','IndependentAxis.variational','IndependentAxis.attained',
       'IndependentAxis.line_minimum','IndependentAxis.measurable_window',
       'IndependentAxis.raw_integrable','EdenFitted.sharp_grid','EdenFitted.sharp',
       'EdenResidual.fixed','MassAlign.marked_transfer','MassAlign.cone_H','MassAlign.sample',
       'MassAlign.literal','MassData.certificate','MassDataCheck.nontrivial',
       'MassDataCheck.duplicate_control','TransferCheck.bilateral','MassAlign.axial_speed',
       'VirtualCheck.singleton','PR839.exposed','PR839.nonnegative','SquareAudit.paper']
def trace():
    raw=(D/'Inspect.lean').read_bytes()
    assert hashlib.sha256(raw).hexdigest()=='003a2dd0135b73b78695137adf3cd1f27ea2862277f6b0a19e71349a66a83df9'
    s=raw.decode().replace('import Lean\n','import Lean\nimport AuditV4\n')
    s=s.replace('    for q in ci.getUsedConstantsAsSet do', '''    let types := ci.type.getUsedConstantsAsSet
    let body := match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstantsAsSet
      | none => ({} : NameSet)
    for q in ci.getUsedConstantsAsSet do''')
    s=s.replace('          row := row.push q.toString','''          let kind := if types.contains q then
            (if body.contains q then "B" else "T") else
            (if body.contains q then "V" else "S")
          row := row.push (kind ++ q.toString)''')
    return s+'\n#inspectEden "owned.txt" "proof.tsv" '+' '.join(roots)+'\n'+''.join('#print axioms '+n+'\n' for n in roots)

def parse(p,owned):
    items={}
    for row in p.read_text().splitlines():
        owner,k,n,*refs=row.split('\t')
        assert owner in owned and n not in items,(owner,n)
        assert k in ('thm','def','nat','opaque','inductive','ctor','rec')
        assert all(a[:1]in ('B','S','T','V') and len(a)>1 for a in refs)
        out={a[1:]:a[0]for a in refs}
        assert len(out)==len(refs)and 'Preview'not in n and 'pilot'not in n
        items[n]=(owner,k,out)
    assert all(set(refs)<=items.keys()for _,_,refs in items.values())
    return items
def walk(rows,root,types=True):
    todo=collections.deque([root]);parent={root:None}
    while todo:
        h=todo.popleft()
        for n,t in sorted(rows[h][2].items()):
            if n not in parent and (types or t in ('B','V')):
                todo.append(n);parent[n]=h
    return parent
def path(parent,n):
    seq=[]
    while n is not None:
        seq.append(n);n=parent[n]
    return seq[::-1]
def digest(items,ns):
    h=hashlib.sha256();counts=collections.Counter()
    for n in sorted(ns):
        mod,k,refs=items[n]
        counts.update(refs.values())
        h.update((json.dumps([n,mod,k,sorted(refs.items())],ensure_ascii=False)+'\n').encode())
    return dict(nodes=len(ns),edges=sum(counts.values()),classes=dict(counts),
        modules=len({items[n][0]for n in ns}),sha256=h.hexdigest())

def verify(pathname,owned):
    x=parse(pathname,owned)
    paths={n:walk(x,n)for n in roots}
    assert set(x)==set().union(*(s.keys()for s in paths.values()))
    low=['EdenFitted.'+n for n in ['lower','all_contact','all_end','certified_drift',
         'Encode.fused','Encode.boundary','grid_nonneg','series_nonneg','contact_mag',
         'local_contact','local_end','Initial.flat_sq','dominates','Rate.transfer',
         'Flow.drift','contact_le_of_int','end_le_of_int','ends','speed_exact']]
    low+=['EdenFitted.gap'+str(i)for i in range(19)]
    low+=['EdenWall.scaled_bound','EdenRect.rectangle_bound','EdenAxis.mu']
    high=['SquareAudit.paper','Match839.upper_of_paper','Match839.identify','Match839.physical',
          'FPP.axial_bound','Arithmetic.all_checks','Packed.nonnegative','Packed.safe',
          'Marked.table_eq','Marked.contact_nonnegative','Marked.physical_drift','Marked.stable',
          'Arithmetic.parameters','Arithmetic.speed','Arithmetic.cone','FPP.Engine.bound']
    high+=['Arithmetic.batch'+str(i)for i in range(21)]
    high+=['Arithmetic.batch'+str(d)+'_'+str(u)for d in range(21)for u in range(8)]
    model=['IndependentAxis.law','IndependentAxis.cost','IndependentAxis.passage',
           'IndependentAxis.line','IndependentAxis.identify','IndependentAxis.limits',
           'EdenShared.L1','EdenBounds.common','EdenBounds.lower','EdenBounds.combined']
    fin=['EdenV4.'+n for n in ('sharp','wide','fast_scalar','slow_scalar','mean_low_of_bound',
         'mean_high_of_bound','older_fast','older_slow','first_exit','line_exit','fast','slow',
         'window','price','mean_rectangle')]
    mass=['MassAlign.'+n for n in ['marked_transfer','pull_cast','arithmetic_entry','shift',
         'physical_form','pairing','omega_cast']]
    mass+=['PR839.'+n for n in ['face_eq','coefficient_eq','contact_eq','nonnegative']]
    mass+=['MassData.entry','MassData.FLOW','MassData.matrices','MassData.H','MassData.Ω']
    mass+=['MassData.mask'+str(i)for i in range(8)]
    required={'EdenBounds.lower':low,'EdenBounds.upper':high,
       'EdenBounds.version_four':model+low+high+fin,
       'PR839.certified':low+high+mass+fin,
       'EdenIndependent.from_fourth':['EdenBounds.version_four','EdenIndependent.pass_eq','EdenIndependent.line_eq'],
       'EdenIndependent.from_manuscript':['EdenIndependent.implication','EdenBounds.common'],
       'EdenIndependent.four_events':['IndependentAxis.simultaneous','EdenV4.wide'],
       'IndependentAxis.enclosure':['EdenRect.correct','EdenRect.effective'],
       'EdenResidual.fixed':['EdenFitted.lower','EdenResidual.vanishes']}
    traces={}
    for n,needed in required.items():
        missing=set(needed)-paths[n].keys()
        if missing:raise AssertionError((n,sorted(missing)))
        traces[n]={k:path(paths[n],k)for k in sorted(needed)}
    # Explicit proof-term dependencies, excluding type-only and structural links.
    # A name merely appearing in the goal cannot discharge a certificate obligation.
    body={
       'EdenBounds.lower':low[:-1],
       'EdenBounds.upper':high,
       'EdenBounds.version_four':low[:-1]+high+fin+
          ['EdenBounds.combined','EdenShared.L1','IndependentAxis.limits','IndependentAxis.identify'],
       'PR839.certified':mass+low[:-1]+high+fin,
       'EdenIndependent.from_fourth':['EdenBounds.version_four'],
       'EdenIndependent.from_manuscript':['EdenIndependent.implication','EdenBounds.common'],
       'EdenIndependent.four_events':['IndependentAxis.simultaneous','EdenV4.wide'],
       'IndependentAxis.enclosure':['EdenRect.correct','EdenRect.effective']}
    values={}
    for n,pins in body.items():
        actual=walk(x,n,False)
        if set(pins)-actual.keys():raise AssertionError(('proof body',n,sorted(set(pins)-actual.keys())))
        values[n]={k:path(actual,k)for k in sorted(pins)}
    assert not set(high)&paths['EdenBounds.lower'].keys()
    assert not set(low[:-3])&paths['EdenBounds.upper'].keys()
    assert not any(n.startswith('EdenPair.') for n in x)
    return dict(total=digest(x,x),roots={n:digest(x,nodes)for n,nodes in paths.items()},paths=traces,proof_paths=values,
        via_value={n:len(walk(x,n,False)) for n in roots})
