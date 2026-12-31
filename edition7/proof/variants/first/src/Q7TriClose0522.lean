import Q7TriLink
import Q7TriSheet0522
import Q7RawFit0522
import Q7SStampA05220
import Q7TriSeal05220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05220 : Claim Tilt.profit Tilt.tilt 5 2 2 false :=
  pass (d:=5) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0522 Tilt.data_ok
    Face0522.readyL Face0522.readyR
    EdenSeven.R05220.complete EdenSeven.Reprice.Bill05220.checked

theorem done0522 : Claims Tilt.profit Tilt.tilt 5 2 2 :=
  one_claim full05220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0522
