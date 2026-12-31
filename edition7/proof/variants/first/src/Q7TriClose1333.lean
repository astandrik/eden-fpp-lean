import Q7TriLink
import Q7TriSheet1333
import Q7RawFit1333
import Q7SStampA13330
import Q7TriSeal13330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13330 : Claim Tilt.profit Tilt.tilt 13 3 3 false :=
  pass (d:=13) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1333 Tilt.data_ok
    Face1333.readyL Face1333.readyR
    EdenSeven.R13330.complete EdenSeven.Reprice.Bill13330.checked

theorem done1333 : Claims Tilt.profit Tilt.tilt 13 3 3 :=
  one_claim full13330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1333
