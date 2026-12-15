import WalkHarris
import ReviewTwo

/-! At one million steps all events refer to a single realization of the weights. -/
open MeasureTheory
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem second : Intervals := intervals_iff.mpr EdenReviewTwo.second

theorem five : Tails := tails_iff.mpr EdenReviewTwo.five

theorem joint :
    995073164971466637122548/10^24 ≤ law.real {w |
      (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} := by
  rw [pair 1000000 (fun l t ↦ (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ t ∧ t ≤ 439165))]
  exact EdenFiniteDistance.joint

theorem stronger :
    995226630050/10^12 ≤ law.real {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} ∧
    995142610811/10^12 ≤ law.real {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} ∧
    995213141310/10^12 ≤ law.real {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} ∧
    999910001189/10^12 ≤ law.real {w | (384327 ≤ line 1000000 w ∧ line 1000000 w ≤ 436800) ∧
      (384327 ≤ point 1000000 w ∧ point 1000000 w ≤ 440165)} := by
  rw [pair 1000000 (fun l _ ↦ 384326 ≤ l ∧ l ≤ 435712),
    pair 1000000 (fun _ t ↦ 384326 ≤ t ∧ t ≤ 439102),
    pair 1000000 (fun l t ↦ (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ t ∧ t ≤ 439165)),
    pair 1000000 (fun l t ↦ (384327 ≤ l ∧ l ≤ 436800) ∧ (384327 ≤ t ∧ t ≤ 440165))]
  exact EdenFiniteDistance.stronger

/-- The graph calculation starts directly from the five checked tails. -/
theorem via_five :
    995073164971466637122548/10^24 ≤ law.real {w |
      (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} :=
  exact_from_tails five

end EdenWalk

#check EdenWalk.second
#check EdenWalk.five
#check EdenWalk.joint
#check EdenWalk.stronger
#print axioms EdenWalk.second
#print axioms EdenWalk.five
#print axioms EdenWalk.joint
#print axioms EdenWalk.stronger
#print axioms EdenWalk.via_five
