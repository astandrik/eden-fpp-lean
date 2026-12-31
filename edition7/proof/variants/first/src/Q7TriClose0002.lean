import Q7TriLink
import Q7TriSheet0002
import Q7RawFit0002
import Q7SStampA00020
import Q7TriSeal00020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00020 : Claim Tilt.profit Tilt.tilt 0 0 2 false :=
  pass (d:=0) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0002 Tilt.data_ok
    Face0002.readyL Face0002.readyR
    EdenSeven.R00020.complete EdenSeven.Reprice.Bill00020.checked

theorem done0002 : Claims Tilt.profit Tilt.tilt 0 0 2 :=
  one_claim full00020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0002
