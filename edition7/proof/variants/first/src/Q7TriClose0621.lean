import Q7TriLink
import Q7TriSheet0621
import Q7RawFit0621
import Q7SStampA06210
import Q7TriSeal06210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06210 : Claim Tilt.profit Tilt.tilt 6 2 1 false :=
  pass (d:=6) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0621 Tilt.data_ok
    Face0621.readyL Face0621.readyR
    EdenSeven.R06210.complete EdenSeven.Reprice.Bill06210.checked

theorem done0621 : Claims Tilt.profit Tilt.tilt 6 2 1 :=
  one_claim full06210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0621
