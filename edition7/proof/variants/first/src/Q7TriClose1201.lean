import Q7TriLink
import Q7TriSheet1201
import Q7RawFit1201
import Q7SStampA12010
import Q7TriSeal12010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12010 : Claim Tilt.profit Tilt.tilt 12 0 1 false :=
  pass (d:=12) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1201 Tilt.data_ok
    Face1201.readyL Face1201.readyR
    EdenSeven.R12010.complete EdenSeven.Reprice.Bill12010.checked

theorem done1201 : Claims Tilt.profit Tilt.tilt 12 0 1 :=
  one_claim full12010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1201
