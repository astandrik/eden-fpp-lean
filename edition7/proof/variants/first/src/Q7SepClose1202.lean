import Q7SepFinish
import Q7RawFit1202
import Q7SStampA12020
import Q7SepOr12020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12020 : ∃ rs, Rectangle 12 0 2 false rs :=
  instance_done (d:=12) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R12020.forest)
    (l:=EdenSeven.R12020.inkL) (r:=EdenSeven.R12020.inkR)
    (by decide +kernel) Raw.fitted1202 i12020L i12020R EdenSeven.R12020.complete
theorem done1202 : Account 12 0 2 :=
  separate Raw.fitted1202 (by unfold shared; omega) rect12020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1202
