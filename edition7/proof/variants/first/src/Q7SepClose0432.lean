import Q7SepFinish
import Q7RawFit0432
import Q7SStampA04320
import Q7SepOr04320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04320 : ∃ rs, Rectangle 4 3 2 false rs :=
  instance_done (d:=4) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R04320.forest)
    (l:=EdenSeven.R04320.inkL) (r:=EdenSeven.R04320.inkR)
    (by decide +kernel) Raw.fitted0432 i04320L i04320R EdenSeven.R04320.complete
theorem done0432 : Account 4 3 2 :=
  separate Raw.fitted0432 (by unfold shared; omega) rect04320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0432
