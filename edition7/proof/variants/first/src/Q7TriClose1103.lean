import Q7TriLink
import Q7TriSheet1103
import Q7RawFit1103
import Q7SStampA11030
import Q7TriSeal11030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11030 : Claim Tilt.profit Tilt.tilt 11 0 3 false :=
  pass (d:=11) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1103 Tilt.data_ok
    Face1103.readyL Face1103.readyR
    EdenSeven.R11030.complete EdenSeven.Reprice.Bill11030.checked

theorem done1103 : Claims Tilt.profit Tilt.tilt 11 0 3 :=
  one_claim full11030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1103
