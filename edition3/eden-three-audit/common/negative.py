"""Recheck path, exponent and endpoint substitutions in the common environment."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).parent.resolve()))
from common import *
def controls(which):
    models={'one':(G+V1,'PaperBounds'),'three':(G+v2(),'TheoremThree')}
    paths,root=models[which]
    anchor(paths)
    src=['import EdenCommon','import '+root,'open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenCommon',
      'open scoped Topology','set_option maxHeartbeats 4000000','set_option maxRecDepth 8192',
      'example : P = Measure.infinitePi (fun _ : Edge ↦ expMeasure 2) := rfl',
      'example (v : Vertex) : Step.north.edge v = Step.east.edge v := rfl']
    if which=='one':
        src.extend([
        'example : (3843339738:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed (1,0)) := EdenPaper.lower',
        'example : actualSourceTimeConstant (latticeEmbed (1,0)) ≤ 434953313/1000000000 := EdenPaper.upper',
        'example : ∃! μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧ ∀ᵐ w ∂P, Tendsto (fun n : ℕ ↦ T n w / (n+1:ℝ)) atTop (𝓝 μ) := EdenPaper.unique_limit',
        'example : EdenBatch.Covered 0 6568 := EdenBatch.AllBlocks'])
    else:
        src.extend([
        'example : (384334085775198:ℝ)/1000000000000000 < actualSourceTimeConstant (latticeEmbed (1,0)) := EdenRevision.decimal_interval.1',
        'example : actualSourceTimeConstant (latticeEmbed (1,0)) ≤ (1739813254:ℝ)/4000000043 := Tight.upper',
        'example : 384334085775197/1000000000 < ∫ w, T 999999 w ∂P := EdenRevision.million_mean',
        'example : Tight.Complete 0 6568 := Tight.AllMargins'])
    file=O/'extra'/('Wrong'+which.title()+'.lean')
    file.write_text('\n'.join(src)+'\n')
    r=sp.run([B/'lean',*flags,file.name],cwd=file.parent,text=True,env=where(paths),
       stdout=sp.PIPE,stderr=sp.STDOUT)
    file.with_suffix('.log').write_text(r.stdout)
    idx=re.findall(r'^'+file.stem+r'\.lean:(\d+):[0-9]+: error(?:\([^)]*\))?: (.*)$',r.stdout,re.M)
    assert r.returncode and [int(i) for i,_ in idx]==list(range(7,13))and all('type mismatch'in e.lower() for _,e in idx),idx
    print('PASS six wrong-bindings controls',which,flush=True)
def repetition():
    path=root('EDEN_FINITE')/'work/objects'
    r=check('RepeatedTilt',G+[path]+V1,'extra')
    assert len(r['reports'])==2
    wrap=K/'work/validation'
    old=wrap/'RepeatedArrow.olean'
    assert sha(old)==load(K/'results/validation/RepeatedArrow.json')['object']
    replay(['RepeatedArrow'],[wrap]+V1,'extra')
if __name__=='__main__':
    for x in sys.argv[1:]:
        if x=='repeat':repetition()
        else:controls(x)

