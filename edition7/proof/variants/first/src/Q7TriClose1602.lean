import Q7TriLink
import Q7TriSheet1602
import Q7RawFit1602
import Q7SStampA16020
import Q7TriSeal16020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16020 : Claim Tilt.profit Tilt.tilt 16 0 2 false :=
  pass (d:=16) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1602 Tilt.data_ok
    Face1602.readyL Face1602.readyR
    EdenSeven.R16020.complete EdenSeven.Reprice.Bill16020.checked

theorem done1602 : Claims Tilt.profit Tilt.tilt 16 0 2 :=
  one_claim full16020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1602
