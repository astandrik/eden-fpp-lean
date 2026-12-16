import CloseSmall01
import CloseShared01
import PriceAlignment5
import PriceAlignment6
import PriceAlignment7
import PriceAlignment8
import PriceAlignment9
import PriceAlignment10
import PriceAlignment11
import PriceAlignment12
import PriceAlignment13
import PriceAlignment14
import PriceAlignment15

/-! Final finite interface. Every witness refers to the same concrete
matrix on the representation and pricing sides. -/
namespace EdenForty.Packed
open EdenPrice EdenPrice.Lanes
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 60000

structure ExactTables01 : Prop where
  r0 : ∀ i < 399, rowClaim01 0 matrixRows0 i
  r1 : ∀ i < 402, rowClaim01 1 matrixRows1 i
  r2 : ∀ i < 405, rowClaim01 2 matrixRows2 i
  r3 : ∀ i < 408, rowClaim01 3 matrixRows3 i
  r4 : ∀ i < 411, rowClaim01 4 matrixRows4 i
  r5 : ∀ i < 414, rowClaim01 5 matrixRows5 i
  r6 : ∀ i < 417, rowClaim01 6 matrixRows6 i
  r7 : ∀ i < 420, rowClaim01 7 matrixRows7 i
  r8 : ∀ i < 423, rowClaim01 8 matrixRows8 i
  r9 : ∀ i < 426, rowClaim01 9 matrixRows9 i
  r10 : ∀ i < 429, rowClaim01 10 matrixRows10 i
  r11 : ∀ i < 432, rowClaim01 11 matrixRows11 i
  r12 : ∀ i < 435, rowClaim01 12 matrixRows12 i
  r13 : ∀ i < 438, rowClaim01 13 matrixRows13 i
  r14 : ∀ i < 441, rowClaim01 14 matrixRows14 i
  r15 : ∀ i < 444, rowClaim01 15 matrixRows15 i
  r16 : ∀ i < 447, rowClaim01 16 matrixRows16 i

structure PricedTables01 : Prop where
  p0 : sliceCheck 0 matrixRows0 plan0 = true
  p1 : sliceCheck 1 matrixRows1 plan1 = true
  p2 : sliceCheck 2 matrixRows2 plan2 = true
  p3 : sliceCheck 3 matrixRows3 plan3 = true
  together : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true

theorem joined01 (t : ExactTables01) (b : PricedTables01) :
    ∀ d : Fin 17, Passed01 d.val := by
  intro d
  fin_cases d
  · exact close_single_0 t.r0 b.p0
  · exact close_single_1 t.r1 b.p1
  · exact close_single_2 t.r2 b.p2
  · exact close_single_3 t.r3 b.p3
  · exact close_shared_4 t.r4 b.together
  · exact close_shared01 5 (by decide) matrixRows5 t.r5 inSpread5 b.together
  · exact close_shared01 6 (by decide) matrixRows6 t.r6 inSpread6 b.together
  · exact close_shared01 7 (by decide) matrixRows7 t.r7 inSpread7 b.together
  · exact close_shared01 8 (by decide) matrixRows8 t.r8 inSpread8 b.together
  · exact close_shared01 9 (by decide) matrixRows9 t.r9 inSpread9 b.together
  · exact close_shared01 10 (by decide) matrixRows10 t.r10 inSpread10 b.together
  · exact close_shared01 11 (by decide) matrixRows11 t.r11 inSpread11 b.together
  · exact close_shared01 12 (by decide) matrixRows12 t.r12 inSpread12 b.together
  · exact close_shared01 13 (by decide) matrixRows13 t.r13 inSpread13 b.together
  · exact close_shared01 14 (by decide) matrixRows14 t.r14 inSpread14 b.together
  · exact close_shared01 15 (by decide) matrixRows15 t.r15 inSpread15 b.together
  · exact close_shared_16 t.r16 b.together

end EdenForty.Packed
#check EdenForty.Packed.joined01
#print axioms EdenForty.Packed.joined01
