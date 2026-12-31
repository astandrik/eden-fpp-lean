import Q7TriLink
import Q7TriSheet0533
import Q7RawFit0533
import Q7SStampA05330
import Q7TriSeal05330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05330 : Claim Tilt.profit Tilt.tilt 5 3 3 false :=
  pass (d:=5) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0533 Tilt.data_ok
    Face0533.readyL Face0533.readyR
    EdenSeven.R05330.complete EdenSeven.Reprice.Bill05330.checked

theorem done0533 : Claims Tilt.profit Tilt.tilt 5 3 3 :=
  one_claim full05330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0533
