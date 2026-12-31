import Q7TriLink
import Q7TriSheet1400
import Q7RawFit1400
import Q7SStampA14000
import Q7TriSeal14000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14000 : Claim Tilt.profit Tilt.tilt 14 0 0 false :=
  pass (d:=14) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1400 Tilt.data_ok
    Face1400.readyL Face1400.readyR
    EdenSeven.R14000.complete EdenSeven.Reprice.Bill14000.checked

theorem done1400 : Claims Tilt.profit Tilt.tilt 14 0 0 :=
  one_claim full14000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1400
