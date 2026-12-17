import CloseSmall01
import BandCertified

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
  r4 : ∀ i < 411, Band.Row 4 i
  r5 : ∀ i < 414, Band.Row 5 i
  r6 : ∀ i < 417, Band.Row 6 i
  r7 : ∀ i < 420, Band.Row 7 i
  r8 : ∀ i < 423, Band.Row 8 i
  r9 : ∀ i < 426, Band.Row 9 i
  r10 : ∀ i < 429, Band.Row 10 i
  r11 : ∀ i < 432, Band.Row 11 i
  r12 : ∀ i < 435, Band.Row 12 i
  r13 : ∀ i < 438, Band.Row 13 i
  r14 : ∀ i < 441, Band.Row 14 i
  r15 : ∀ i < 444, Band.Row 15 i
  r16 : ∀ i < 447, Band.Row 16 i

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
  · exact Band.passed 4 (by decide) (by decide) t.r4 b.together
  · exact Band.passed 5 (by decide) (by decide) t.r5 b.together
  · exact Band.passed 6 (by decide) (by decide) t.r6 b.together
  · exact Band.passed 7 (by decide) (by decide) t.r7 b.together
  · exact Band.passed 8 (by decide) (by decide) t.r8 b.together
  · exact Band.passed 9 (by decide) (by decide) t.r9 b.together
  · exact Band.passed 10 (by decide) (by decide) t.r10 b.together
  · exact Band.passed 11 (by decide) (by decide) t.r11 b.together
  · exact Band.passed 12 (by decide) (by decide) t.r12 b.together
  · exact Band.passed 13 (by decide) (by decide) t.r13 b.together
  · exact Band.passed 14 (by decide) (by decide) t.r14 b.together
  · exact Band.passed 15 (by decide) (by decide) t.r15 b.together
  · exact Band.passed 16 (by decide) (by decide) t.r16 b.together

end EdenForty.Packed
#check EdenForty.Packed.joined01
#print axioms EdenForty.Packed.joined01
