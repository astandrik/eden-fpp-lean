import Stencil2
import Charge
import BandOps

/-! Two leading digits are fixed in a band. -/
namespace EdenBands
open LatticeNums EdenBaseFast Wide

def activeBand (k a : Nat) : Nat :=
  if headDigit k a 0 = 0 ∨ headDigit k a 1 = 0 then splat (size k) (2^80 - 1)
  else EdenStencil.zeros (cut k+1) (4+k) (4+k)

noncomputable def rise (k a j : Nat) : Nat :=
  if j ≤ 1 ∧ headDigit k a j ≠ 0 then 0
  else EdenStencil.liftBand2 k j (H k) (a / (cut k+1)) (a % (cut k+1))

noncomputable def pass (k a : Nat) : Bool :=
  let n := size k
  let l := left k a (G k) (F k) (P k) (rise k a) &&& activeBand k a
  let r := right k a (G k) (C k) (U k)
  leAll n l r

end EdenBands
