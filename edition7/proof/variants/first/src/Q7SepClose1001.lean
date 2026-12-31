import Q7SepFinish
import Q7RawFit1001
import Q7SStampA10010
import Q7SepOr10010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10010 : ∃ rs, Rectangle 10 0 1 false rs :=
  instance_done (d:=10) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R10010.forest)
    (l:=EdenSeven.R10010.inkL) (r:=EdenSeven.R10010.inkR)
    (by decide +kernel) Raw.fitted1001 i10010L i10010R EdenSeven.R10010.complete
theorem done1001 : Account 10 0 1 :=
  separate Raw.fitted1001 (by unfold shared; omega) rect10010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1001
