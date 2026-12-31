import Q7TriLink
import Q7TriSheet0421
import Q7RawFit0421
import Q7SStampA04210
import Q7TriSeal04210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04210 : Claim Tilt.profit Tilt.tilt 4 2 1 false :=
  pass (d:=4) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0421 Tilt.data_ok
    Face0421.readyL Face0421.readyR
    EdenSeven.R04210.complete EdenSeven.Reprice.Bill04210.checked

theorem done0421 : Claims Tilt.profit Tilt.tilt 4 2 1 :=
  one_claim full04210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0421
