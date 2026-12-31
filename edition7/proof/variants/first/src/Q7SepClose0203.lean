import Q7SepFinish
import Q7RawFit0203
import Q7SStampA02030
import Q7SepOr02030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02030 : ∃ rs, Rectangle 2 0 3 false rs :=
  instance_done (d:=2) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R02030.forest)
    (l:=EdenSeven.R02030.inkL) (r:=EdenSeven.R02030.inkR)
    (by decide +kernel) Raw.fitted0203 i02030L i02030R EdenSeven.R02030.complete
theorem done0203 : Account 2 0 3 :=
  separate Raw.fitted0203 (by unfold shared; omega) rect02030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0203
