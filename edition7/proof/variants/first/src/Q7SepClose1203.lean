import Q7SepFinish
import Q7RawFit1203
import Q7SStampA12030
import Q7SepOr12030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12030 : ∃ rs, Rectangle 12 0 3 false rs :=
  instance_done (d:=12) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R12030.forest)
    (l:=EdenSeven.R12030.inkL) (r:=EdenSeven.R12030.inkR)
    (by decide +kernel) Raw.fitted1203 i12030L i12030R EdenSeven.R12030.complete
theorem done1203 : Account 12 0 3 :=
  separate Raw.fitted1203 (by unfold shared; omega) rect12030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1203
