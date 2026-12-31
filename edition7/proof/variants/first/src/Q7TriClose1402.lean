import Q7TriLink
import Q7TriSheet1402
import Q7RawFit1402
import Q7SStampA14020
import Q7TriSeal14020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14020 : Claim Tilt.profit Tilt.tilt 14 0 2 false :=
  pass (d:=14) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1402 Tilt.data_ok
    Face1402.readyL Face1402.readyR
    EdenSeven.R14020.complete EdenSeven.Reprice.Bill14020.checked

theorem done1402 : Claims Tilt.profit Tilt.tilt 14 0 2 :=
  one_claim full14020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1402
