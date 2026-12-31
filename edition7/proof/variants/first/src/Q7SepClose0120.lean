import Q7SepFinish
import Q7RawFit0120
import Q7SStampA01200
import Q7SepOr01200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01200 : ∃ rs, Rectangle 1 2 0 false rs :=
  instance_done (d:=1) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R01200.forest)
    (l:=EdenSeven.R01200.inkL) (r:=EdenSeven.R01200.inkR)
    (by decide +kernel) Raw.fitted0120 i01200L i01200R EdenSeven.R01200.complete
theorem done0120 : Account 1 2 0 :=
  separate Raw.fitted0120 (by unfold shared; omega) rect01200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0120
