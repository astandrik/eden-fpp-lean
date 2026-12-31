import Q7SepFinish
import Q7RawFit0232
import Q7SStampA02320
import Q7SepOr02320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02320 : ∃ rs, Rectangle 2 3 2 false rs :=
  instance_done (d:=2) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R02320.forest)
    (l:=EdenSeven.R02320.inkL) (r:=EdenSeven.R02320.inkR)
    (by decide +kernel) Raw.fitted0232 i02320L i02320R EdenSeven.R02320.complete
theorem done0232 : Account 2 3 2 :=
  separate Raw.fitted0232 (by unfold shared; omega) rect02320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0232
