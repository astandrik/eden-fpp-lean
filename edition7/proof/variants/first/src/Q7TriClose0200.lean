import Q7TriLink
import Q7TriSheet0200
import Q7RawFit0200
import Q7SStampA02000
import Q7TriSeal02000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02000 : Claim Tilt.profit Tilt.tilt 2 0 0 false :=
  pass (d:=2) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0200 Tilt.data_ok
    Face0200.readyL Face0200.readyR
    EdenSeven.R02000.complete EdenSeven.Reprice.Bill02000.checked

theorem done0200 : Claims Tilt.profit Tilt.tilt 2 0 0 :=
  one_claim full02000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0200
