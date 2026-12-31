import Q7TriLink
import Q7TriSheet0701
import Q7RawFit0701
import Q7SStampA07010
import Q7TriSeal07010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07010 : Claim Tilt.profit Tilt.tilt 7 0 1 false :=
  pass (d:=7) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0701 Tilt.data_ok
    Face0701.readyL Face0701.readyR
    EdenSeven.R07010.complete EdenSeven.Reprice.Bill07010.checked

theorem done0701 : Claims Tilt.profit Tilt.tilt 7 0 1 :=
  one_claim full07010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0701
