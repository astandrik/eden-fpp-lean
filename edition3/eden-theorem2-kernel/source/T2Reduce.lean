import T2Apply
import TiltLink

/-! Exact reduction to the checked graph. No asymptotic upper bound or
separate independence premise appears in the hypotheses. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

open EdenT2

theorem cost_of_check (q : EdenMoment.Table)
    (check : EdenMoment.Complete q 0 6567) : TiltVerified :=
  ⟨EdenMoment.sites, EdenMoment.potential q, EdenMoment.rows_of_complete check,
    EdenMoment.range_of_complete check, EdenMoment.leader, EdenMoment.flat⟩

theorem close (q : EdenMoment.Table) (check : EdenMoment.Complete q 0 6567) :
    Claim ∧ Tails ∧ Previous :=
  let v := cost_of_check q check
  ⟨of_prices v,discharge v,previous_of_prices v⟩

#check EdenFiniteDistance.close
#print axioms EdenFiniteDistance.cost_of_check
#print axioms EdenFiniteDistance.close

end EdenFiniteDistance
end

