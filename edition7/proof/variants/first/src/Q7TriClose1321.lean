import Q7TriLink
import Q7TriSheet1321
import Q7RawFit1321
import Q7SStampA13210
import Q7TriSeal13210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13210 : Claim Tilt.profit Tilt.tilt 13 2 1 false :=
  pass (d:=13) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1321 Tilt.data_ok
    Face1321.readyL Face1321.readyR
    EdenSeven.R13210.complete EdenSeven.Reprice.Bill13210.checked

theorem done1321 : Claims Tilt.profit Tilt.tilt 13 2 1 :=
  one_claim full13210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1321
