import Q7SepFinish
import Q7RawFit0103
import Q7SStampA01030
import Q7SepOr01030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01030 : ∃ rs, Rectangle 1 0 3 false rs :=
  instance_done (d:=1) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R01030.forest)
    (l:=EdenSeven.R01030.inkL) (r:=EdenSeven.R01030.inkR)
    (by decide +kernel) Raw.fitted0103 i01030L i01030R EdenSeven.R01030.complete
theorem done0103 : Account 1 0 3 :=
  separate Raw.fitted0103 (by unfold shared; omega) rect01030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0103
