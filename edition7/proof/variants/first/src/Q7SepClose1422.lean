import Q7SepFinish
import Q7RawFit1422
import Q7SStampA14220
import Q7SepOr14220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14220 : ∃ rs, Rectangle 14 2 2 false rs :=
  instance_done (d:=14) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R14220.forest)
    (l:=EdenSeven.R14220.inkL) (r:=EdenSeven.R14220.inkR)
    (by decide +kernel) Raw.fitted1422 i14220L i14220R EdenSeven.R14220.complete
theorem done1422 : Account 14 2 2 :=
  separate Raw.fitted1422 (by unfold shared; omega) rect14220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1422
