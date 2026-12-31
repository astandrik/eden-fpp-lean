import Q7SepFinish
import Q7RawFit1201
import Q7SStampA12010
import Q7SepOr12010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12010 : ∃ rs, Rectangle 12 0 1 false rs :=
  instance_done (d:=12) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R12010.forest)
    (l:=EdenSeven.R12010.inkL) (r:=EdenSeven.R12010.inkR)
    (by decide +kernel) Raw.fitted1201 i12010L i12010R EdenSeven.R12010.complete
theorem done1201 : Account 12 0 1 :=
  separate Raw.fitted1201 (by unfold shared; omega) rect12010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1201
