import Q7TriLink
import Q7TriSheet1301
import Q7RawFit1301
import Q7SStampA13010
import Q7TriSeal13010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13010 : Claim Tilt.profit Tilt.tilt 13 0 1 false :=
  pass (d:=13) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1301 Tilt.data_ok
    Face1301.readyL Face1301.readyR
    EdenSeven.R13010.complete EdenSeven.Reprice.Bill13010.checked

theorem done1301 : Claims Tilt.profit Tilt.tilt 13 0 1 :=
  one_claim full13010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1301
