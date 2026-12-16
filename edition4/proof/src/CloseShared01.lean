import CertifiedRows01
import SpreadCertified01
import PriceAlignment4
import PriceAlignment16

/-! One shared interval computation is charged to each of the thirteen
aligned matrices individually. Alignment still has to be proved for each. -/
namespace EdenForty.Packed
open EdenPrice EdenPrice.Lanes
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 2000000

theorem close_shared01 (d : ℕ) (hd : d ≤ 16) (p : List Triple)
    (h : ∀ i < 3*(133+d), rowClaim01 d p i)
    (fit : InSpread01 d 16 (represented01 p) center16 delta16)
    (ok : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true) : Passed01 d :=
  passed_of_claims01 hd h (certified_of_spread_numbers d hd (represented01 p) fit ok)

theorem close_shared_4
    (h : ∀ i < 411, rowClaim01 4 matrixRows4 i)
    (ok : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true) : Passed01 4 :=
  close_shared01 4 (by decide) matrixRows4 h inSpread4 ok

theorem close_shared_16
    (h : ∀ i < 447, rowClaim01 16 matrixRows16 i)
    (ok : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true) : Passed01 16 :=
  close_shared01 16 (by decide) matrixRows16 h inSpread16 ok

end EdenForty.Packed
#check EdenForty.Packed.close_shared_4
#print axioms EdenForty.Packed.close_shared01
#print axioms EdenForty.Packed.close_shared_4
#print axioms EdenForty.Packed.close_shared_16
