import Q7TriLink
import Q7TriSheet0401
import Q7RawFit0401
import Q7SStampA04010
import Q7TriSeal04010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04010 : Claim Tilt.profit Tilt.tilt 4 0 1 false :=
  pass (d:=4) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0401 Tilt.data_ok
    Face0401.readyL Face0401.readyR
    EdenSeven.R04010.complete EdenSeven.Reprice.Bill04010.checked

theorem done0401 : Claims Tilt.profit Tilt.tilt 4 0 1 :=
  one_claim full04010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0401
