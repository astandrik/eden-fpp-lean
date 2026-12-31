import Q7TriLink
import Q7TriSheet0201
import Q7RawFit0201
import Q7SStampA02010
import Q7TriSeal02010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02010 : Claim Tilt.profit Tilt.tilt 2 0 1 false :=
  pass (d:=2) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0201 Tilt.data_ok
    Face0201.readyL Face0201.readyR
    EdenSeven.R02010.complete EdenSeven.Reprice.Bill02010.checked

theorem done0201 : Claims Tilt.profit Tilt.tilt 2 0 1 :=
  one_claim full02010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0201
