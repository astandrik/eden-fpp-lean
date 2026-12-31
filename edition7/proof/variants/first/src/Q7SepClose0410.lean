import Q7SepFinish
import Q7RawFit0410
import Q7SStampA04100
import Q7SepOr04100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04100 : ∃ rs, Rectangle 4 1 0 false rs :=
  instance_done (d:=4) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R04100.forest)
    (l:=EdenSeven.R04100.inkL) (r:=EdenSeven.R04100.inkR)
    (by decide +kernel) Raw.fitted0410 i04100L i04100R EdenSeven.R04100.complete
theorem done0410 : Account 4 1 0 :=
  separate Raw.fitted0410 (by unfold shared; omega) rect04100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0410
