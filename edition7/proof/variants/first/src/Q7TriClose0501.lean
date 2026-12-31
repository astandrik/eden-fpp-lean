import Q7TriLink
import Q7TriSheet0501
import Q7RawFit0501
import Q7SStampA05010
import Q7TriSeal05010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05010 : Claim Tilt.profit Tilt.tilt 5 0 1 false :=
  pass (d:=5) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0501 Tilt.data_ok
    Face0501.readyL Face0501.readyR
    EdenSeven.R05010.complete EdenSeven.Reprice.Bill05010.checked

theorem done0501 : Claims Tilt.profit Tilt.tilt 5 0 1 :=
  one_claim full05010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0501
