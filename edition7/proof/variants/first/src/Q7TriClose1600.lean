import Q7TriLink
import Q7TriSheet1600
import Q7RawFit1600
import Q7SStampA16000
import Q7TriSeal16000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16000 : Claim Tilt.profit Tilt.tilt 16 0 0 false :=
  pass (d:=16) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1600 Tilt.data_ok
    Face1600.readyL Face1600.readyR
    EdenSeven.R16000.complete EdenSeven.Reprice.Bill16000.checked

theorem done1600 : Claims Tilt.profit Tilt.tilt 16 0 0 :=
  one_claim full16000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1600
