import Q7TriLink
import Q7TriSheet1300
import Q7RawFit1300
import Q7SStampA13000
import Q7TriSeal13000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13000 : Claim Tilt.profit Tilt.tilt 13 0 0 false :=
  pass (d:=13) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1300 Tilt.data_ok
    Face1300.readyL Face1300.readyR
    EdenSeven.R13000.complete EdenSeven.Reprice.Bill13000.checked

theorem done1300 : Claims Tilt.profit Tilt.tilt 13 0 0 :=
  one_claim full13000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1300
