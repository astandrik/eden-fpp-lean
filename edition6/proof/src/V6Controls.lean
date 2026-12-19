import S6Forestk00120
import S6Forestk00121
import S6Raw0012

/-! The right profile at z = -38, t = 0 is required in the first
donor rectangle and excluded from the second. A zero selection at this
location cannot pay column 177. The first-line example tests the extra
group at a negative ordinate. None of these checks is used as a premise. -/
namespace EdenSix.Spot
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 30000000

def bit : Nat := 160*(23+16) + 159
def row : Atlas := c0012.getD 177 (fun _ ↦ 0)
theorem donors :
    Rk00120.flagR.testBit bit = true ∧ Rk00121.flagR.testBit bit = false ∧
    Rk00120.flagL.testBit bit = false ∧ Rk00121.flagL.testBit bit = true := by
  decide +kernel
theorem required :
    plainPass Rk00120.forest book 0 (1 <<< bit) 177 row = true ∧
    lit book (1 <<< bit) 0 row = false := by decide +kernel
theorem negative_interval :
    240*4167 < 1000000+240 ∧ 1000000+240 ≤ 240*4168 ∧
    ((240:Int)*(-4168)+239).natAbs < 1000000+240 := by decide +kernel
theorem paid_literals :
    feeCap = 1024 ∧ 2^60 = unit ∧ nLanes = 48048 := by decide +kernel

end EdenSix.Spot
#print axioms EdenSix.Spot.donors
#print axioms EdenSix.Spot.required
#print axioms EdenSix.Spot.negative_interval
#print axioms EdenSix.Spot.paid_literals
