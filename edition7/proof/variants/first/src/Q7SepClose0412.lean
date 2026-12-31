import Q7SepFinish
import Q7RawFit0412
import Q7SStampA04120
import Q7SepOr04120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04120 : ∃ rs, Rectangle 4 1 2 false rs :=
  instance_done (d:=4) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R04120.forest)
    (l:=EdenSeven.R04120.inkL) (r:=EdenSeven.R04120.inkR)
    (by decide +kernel) Raw.fitted0412 i04120L i04120R EdenSeven.R04120.complete
theorem done0412 : Account 4 1 2 :=
  separate Raw.fitted0412 (by unfold shared; omega) rect04120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0412
