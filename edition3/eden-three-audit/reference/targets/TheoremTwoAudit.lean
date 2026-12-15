import TheoremTwo
import T2Literal
import T2Minimum

/-! No import of a computational postulate. Check the two literal characterizations
and the exact outputs on uncorrected real edge configurations. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

example : Claim := theorem2
example : Tails := tails
example : Previous := EdenFiniteDistance.previous

example : EdenT2Literal.intervals := EdenT2Literal.same_intervals.mpr theorem2
example : EdenT2Literal.five := EdenT2Literal.same_five.mpr tails

example :
    let ξ := Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
    let line := fun w ↦ ⨅ j : ℤ, passageTime w (0 : Vertex) (1000000,j)
    let pt := fun w ↦ passageTime w (0 : Vertex) (1000000,0)
    (3843339737/10000 ≤ (∫ w, pt w ∂ξ) ∧ (∫ w, pt w ∂ξ) ≤ 437508362247/10^6) ∧
    995040162892/10^12 ≤ ξ.real {w | 384326 ≤ line w ∧ line w ≤ 435712} ∧
    995022872069/10^12 ≤ ξ.real {w | 384326 ≤ pt w ∧ pt w ≤ 439102} ∧
    995073164971/10^12 ≤ ξ.real {w |
      (384326 ≤ line w ∧ line w ≤ 435810) ∧ (384326 ≤ pt w ∧ pt w ≤ 439165)} :=
  EdenFiniteDistance.theorem2

example :
    let ξ := Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
    let line := fun w ↦ ⨅ j : ℤ, passageTime w (0 : Vertex) (1000000,j)
    let pt := fun w ↦ passageTime w (0 : Vertex) (1000000,0)
    ξ.real {w | line w ≤ 384326} ≤ 17615828/10^12 ∧
    ξ.real {w | 435712 ≤ line w} ≤ 4942221280/10^12 ∧
    ξ.real {w | 439102 ≤ pt w} ≤ 4959512103/10^12 ∧
    ξ.real {w | 435810 ≤ line w} ≤ 1253343628/10^12 ∧
    ξ.real {w | 439165 ≤ pt w} ≤ 3660463391/10^12 :=
  EdenFiniteDistance.tails

#check EdenFiniteDistance.early
#check EdenT2.mean
#check EdenFiniteDistance.tails
#check EdenFiniteDistance.theorem2
#check EdenFiniteDistance.joint
#check EdenFiniteDistance.previous
#print axioms EdenFiniteDistance.early
#print axioms EdenT2.mean
#print axioms EdenFiniteDistance.checked
#print axioms EdenFiniteDistance.tails
#print axioms EdenFiniteDistance.theorem2
#print axioms EdenFiniteDistance.joint
#print axioms EdenFiniteDistance.previous
#print axioms EdenT2Literal.same_intervals
#print axioms EdenT2Literal.same_five

#print axioms EdenT2Review.original_environment
#print axioms EdenT2Review.minimum
#print axioms EdenFiniteDistance.events
#print axioms EdenFiniteDistance.point_integrable
#print axioms EdenFiniteDistance.line_integrable
