import Q7TriLink
import Q7TriSheet0831
import Q7RawFit0831
import Q7SStampA08310
import Q7TriSeal08310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08310 : Claim Tilt.profit Tilt.tilt 8 3 1 false :=
  pass (d:=8) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0831 Tilt.data_ok
    Face0831.readyL Face0831.readyR
    EdenSeven.R08310.complete EdenSeven.Reprice.Bill08310.checked

theorem done0831 : Claims Tilt.profit Tilt.tilt 8 3 1 :=
  one_claim full08310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0831
