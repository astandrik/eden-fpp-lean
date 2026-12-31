import Q7SepFinish
import Q7RawFit0403
import Q7SStampA04030
import Q7SepOr04030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04030 : ∃ rs, Rectangle 4 0 3 false rs :=
  instance_done (d:=4) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R04030.forest)
    (l:=EdenSeven.R04030.inkL) (r:=EdenSeven.R04030.inkR)
    (by decide +kernel) Raw.fitted0403 i04030L i04030R EdenSeven.R04030.complete
theorem done0403 : Account 4 0 3 :=
  separate Raw.fitted0403 (by unfold shared; omega) rect04030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0403
