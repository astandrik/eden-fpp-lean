import FastLine01
import CacheSecond03
import CheckRow01
import PriceData3

/-! Control for mask193 with the same threshold, two masks and denominator. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 80000000
set_option maxRecDepth 60000

def directSelected193 : EdenPrice.Triple := EdenPrice.matrixRows3[193]?.getD ⟨0,0,0⟩
def direct193 : ℤ := diffZ01 (-3-61) 193 (fastLine 3 secondTable03)

theorem directMask193 : accepted01 directSelected193 direct193 = true := by
  decide +kernel

theorem directChecked193 (j : ℕ) (hj : j < 399) :
    2 * |2^61 * matrixZ01 3 193 j - scaleZ01 * rowCell01 directSelected193 j| ≤ scaleZ01 :=
  accepted01_sound 3 193 directSelected193 direct193
    (by decide) (by decide) (fastTarget_correct 3 secondTable03 secondTable03_eq 193)
    directMask193 j hj

end EdenForty.Packed
#check EdenForty.Packed.directChecked193
#print axioms EdenForty.Packed.directMask193
#print axioms EdenForty.Packed.directChecked193
