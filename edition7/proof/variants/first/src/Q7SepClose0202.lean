import Q7SepFinish
import Q7RawFit0202
import Q7SStampA02020
import Q7SepOr02020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02020 : ∃ rs, Rectangle 2 0 2 false rs :=
  instance_done (d:=2) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R02020.forest)
    (l:=EdenSeven.R02020.inkL) (r:=EdenSeven.R02020.inkR)
    (by decide +kernel) Raw.fitted0202 i02020L i02020R EdenSeven.R02020.complete
theorem done0202 : Account 2 0 2 :=
  separate Raw.fitted0202 (by unfold shared; omega) rect02020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0202
