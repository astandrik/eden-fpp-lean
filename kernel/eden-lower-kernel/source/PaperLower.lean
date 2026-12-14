import RateJensen
import SymmetryAll
import EqualBands
import BandFinal
import GapFinal

/-! The paper lower certificate for the exponential Eden model. Every numerical
premise is discharged by a theorem checked on the actual finite integer inputs. -/
namespace EdenPaper
open LatticeNums EdenBaseFast OAI.PlanarFPP
open EdenAxis MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem lower_data :
    EdenLower.IntScan.checkAll
      (EdenLower.IntScan.Blocks.tableMSB (LatticeNums.read G))
      (EdenLower.IntScan.Blocks.tableMSB (LatticeNums.read F))
      (EdenLower.IntScan.Blocks.tableMSB (LatticeNums.read R)) = true := by
  apply LatticeNums.finish LatticeNums.upperBases _ EdenStencil.equalPairs LatticeNums.gaps
  intro k hk n hn _
  exact ⟨EdenReads.evenG k hk n hn, EdenReads.oddF k hk n hn, EdenReads.evenR k hk n hn⟩

theorem lower_log :
    Real.log (100/59) / (13728496/10000000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenVerify.cutoff_of_check _ _ _ lower_data

theorem lower_fine :
    384333973715964/1000000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenVerify.precise_lower _ _ _ lower_data

theorem lower :
    (3843339737:ℝ)/10000000000 ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenResult.lower_of_integers _ _ _ lower_data

theorem limit_lower :
    ∃ μ : ℝ, 3843339737/10000000000 ≤ μ ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) := by
  refine ⟨EdenAxis.mu,lower,?_⟩
  filter_upwards [EdenAxis.conv,EdenAxis.ae_weights] with w lim eq
  simpa only [point,axis_scale,eq,passageTime] using lim

end EdenPaper
