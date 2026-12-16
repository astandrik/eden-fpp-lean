import CertifiedRows01
import PriceSingles01
import PriceData0
import PriceData1
import PriceData2
import PriceData3

/-! The four unpooled planes. A single list of row triples supplies both checks. -/
namespace EdenForty.Packed
open EdenPrice EdenPrice.Lanes
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 2000000

theorem close_single01 (d : ℕ) (hd : d ≤ 3) (p : List Triple)
    (count : p.length = 3*(133+d)) (valid : rowsOK p = true)
    (h : ∀ i < 3*(133+d), rowClaim01 d p i)
    (ok : sliceCheck d p (smallPlanAt d) = true) : Passed01 d :=
  passed_of_claims01 (by omega) h (certified_of_small_numbers d hd p count valid ok)

theorem close_single_0
    (h : ∀ i < 399, rowClaim01 0 matrixRows0 i)
    (ok : sliceCheck 0 matrixRows0 plan0 = true) : Passed01 0 :=
  close_single01 0 (by decide) matrixRows0 matrix0_rows matrix0_well h ok

theorem close_single_1
    (h : ∀ i < 402, rowClaim01 1 matrixRows1 i)
    (ok : sliceCheck 1 matrixRows1 plan1 = true) : Passed01 1 :=
  close_single01 1 (by decide) matrixRows1 matrix1_rows matrix1_well h ok

theorem close_single_2
    (h : ∀ i < 405, rowClaim01 2 matrixRows2 i)
    (ok : sliceCheck 2 matrixRows2 plan2 = true) : Passed01 2 :=
  close_single01 2 (by decide) matrixRows2 matrix2_rows matrix2_well h ok

theorem close_single_3
    (h : ∀ i < 408, rowClaim01 3 matrixRows3 i)
    (ok : sliceCheck 3 matrixRows3 plan3 = true) : Passed01 3 :=
  close_single01 3 (by decide) matrixRows3 matrix3_rows matrix3_well h ok

end EdenForty.Packed
#check EdenForty.Packed.close_single_3
#print axioms EdenForty.Packed.close_single01
#print axioms EdenForty.Packed.close_single_0
#print axioms EdenForty.Packed.close_single_1
#print axioms EdenForty.Packed.close_single_2
#print axioms EdenForty.Packed.close_single_3
