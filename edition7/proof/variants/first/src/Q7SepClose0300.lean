import Q7SepFinish
import Q7RawFit0300
import Q7SStampA03000
import Q7SepOr03000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03000 : ∃ rs, Rectangle 3 0 0 false rs :=
  instance_done (d:=3) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R03000.forest)
    (l:=EdenSeven.R03000.inkL) (r:=EdenSeven.R03000.inkR)
    (by decide +kernel) Raw.fitted0300 i03000L i03000R EdenSeven.R03000.complete
theorem done0300 : Account 3 0 0 :=
  separate Raw.fitted0300 (by unfold shared; omega) rect03000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0300
