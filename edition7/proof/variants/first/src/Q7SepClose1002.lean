import Q7SepFinish
import Q7RawFit1002
import Q7SStampA10020
import Q7SepOr10020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10020 : ∃ rs, Rectangle 10 0 2 false rs :=
  instance_done (d:=10) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R10020.forest)
    (l:=EdenSeven.R10020.inkL) (r:=EdenSeven.R10020.inkR)
    (by decide +kernel) Raw.fitted1002 i10020L i10020R EdenSeven.R10020.complete
theorem done1002 : Account 10 0 2 :=
  separate Raw.fitted1002 (by unfold shared; omega) rect10020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1002
