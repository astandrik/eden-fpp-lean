import Q7SepFinish
import Q7RawFit1003
import Q7SStampA10030
import Q7SepOr10030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10030 : ∃ rs, Rectangle 10 0 3 false rs :=
  instance_done (d:=10) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R10030.forest)
    (l:=EdenSeven.R10030.inkL) (r:=EdenSeven.R10030.inkR)
    (by decide +kernel) Raw.fitted1003 i10030L i10030R EdenSeven.R10030.complete
theorem done1003 : Account 10 0 3 :=
  separate Raw.fitted1003 (by unfold shared; omega) rect10030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1003
