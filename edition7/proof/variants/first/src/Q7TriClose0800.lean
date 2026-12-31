import Q7TriLink
import Q7TriSheet0800
import Q7RawFit0800
import Q7SStampA08000
import Q7TriSeal08000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08000 : Claim Tilt.profit Tilt.tilt 8 0 0 false :=
  pass (d:=8) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0800 Tilt.data_ok
    Face0800.readyL Face0800.readyR
    EdenSeven.R08000.complete EdenSeven.Reprice.Bill08000.checked

theorem done0800 : Claims Tilt.profit Tilt.tilt 8 0 0 :=
  one_claim full08000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0800
