import Q7TriLink
import Q7TriSheet1313
import Q7RawFit1313
import Q7SStampA13130
import Q7TriSeal13130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13130 : Claim Tilt.profit Tilt.tilt 13 1 3 false :=
  pass (d:=13) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1313 Tilt.data_ok
    Face1313.readyL Face1313.readyR
    EdenSeven.R13130.complete EdenSeven.Reprice.Bill13130.checked

theorem done1313 : Claims Tilt.profit Tilt.tilt 13 1 3 :=
  one_claim full13130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1313
