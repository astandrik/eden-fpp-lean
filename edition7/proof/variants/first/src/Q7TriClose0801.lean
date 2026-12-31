import Q7TriLink
import Q7TriSheet0801
import Q7RawFit0801
import Q7SStampA08010
import Q7TriSeal08010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08010 : Claim Tilt.profit Tilt.tilt 8 0 1 false :=
  pass (d:=8) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0801 Tilt.data_ok
    Face0801.readyL Face0801.readyR
    EdenSeven.R08010.complete EdenSeven.Reprice.Bill08010.checked

theorem done0801 : Claims Tilt.profit Tilt.tilt 8 0 1 :=
  one_claim full08010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0801
