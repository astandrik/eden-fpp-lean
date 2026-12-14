import QScan
import QuinnEqual
import SymmetryAll
import EqualBands
import BandFinal
import GapFinal

/-! Every premise here is instantiated with the actual numeral witnesses. -/
namespace Quinn7463
open EdenLower.IntScan (ITables)
open EdenLower.IntScan.Blocks (tableMSB)
open EdenBaseFast EdenLowWire
open OAI.PlanarFPP
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

noncomputable def g : ITables := tableMSB (LatticeNums.read LatticeNums.G)
noncomputable def f : ITables := tableMSB (LatticeNums.read LatticeNums.F)
noncomputable def R : ITables := tableMSB (LatticeNums.read LatticeNums.R)

theorem checked : Quinn.checkAll6 g f R = true := by
  unfold g f R
  apply LatticeNums.finish LatticeNums.upperBases _ EdenStencil.equalPairs LatticeNums.gaps
  intro k hk n hn _
  exact ⟨EdenReads.evenG k hk n hn, EdenReads.oddF k hk n hn, EdenReads.evenR k hk n hn⟩

theorem equal :
    ∀ t ≤ cut 5, ∀ n < count 5, valid 5 n = true → digit 5 n 0 ≤ t →
    valid 5 (flip 5 n t) = true →
    rim (LatticeNums.read LatticeNums.G) (LatticeNums.read LatticeNums.U) 5 n t +
    rim (LatticeNums.read LatticeNums.G) (LatticeNums.read LatticeNums.U) 5
      (flip 5 n t) (digit 5 n 0) ≤ -42 :=
  equal_of_bands (EdenStencil.equal 5 (by decide))

theorem same :
    ∀ x : EdenLower.Word 5, EdenLower.Good x → ∀ t ≤ EdenLower.cut 5,
      EdenLower.Good (EdenLower.back x t) →
      Quinn.same6 (Quinn.pad6 g) (Quinn.pad6 f) (Quinn.pad6 R) x t ≤ -42 :=
  same_of_bands _ _ _ _ (LatticeNums.upperBases 5 (by decide)) (EdenStencil.equal 5 (by decide))

theorem verified : Real.log (100/59) / (12963743746408643/9442948102500000) ≤
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  Quinn.verified g f R checked

theorem lower_fine : (38433408574925:ℝ)/100000000000000 <
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  Quinn.lower_fine g f R checked

theorem lower : (38433408574:ℝ)/100000000000 ≤
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  Quinn.lower g f R checked

end Quinn7463
