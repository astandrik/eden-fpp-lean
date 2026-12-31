import Q7TriLink
import Q7TriSheet0902
import Q7RawFit0902
import Q7SStampA09020
import Q7TriSeal09020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09020 : Claim Tilt.profit Tilt.tilt 9 0 2 false :=
  pass (d:=9) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0902 Tilt.data_ok
    Face0902.readyL Face0902.readyR
    EdenSeven.R09020.complete EdenSeven.Reprice.Bill09020.checked

theorem done0902 : Claims Tilt.profit Tilt.tilt 9 0 2 :=
  one_claim full09020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0902
