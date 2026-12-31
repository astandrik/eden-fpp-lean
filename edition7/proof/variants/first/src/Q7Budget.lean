import Q7LocalBound
import Q7LagFinal
import Q7SepAll

/-! The total contact budget applies to any nonempty extended strip with
admissible support. The numerical crossing substitution remains separate. -/
noncomputable section
namespace EdenQuad.Concrete
open Paid
set_option autoImplicit false

theorem paid (T : ℕ) (ht : 0 < T) (f : Field) (ok : Admissible T f) :
    Total G join01 edge01 T f ≤ Wallet.quote (2*T) GridFee.eps Final.actualFee :=
  budget_of GridFee.covered Propagate.paid T ht f ok

end EdenQuad.Concrete
#check EdenQuad.Concrete.paid
#print axioms EdenQuad.Concrete.paid
