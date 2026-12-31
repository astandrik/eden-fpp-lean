import Q7TriLink
import Q7TriSheet1522
import Q7RawFit1522
import Q7SStampA15220
import Q7TriSeal15220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15220 : Claim Tilt.profit Tilt.tilt 15 2 2 false :=
  pass (d:=15) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1522 Tilt.data_ok
    Face1522.readyL Face1522.readyR
    EdenSeven.R15220.complete EdenSeven.Reprice.Bill15220.checked

theorem done1522 : Claims Tilt.profit Tilt.tilt 15 2 2 :=
  one_claim full15220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1522
