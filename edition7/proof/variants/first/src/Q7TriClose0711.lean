import Q7TriLink
import Q7TriSheet0711
import Q7RawFit0711
import Q7SStampA07110
import Q7TriSeal07110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07110 : Claim Tilt.profit Tilt.tilt 7 1 1 false :=
  pass (d:=7) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0711 Tilt.data_ok
    Face0711.readyL Face0711.readyR
    EdenSeven.R07110.complete EdenSeven.Reprice.Bill07110.checked

theorem done0711 : Claims Tilt.profit Tilt.tilt 7 1 1 :=
  one_claim full07110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0711
