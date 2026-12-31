import Q7TriLink
import Q7TriSheet0400
import Q7RawFit0400
import Q7SStampA04000
import Q7TriSeal04000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04000 : Claim Tilt.profit Tilt.tilt 4 0 0 false :=
  pass (d:=4) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0400 Tilt.data_ok
    Face0400.readyL Face0400.readyR
    EdenSeven.R04000.complete EdenSeven.Reprice.Bill04000.checked

theorem done0400 : Claims Tilt.profit Tilt.tilt 4 0 0 :=
  one_claim full04000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0400
