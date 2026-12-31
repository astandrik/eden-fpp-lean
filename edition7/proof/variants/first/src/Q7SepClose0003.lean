import Q7SepFinish
import Q7RawFit0003
import Q7SStampA00030
import Q7SepOr00030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00030 : ∃ rs, Rectangle 0 0 3 false rs :=
  instance_done (d:=0) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R00030.forest)
    (l:=EdenSeven.R00030.inkL) (r:=EdenSeven.R00030.inkR)
    (by decide +kernel) Raw.fitted0003 i00030L i00030R EdenSeven.R00030.complete
theorem done0003 : Account 0 0 3 :=
  separate Raw.fitted0003 (by unfold shared; omega) rect00030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0003
