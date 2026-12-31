import Q7TriLink
import Q7TriSheet1202
import Q7RawFit1202
import Q7SStampA12020
import Q7TriSeal12020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12020 : Claim Tilt.profit Tilt.tilt 12 0 2 false :=
  pass (d:=12) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1202 Tilt.data_ok
    Face1202.readyL Face1202.readyR
    EdenSeven.R12020.complete EdenSeven.Reprice.Bill12020.checked

theorem done1202 : Claims Tilt.profit Tilt.tilt 12 0 2 :=
  one_claim full12020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1202
