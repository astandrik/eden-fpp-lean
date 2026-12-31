import Q7TriLink
import Q7TriSheet0601
import Q7RawFit0601
import Q7SStampA06010
import Q7TriSeal06010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06010 : Claim Tilt.profit Tilt.tilt 6 0 1 false :=
  pass (d:=6) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0601 Tilt.data_ok
    Face0601.readyL Face0601.readyR
    EdenSeven.R06010.complete EdenSeven.Reprice.Bill06010.checked

theorem done0601 : Claims Tilt.profit Tilt.tilt 6 0 1 :=
  one_claim full06010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0601
