import Q7TriLink
import Q7TriSheet0802
import Q7RawFit0802
import Q7SStampA08020
import Q7TriSeal08020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08020 : Claim Tilt.profit Tilt.tilt 8 0 2 false :=
  pass (d:=8) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0802 Tilt.data_ok
    Face0802.readyL Face0802.readyR
    EdenSeven.R08020.complete EdenSeven.Reprice.Bill08020.checked

theorem done0802 : Claims Tilt.profit Tilt.tilt 8 0 2 :=
  one_claim full08020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0802
