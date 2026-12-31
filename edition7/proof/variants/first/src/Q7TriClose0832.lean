import Q7TriLink
import Q7TriSheet0832
import Q7RawFit0832
import Q7SStampA08320
import Q7TriSeal08320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08320 : Claim Tilt.profit Tilt.tilt 8 3 2 false :=
  pass (d:=8) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0832 Tilt.data_ok
    Face0832.readyL Face0832.readyR
    EdenSeven.R08320.complete EdenSeven.Reprice.Bill08320.checked

theorem done0832 : Claims Tilt.profit Tilt.tilt 8 3 2 :=
  one_claim full08320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0832
