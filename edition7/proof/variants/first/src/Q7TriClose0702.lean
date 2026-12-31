import Q7TriLink
import Q7TriSheet0702
import Q7RawFit0702
import Q7SStampA07020
import Q7TriSeal07020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07020 : Claim Tilt.profit Tilt.tilt 7 0 2 false :=
  pass (d:=7) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0702 Tilt.data_ok
    Face0702.readyL Face0702.readyR
    EdenSeven.R07020.complete EdenSeven.Reprice.Bill07020.checked

theorem done0702 : Claims Tilt.profit Tilt.tilt 7 0 2 :=
  one_claim full07020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0702
