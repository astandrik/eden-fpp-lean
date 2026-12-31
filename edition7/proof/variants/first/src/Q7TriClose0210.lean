import Q7TriLink
import Q7TriSheet0210
import Q7RawFit0210
import Q7SStampA02100
import Q7TriSeal02100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02100 : Claim Tilt.profit Tilt.tilt 2 1 0 false :=
  pass (d:=2) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0210 Tilt.data_ok
    Face0210.readyL Face0210.readyR
    EdenSeven.R02100.complete EdenSeven.Reprice.Bill02100.checked

theorem done0210 : Claims Tilt.profit Tilt.tilt 2 1 0 :=
  one_claim full02100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0210
