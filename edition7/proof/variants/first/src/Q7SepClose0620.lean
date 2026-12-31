import Q7SepFinish
import Q7RawFit0620
import Q7SStampA06200
import Q7SepOr06200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06200 : ∃ rs, Rectangle 6 2 0 false rs :=
  instance_done (d:=6) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R06200.forest)
    (l:=EdenSeven.R06200.inkL) (r:=EdenSeven.R06200.inkR)
    (by decide +kernel) Raw.fitted0620 i06200L i06200R EdenSeven.R06200.complete
theorem done0620 : Account 6 2 0 :=
  separate Raw.fitted0620 (by unfold shared; omega) rect06200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0620
