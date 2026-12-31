import Q7SepFinish
import Q7RawFit1220
import Q7SStampA12200
import Q7SepOr12200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12200 : ∃ rs, Rectangle 12 2 0 false rs :=
  instance_done (d:=12) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R12200.forest)
    (l:=EdenSeven.R12200.inkL) (r:=EdenSeven.R12200.inkR)
    (by decide +kernel) Raw.fitted1220 i12200L i12200R EdenSeven.R12200.complete
theorem done1220 : Account 12 2 0 :=
  separate Raw.fitted1220 (by unfold shared; omega) rect12200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1220
