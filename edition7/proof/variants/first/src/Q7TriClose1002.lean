import Q7TriLink
import Q7TriSheet1002
import Q7RawFit1002
import Q7SStampA10020
import Q7TriSeal10020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10020 : Claim Tilt.profit Tilt.tilt 10 0 2 false :=
  pass (d:=10) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1002 Tilt.data_ok
    Face1002.readyL Face1002.readyR
    EdenSeven.R10020.complete EdenSeven.Reprice.Bill10020.checked

theorem done1002 : Claims Tilt.profit Tilt.tilt 10 0 2 :=
  one_claim full10020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1002
