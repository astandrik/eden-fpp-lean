import T2Reduce
import TiltFinal

/-! Theorem 2 at n = 1,000,000 with no hypotheses. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem checked : EdenT2.TiltVerified :=
  cost_of_check EdenMoment.prices EdenMoment.all_checked

theorem tails :
    P.real {w | L w ≤ 384326} ≤ 17615828/10^12 ∧
    P.real {w | 435712 ≤ L w} ≤ 4942221280/10^12 ∧
    P.real {w | 439102 ≤ T w} ≤ 4959512103/10^12 ∧
    P.real {w | 435810 ≤ L w} ≤ 1253343628/10^12 ∧
    P.real {w | 439165 ≤ T w} ≤ 3660463391/10^12 :=
  discharge checked

theorem theorem2 :
    (3843339737/10000 ≤ (∫ w, T w ∂P) ∧ (∫ w, T w ∂P) ≤ 437508362247/10^6) ∧
    995040162892/10^12 ≤ P.real {w | 384326 ≤ L w ∧ L w ≤ 435712} ∧
    995022872069/10^12 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 439102} ∧
    995073164971/10^12 ≤ P.real {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧
      (384326 ≤ T w ∧ T w ≤ 439165)} :=
  of_prices checked

theorem joint :
    995073164971466637122548/10^24 ≤ P.real
      {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧ (384326 ≤ T w ∧ T w ≤ 439165)} :=
  exact_of_prices checked

theorem previous :
    999899983576/10^12 ≤ P.real
      {w | (384327 ≤ L w ∧ L w ≤ 436800) ∧ (384327 ≤ T w ∧ T w ≤ 440165)} :=
  previous_of_prices checked

end EdenFiniteDistance
end

#check EdenFiniteDistance.theorem2
#check EdenFiniteDistance.tails
#print axioms EdenFiniteDistance.checked
#print axioms EdenFiniteDistance.theorem2
#print axioms EdenFiniteDistance.tails
#print axioms EdenFiniteDistance.joint
#print axioms EdenFiniteDistance.previous
