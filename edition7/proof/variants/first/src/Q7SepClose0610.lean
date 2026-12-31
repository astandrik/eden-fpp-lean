import Q7SepFinish
import Q7RawFit0610
import Q7SStampA06100
import Q7SepOr06100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06100 : ∃ rs, Rectangle 6 1 0 false rs :=
  instance_done (d:=6) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R06100.forest)
    (l:=EdenSeven.R06100.inkL) (r:=EdenSeven.R06100.inkR)
    (by decide +kernel) Raw.fitted0610 i06100L i06100R EdenSeven.R06100.complete
theorem done0610 : Account 6 1 0 :=
  separate Raw.fitted0610 (by unfold shared; omega) rect06100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0610
