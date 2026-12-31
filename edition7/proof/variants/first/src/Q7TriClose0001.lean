import Q7TriLink
import Q7TriSheet0001
import Q7RawFit0001
import Q7SStampA00010
import Q7TriSeal00010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00010 : Claim Tilt.profit Tilt.tilt 0 0 1 false :=
  pass (d:=0) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0001 Tilt.data_ok
    Face0001.readyL Face0001.readyR
    EdenSeven.R00010.complete EdenSeven.Reprice.Bill00010.checked

theorem done0001 : Claims Tilt.profit Tilt.tilt 0 0 1 :=
  one_claim full00010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0001
