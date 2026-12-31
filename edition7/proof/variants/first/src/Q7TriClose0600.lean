import Q7TriLink
import Q7TriSheet0600
import Q7RawFit0600
import Q7SStampA06000
import Q7TriSeal06000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06000 : Claim Tilt.profit Tilt.tilt 6 0 0 false :=
  pass (d:=6) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0600 Tilt.data_ok
    Face0600.readyL Face0600.readyR
    EdenSeven.R06000.complete EdenSeven.Reprice.Bill06000.checked

theorem done0600 : Claims Tilt.profit Tilt.tilt 6 0 0 :=
  one_claim full06000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0600
