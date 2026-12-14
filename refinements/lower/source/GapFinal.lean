import GapProof
import GapLevel0
import GapLevel1
import GapLevel2
import GapLevel3
import GapLevel4
import GapLevel5

/-! All positive gaps through the designated explicit stopping point. The tail induction is
separate and uses the reserve already included here at widths eight and nine. -/
namespace LatticeNums
open EdenBaseFast
open Wide.Trace (Done actual gap_at_level)

theorem gap_checks : ∀ k < 6, ∀ a ≤ cut k, Done (actual k a) (EdenBaseFast.stop k) := by
  intro k hk
  match k with
  | 0 => exact Wide.Trace.Saved.K0.complete
  | 1 => exact Wide.Trace.Saved.K1.complete
  | 2 => exact Wide.Trace.Saved.K2.complete
  | 3 => exact Wide.Trace.Saved.K3.complete
  | 4 => exact Wide.Trace.Saved.K4.complete
  | 5 => exact Wide.Trace.Saved.K5.complete
  | _+6 => omega

theorem gaps : ∀ k < 6, ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ n < count k, valid k n = true →
    EdenLowWire.GapOK (read G) (read R) (read U) k n m :=
  fun k hk ↦ gap_at_level hk (gap_checks k hk)

end LatticeNums

#print axioms LatticeNums.gap_checks
#print axioms LatticeNums.gaps
