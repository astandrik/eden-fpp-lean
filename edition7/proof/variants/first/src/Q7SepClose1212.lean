import Q7SepFinish
import Q7RawFit1212
import Q7SStampA12120
import Q7SepOr12120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12120 : ∃ rs, Rectangle 12 1 2 false rs :=
  instance_done (d:=12) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R12120.forest)
    (l:=EdenSeven.R12120.inkL) (r:=EdenSeven.R12120.inkR)
    (by decide +kernel) Raw.fitted1212 i12120L i12120R EdenSeven.R12120.complete
theorem done1212 : Account 12 1 2 :=
  separate Raw.fitted1212 (by unfold shared; omega) rect12120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1212
