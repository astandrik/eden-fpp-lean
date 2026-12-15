import TheoremTwo
import ReserveResult

/-! Independent rounding margins for the exact events stated in Theorem 2. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem stronger :
    995226630050/10^12 ≤ P.real {w | 384326 ≤ L w ∧ L w ≤ 435712} ∧
    995142610811/10^12 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 439102} ∧
    995213141310/10^12 ≤ P.real {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧
        (384326 ≤ T w ∧ T w ≤ 439165)} ∧
    999910001189/10^12 ≤ P.real {w | (384327 ≤ L w ∧ L w ≤ 436800) ∧
        (384327 ≤ T w ∧ T w ≤ 440165)} :=
  stronger_of_prices checked

theorem comparison :
    999888430577/10^12 ≤ P.real {w |
        (384327 ≤ L w ∧ L w ≤ 436800) ∧ (384327 ≤ T w ∧ T w ≤ 440165)} :=
  comparison_of_prices checked

theorem earlier_level :
    995024402511/10^12 ≤ P.real {w |
        (384327 ≤ L w ∧ L w ≤ 436800) ∧ (384327 ≤ T w ∧ T w ≤ 440165)} :=
  le_trans (by norm_num) comparison

#check EdenFiniteDistance.stronger
#check EdenFiniteDistance.comparison
#print axioms EdenFiniteDistance.stronger
#print axioms EdenFiniteDistance.comparison
#print axioms EdenFiniteDistance.earlier_level

end EdenFiniteDistance
end

