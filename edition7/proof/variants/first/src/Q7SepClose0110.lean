import Q7SepFinish
import Q7RawFit0110
import Q7SStampA01100
import Q7SepOr01100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01100 : ∃ rs, Rectangle 1 1 0 false rs :=
  instance_done (d:=1) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R01100.forest)
    (l:=EdenSeven.R01100.inkL) (r:=EdenSeven.R01100.inkR)
    (by decide +kernel) Raw.fitted0110 i01100L i01100R EdenSeven.R01100.complete
theorem done0110 : Account 1 1 0 :=
  separate Raw.fitted0110 (by unfold shared; omega) rect01100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0110
