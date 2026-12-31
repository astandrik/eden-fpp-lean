import Q7SepFinish
import Q7RawFit1420
import Q7SStampA14200
import Q7SepOr14200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14200 : ∃ rs, Rectangle 14 2 0 false rs :=
  instance_done (d:=14) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R14200.forest)
    (l:=EdenSeven.R14200.inkL) (r:=EdenSeven.R14200.inkR)
    (by decide +kernel) Raw.fitted1420 i14200L i14200R EdenSeven.R14200.complete
theorem done1420 : Account 14 2 0 :=
  separate Raw.fitted1420 (by unfold shared; omega) rect14200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1420
