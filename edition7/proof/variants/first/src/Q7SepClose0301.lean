import Q7SepFinish
import Q7RawFit0301
import Q7SStampA03010
import Q7SepOr03010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03010 : ∃ rs, Rectangle 3 0 1 false rs :=
  instance_done (d:=3) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R03010.forest)
    (l:=EdenSeven.R03010.inkL) (r:=EdenSeven.R03010.inkR)
    (by decide +kernel) Raw.fitted0301 i03010L i03010R EdenSeven.R03010.complete
theorem done0301 : Account 3 0 1 :=
  separate Raw.fitted0301 (by unfold shared; omega) rect03010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0301
