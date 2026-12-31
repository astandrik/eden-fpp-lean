import Q7TriLink
import Q7TriSheet1302
import Q7RawFit1302
import Q7SStampA13020
import Q7TriSeal13020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13020 : Claim Tilt.profit Tilt.tilt 13 0 2 false :=
  pass (d:=13) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1302 Tilt.data_ok
    Face1302.readyL Face1302.readyR
    EdenSeven.R13020.complete EdenSeven.Reprice.Bill13020.checked

theorem done1302 : Claims Tilt.profit Tilt.tilt 13 0 2 :=
  one_claim full13020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1302
