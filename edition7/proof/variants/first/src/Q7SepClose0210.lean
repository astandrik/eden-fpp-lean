import Q7SepFinish
import Q7RawFit0210
import Q7SStampA02100
import Q7SepOr02100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02100 : ∃ rs, Rectangle 2 1 0 false rs :=
  instance_done (d:=2) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R02100.forest)
    (l:=EdenSeven.R02100.inkL) (r:=EdenSeven.R02100.inkR)
    (by decide +kernel) Raw.fitted0210 i02100L i02100R EdenSeven.R02100.complete
theorem done0210 : Account 2 1 0 :=
  separate Raw.fitted0210 (by unfold shared; omega) rect02100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0210
