import Q7TriLink
import Q7TriSheet1430
import Q7RawFit1430
import Q7SStampA14300
import Q7TriSeal14300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14300 : Claim Tilt.profit Tilt.tilt 14 3 0 false :=
  pass (d:=14) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1430 Tilt.data_ok
    Face1430.readyL Face1430.readyR
    EdenSeven.R14300.complete EdenSeven.Reprice.Bill14300.checked

theorem done1430 : Claims Tilt.profit Tilt.tilt 14 3 0 :=
  one_claim full14300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1430
