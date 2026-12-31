import Q7TriLink
import Q7TriSheet1322
import Q7RawFit1322
import Q7SStampA13220
import Q7TriSeal13220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13220 : Claim Tilt.profit Tilt.tilt 13 2 2 false :=
  pass (d:=13) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1322 Tilt.data_ok
    Face1322.readyL Face1322.readyR
    EdenSeven.R13220.complete EdenSeven.Reprice.Bill13220.checked

theorem done1322 : Claims Tilt.profit Tilt.tilt 13 2 2 :=
  one_claim full13220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1322
