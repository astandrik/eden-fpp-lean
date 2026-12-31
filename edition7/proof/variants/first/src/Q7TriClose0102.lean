import Q7TriLink
import Q7TriSheet0102
import Q7RawFit0102
import Q7SStampA01020
import Q7TriSeal01020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01020 : Claim Tilt.profit Tilt.tilt 1 0 2 false :=
  pass (d:=1) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0102 Tilt.data_ok
    Face0102.readyL Face0102.readyR
    EdenSeven.R01020.complete EdenSeven.Reprice.Bill01020.checked

theorem done0102 : Claims Tilt.profit Tilt.tilt 1 0 2 :=
  one_claim full01020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0102
