import Q7TiltScalar
import Q7TiltBudget
import Q7Reduction
import Q7Initial
import Q7Phys
import Q7Wallet
import Q7GainRound

/-! Final exact substitution before instantiating the total contact bound. -/
noncomputable section
namespace EdenQuad.FinalTilt
open Paid
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 18000

theorem initial : price G (exterior ::
    (List.replicate (1167000000000000000+1) ground ++ [exterior])) ≤ 1430614153 := by
  rw [Start.start_equal]
  refine simple_start growth stencilLaw flat _ (by norm_num) ?_
  rw [variance_law]
  norm_num

theorem budget :
    4*v01 + Wallet.quote (1167000000000000000+2) GridFee.eps Tilt.rebated ≤ 4*speed := by
  norm_num [Tilt.rebated,Tilt.fee,Wallet.quote,v01_eq,GridFee.eps,speed]

theorem reduction
    (cost : ∀ f, Admissible (583500000000000000+1) f →
      Total G join01 edge01 (583500000000000000+1) f ≤
        Wallet.quote (1167000000000000000+2) GridFee.eps Tilt.rebated) :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu := by
  apply lower
  intro L h
  exact Phys.crossing h (by norm_num [speed]) growth floor_support glue
    (accounting glue) Start.outside initial cost budget


theorem conclusion (base : ∀ d m n : ℕ, Raw.central d m n → GridFee.Size d m n) (tri : Tri.Tests Tilt.profit Tilt.tilt)
    (lag : Wallet.Lag G Gain.charge Gain.corr) :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  reduction (Tilt.budget_of base tri lag _ (Nat.succ_pos _))

#check conclusion
#print axioms conclusion

end EdenQuad.FinalTilt
#check EdenQuad.FinalTilt.reduction
#print axioms EdenQuad.FinalTilt.initial
#print axioms EdenQuad.FinalTilt.budget
#print axioms EdenQuad.FinalTilt.reduction
