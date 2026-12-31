import Q7TriLink
import Q7TriSheet0402
import Q7RawFit0402
import Q7SStampA04020
import Q7TriSeal04020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04020 : Claim Tilt.profit Tilt.tilt 4 0 2 false :=
  pass (d:=4) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0402 Tilt.data_ok
    Face0402.readyL Face0402.readyR
    EdenSeven.R04020.complete EdenSeven.Reprice.Bill04020.checked

theorem done0402 : Claims Tilt.profit Tilt.tilt 4 0 2 :=
  one_claim full04020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0402
