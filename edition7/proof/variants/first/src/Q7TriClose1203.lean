import Q7TriLink
import Q7TriSheet1203
import Q7RawFit1203
import Q7SStampA12030
import Q7TriSeal12030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12030 : Claim Tilt.profit Tilt.tilt 12 0 3 false :=
  pass (d:=12) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1203 Tilt.data_ok
    Face1203.readyL Face1203.readyR
    EdenSeven.R12030.complete EdenSeven.Reprice.Bill12030.checked

theorem done1203 : Claims Tilt.profit Tilt.tilt 12 0 3 :=
  one_claim full12030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1203
