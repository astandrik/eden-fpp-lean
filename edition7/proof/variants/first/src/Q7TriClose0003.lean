import Q7TriLink
import Q7TriSheet0003
import Q7RawFit0003
import Q7SStampA00030
import Q7TriSeal00030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00030 : Claim Tilt.profit Tilt.tilt 0 0 3 false :=
  pass (d:=0) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0003 Tilt.data_ok
    Face0003.readyL Face0003.readyR
    EdenSeven.R00030.complete EdenSeven.Reprice.Bill00030.checked

theorem done0003 : Claims Tilt.profit Tilt.tilt 0 0 3 :=
  one_claim full00030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0003
