import Q7SepFinish
import Q7RawFit0612
import Q7SStampA06120
import Q7SepOr06120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06120 : ∃ rs, Rectangle 6 1 2 false rs :=
  instance_done (d:=6) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R06120.forest)
    (l:=EdenSeven.R06120.inkL) (r:=EdenSeven.R06120.inkR)
    (by decide +kernel) Raw.fitted0612 i06120L i06120R EdenSeven.R06120.complete
theorem done0612 : Account 6 1 2 :=
  separate Raw.fitted0612 (by unfold shared; omega) rect06120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0612
