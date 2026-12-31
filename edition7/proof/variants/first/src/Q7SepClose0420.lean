import Q7SepFinish
import Q7RawFit0420
import Q7SStampA04200
import Q7SepOr04200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04200 : ∃ rs, Rectangle 4 2 0 false rs :=
  instance_done (d:=4) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R04200.forest)
    (l:=EdenSeven.R04200.inkL) (r:=EdenSeven.R04200.inkR)
    (by decide +kernel) Raw.fitted0420 i04200L i04200R EdenSeven.R04200.complete
theorem done0420 : Account 4 2 0 :=
  separate Raw.fitted0420 (by unfold shared; omega) rect04200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0420
