import Q7Scalar
import Q7Initial
import Q7Phys
import Q7Wallet
import Q7GainRound

/-! Final exact substitution before instantiating the total contact bound. -/
noncomputable section
namespace EdenQuad.Final
open Paid
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 18000

def actualFee := (1+(1:ℝ)/10000)*GridFee.fee

theorem budget :
    4*v01 + Wallet.quote (1000000000000000000+2) GridFee.eps actualFee ≤ 4*speed := by
  norm_num [actualFee,Wallet.quote,v01_eq,GridFee.eps,GridFee.fee,speed]

theorem reduction
    (cost : ∀ f, Admissible (500000000000000000+1) f →
      Total G join01 edge01 (500000000000000000+1) f ≤
        Wallet.quote (1000000000000000000+2) GridFee.eps actualFee) :
    (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu := by
  apply lower
  intro L h
  exact Phys.crossing h (by norm_num [speed]) growth floor_support glue
    (accounting glue) Start.outside Start.initial cost budget

end EdenQuad.Final
#check EdenQuad.Final.reduction
#print axioms EdenQuad.Final.budget
#print axioms EdenQuad.Final.reduction
