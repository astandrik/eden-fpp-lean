import Q7SepFinish
import Q7RawFit0131
import Q7SStampA01310
import Q7SepOr01310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01310 : ∃ rs, Rectangle 1 3 1 false rs :=
  instance_done (d:=1) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R01310.forest)
    (l:=EdenSeven.R01310.inkL) (r:=EdenSeven.R01310.inkR)
    (by decide +kernel) Raw.fitted0131 i01310L i01310R EdenSeven.R01310.complete
theorem done0131 : Account 1 3 1 :=
  separate Raw.fitted0131 (by unfold shared; omega) rect01310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0131
