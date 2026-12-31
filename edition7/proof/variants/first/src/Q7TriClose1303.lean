import Q7TriLink
import Q7TriSheet1303
import Q7RawFit1303
import Q7SStampA13030
import Q7TriSeal13030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13030 : Claim Tilt.profit Tilt.tilt 13 0 3 false :=
  pass (d:=13) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1303 Tilt.data_ok
    Face1303.readyL Face1303.readyR
    EdenSeven.R13030.complete EdenSeven.Reprice.Bill13030.checked

theorem done1303 : Claims Tilt.profit Tilt.tilt 13 0 3 :=
  one_claim full13030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1303
